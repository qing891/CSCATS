package com.cscats.knowledge;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 竞赛知识库：启动时加载 classpath:knowledge/competition-kb.json，并提供轻量检索
 */
@Slf4j
@Component
public class CompetitionKnowledgeBase {

    private static final String KB_PATH = "knowledge/competition-kb.json";

    private final ObjectMapper objectMapper;
    private List<KnowledgeItem> items = Collections.emptyList();
    /** 归一化别名 → 出现次数：用于识别“国赛”这类多竞赛共用的泛化简称 */
    private Map<String, Integer> aliasFrequency = new HashMap<>();
    private int version;
    private String updatedAt;

    public CompetitionKnowledgeBase(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    @PostConstruct
    public void load() {
        try (InputStream stream = new ClassPathResource(KB_PATH).getInputStream()) {
            KbFile file = objectMapper.readValue(stream, KbFile.class);
            if (file.getItems() != null) {
                items = file.getItems();
            }
            version = file.getVersion();
            updatedAt = file.getUpdatedAt();
            buildAliasFrequency();
            log.info("竞赛知识库加载完成：{} 条，版本 {}，更新于 {}", items.size(), version, updatedAt);
        } catch (Exception e) {
            log.warn("竞赛知识库加载失败，助手将只能依赖联网搜索: {}", e.getMessage());
        }
    }

    public List<KnowledgeItem> all() {
        return items;
    }

    public int getVersion() {
        return version;
    }

    public String getUpdatedAt() {
        return updatedAt;
    }

    /**
     * 按等级精确筛选（S级 / A级 …），用于「有哪些 S 级竞赛」这类清单问题
     */
    public List<KnowledgeItem> byLevel(String level) {
        String letter = normalizeLevelLetter(level);
        if (letter == null) {
            return Collections.emptyList();
        }
        List<KnowledgeItem> result = new ArrayList<>();
        for (KnowledgeItem item : items) {
            String itemLevel = item.getLevel() == null ? "" : item.getLevel().trim().toUpperCase();
            if (itemLevel.startsWith(letter)) {
                result.add(item);
            }
        }
        return result;
    }

    /**
     * 等级分布摘要：注入提示词，避免模型自行统计数量
     */
    public String buildLevelSummary() {
        String[] levels = {"S级", "A级", "B级", "C级", "D级"};
        StringBuilder builder = new StringBuilder();
        for (String level : levels) {
            if (builder.length() > 0) {
                builder.append("，");
            }
            builder.append(level).append(" ").append(byLevel(level).size()).append(" 项");
        }
        return builder.toString();
    }

    private String normalizeLevelLetter(String level) {
        if (isBlank(level)) {
            return null;
        }
        char first = level.trim().toUpperCase().charAt(0);
        boolean valid = (first >= 'A' && first <= 'D') || first == 'S';
        return valid ? String.valueOf(first) : null;
    }

    /**
     * 按提问内容检索最相关的知识库条目
     *
     * @param question 用户提问
     * @param limit    最多返回条数
     */
    public List<KnowledgeItem> search(String question, int limit) {
        if (items.isEmpty() || isBlank(question)) {
            return Collections.emptyList();
        }
        String normalized = normalize(question);
        List<Scored> scored = new ArrayList<>();
        for (KnowledgeItem item : items) {
            double score = score(item, normalized);
            if (score > 0) {
                scored.add(new Scored(item, score));
            }
        }
        scored.sort((a, b) -> Double.compare(b.score, a.score));
        if (scored.isEmpty()) {
            return Collections.emptyList();
        }
        // 只保留与最高分接近的条目，避免泛化词（如“国赛”）带出无关竞赛
        double threshold = Math.max(6.0, scored.get(0).score * 0.35);
        List<KnowledgeItem> result = new ArrayList<>();
        for (Scored entry : scored) {
            if (result.size() >= limit || entry.score < threshold) {
                break;
            }
            result.add(entry.item);
        }
        return result;
    }

    /**
     * 汇总所有竞赛名称，供模型回答“有哪些竞赛”这类问题
     */
    public String buildCatalog() {
        StringBuilder builder = new StringBuilder();
        for (KnowledgeItem item : items) {
            builder.append("- ").append(item.getName());
            if (!isBlank(item.getLevel())) {
                builder.append("（").append(item.getLevel()).append("）");
            }
            if (item.getSignup() != null && !isBlank(item.getSignup().getEnd())) {
                builder.append("，报名截止 ").append(item.getSignup().getEnd());
            }
            builder.append('\n');
        }
        return builder.toString();
    }

    private double score(KnowledgeItem item, String normalizedQuestion) {
        String normalizedName = normalize(item.getName());
        Set<String> candidates = new LinkedHashSet<>();
        addCandidate(candidates, item.getName());
        if (item.getAliases() != null) {
            for (String alias : item.getAliases()) {
                addCandidate(candidates, alias);
            }
        }

        double aliasScore = 0;
        for (String candidate : candidates) {
            if (candidate.length() < 2) {
                continue;
            }
            // 二字简称被多个竞赛共用时区分度太低（如“国赛”），不参与计分
            if (candidate.length() <= 2 && !candidate.equals(normalizedName)
                    && aliasFrequency.getOrDefault(candidate, 0) > 1) {
                continue;
            }
            if (normalizedQuestion.contains(candidate)) {
                // 名称越长权重越高
                double score = candidate.length() <= 2 ? 8 : 20 + candidate.length() * 2.0;
                aliasScore = Math.max(aliasScore, score);
            }
        }

        // 名称二字词组重合度：弥补“数学建模国赛”这类未包含完整别名的提问
        double nameOverlap = bigramOverlap(normalizedQuestion, normalizedName);
        double nameScore = nameOverlap >= 2 ? nameOverlap * 2.5 : 0;
        return aliasScore + nameScore;
    }

    private void buildAliasFrequency() {
        aliasFrequency = new HashMap<>();
        for (KnowledgeItem item : items) {
            if (item.getAliases() == null) {
                continue;
            }
            Set<String> distinct = new LinkedHashSet<>();
            for (String alias : item.getAliases()) {
                String normalized = normalize(alias);
                if (normalized.length() >= 2) {
                    distinct.add(normalized);
                }
            }
            for (String alias : distinct) {
                aliasFrequency.merge(alias, 1, Integer::sum);
            }
        }
    }

    private void addCandidate(Set<String> candidates, String value) {
        if (isBlank(value)) {
            return;
        }
        String normalized = normalize(value);
        if (!normalized.isEmpty()) {
            candidates.add(normalized);
        }
    }

    private double bigramOverlap(String question, String candidate) {
        Set<String> questionBigrams = bigrams(question);
        Set<String> candidateBigrams = bigrams(candidate);
        int shared = 0;
        for (String bigram : candidateBigrams) {
            if (questionBigrams.contains(bigram)) {
                shared++;
            }
        }
        return shared;
    }

    private Set<String> bigrams(String text) {
        Set<String> result = new LinkedHashSet<>();
        for (int i = 0; i + 1 < text.length(); i++) {
            result.add(text.substring(i, i + 2));
        }
        return result;
    }

    private String normalize(String text) {
        if (text == null) {
            return "";
        }
        return text.toLowerCase()
                .replaceAll("[\\s“”\"'‘’·、，。！？；：（）()\\[\\]【】<>《》,.!?;:]", "");
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    private static class Scored {
        private final KnowledgeItem item;
        private final double score;

        private Scored(KnowledgeItem item, double score) {
            this.item = item;
            this.score = score;
        }
    }

    @Data
    @JsonIgnoreProperties(ignoreUnknown = true)
    private static class KbFile {
        private int version;
        private String updatedAt;
        private List<KnowledgeItem> items;
    }
}
