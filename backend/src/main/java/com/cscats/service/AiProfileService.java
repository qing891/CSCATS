package com.cscats.service;

import com.cscats.config.AiProperties;
import com.cscats.entity.User;
import com.cscats.mapper.UserMapper;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

/**
 * 大模型用户画像：分析简介与技能画像，失败时自动降级为技能标签规则
 */
@Slf4j
@Service
public class AiProfileService {

    private final AiProperties properties;
    private final UserMapper userMapper;
    private final ObjectMapper objectMapper;

    /** 用户画像缓存，避免每次进入页面都调用模型 */
    private final Map<Long, CacheEntry> cache = new ConcurrentHashMap<>();

    public AiProfileService(AiProperties properties, UserMapper userMapper, ObjectMapper objectMapper) {
        this.properties = properties;
        this.userMapper = userMapper;
        this.objectMapper = objectMapper;
    }

    /**
     * 获取用户能力画像：模型可用时返回 AI 结果，否则返回技能标签规则结果
     *
     * @param userId       用户 ID
     * @param ruleSkills   规则技能分（技能名 → 0~1）
     * @param intentions   竞赛意向学科名称
     */
    public Profile analyze(Long userId, Map<String, Double> ruleSkills, List<String> intentions) {
        Profile ruleProfile = new Profile();
        ruleProfile.setSkillRatios(new HashMap<>(ruleSkills));
        ruleProfile.setSource("RULE");
        if (!properties.isEnabled() || isBlank(properties.getApiKey()) || ruleSkills.isEmpty()) {
            return ruleProfile;
        }

        CacheEntry cached = cache.get(userId);
        if (cached != null && cached.getExpireAt() > System.currentTimeMillis()) {
            return cached.getProfile();
        }

        try {
            Profile profile = requestProfile(userId, ruleSkills, intentions);
            if (profile != null) {
                CacheEntry entry = new CacheEntry();
                entry.setProfile(profile);
                entry.setExpireAt(System.currentTimeMillis() + Math.max(1, properties.getCacheHours()) * 3600_000L);
                cache.put(userId, entry);
                return profile;
            }
        } catch (Exception e) {
            log.warn("AI 画像调用失败，已降级为技能标签规则: {}", e.getMessage());
        }
        return ruleProfile;
    }

    private Profile requestProfile(Long userId, Map<String, Double> ruleSkills, List<String> intentions) throws Exception {
        User user = userMapper.selectById(userId);
        if (user == null) {
            return null;
        }

        String prompt = buildPrompt(user, ruleSkills, intentions);
        String content = callModel(prompt);
        if (content == null) {
            return null;
        }

        JsonNode root = objectMapper.readTree(extractJson(content));
        JsonNode skillsNode = root.path("skills");
        if (!skillsNode.isArray()) {
            return null;
        }

        Set<String> allowed = ruleSkills.keySet();
        Map<String, Double> skillRatios = new HashMap<>(ruleSkills);
        int applied = 0;
        for (JsonNode item : skillsNode) {
            String name = item.path("name").asText("");
            int score = item.path("score").asInt(-1);
            if (allowed.contains(name) && score >= 0) {
                double aiRatio = Math.min(100, score) / 100.0;
                Double ruleRatio = ruleSkills.get(name);
                if (ruleRatio != null) {
                    // 限制模型对自评分的调整幅度，避免画像偏离真实技能
                    double lower = Math.max(0, ruleRatio - 0.15);
                    double upper = Math.min(1, ruleRatio + 0.15);
                    aiRatio = Math.max(lower, Math.min(upper, aiRatio));
                }
                skillRatios.put(name, aiRatio);
                applied++;
            }
        }
        if (applied < 1) {
            return null;
        }

        Profile profile = new Profile();
        profile.setSkillRatios(skillRatios);
        profile.setSource("AI");
        String summary = root.path("summary").asText("");
        profile.setSummary(summary.length() > 80 ? summary.substring(0, 80) : summary);
        return profile;
    }

    private String buildPrompt(User user, Map<String, Double> ruleSkills, List<String> intentions) throws Exception {
        List<String> skillTexts = new ArrayList<>();
        for (Map.Entry<String, Double> entry : ruleSkills.entrySet()) {
            int score = (int) Math.round(entry.getValue() * 95);
            skillTexts.add(entry.getKey() + " " + score);
        }

        String userContent = "专业：" + safe(user.getMajor())
                + "；年级：" + safe(user.getGrade())
                + "；竞赛意向：" + (intentions.isEmpty() ? "未填写" : String.join("、", intentions))
                + "；技能自评：" + String.join("、", skillTexts)
                + "；自我介绍：" + safe(user.getBio());

        String systemPrompt = "你是大学生学科竞赛组队系统的能力分析助手。请根据学生的专业、年级、自我介绍、"
                + "技能自评和竞赛意向，输出更贴合其实际能力的技能画像。只输出一个 JSON 对象，不要 markdown，不要解释。"
                + "格式：{\"summary\":\"不超过40字的能力概述\",\"skills\":[{\"name\":\"技能名\",\"score\":0到100的整数}],"
                + "\"roles\":[\"适合的团队角色\"]}。要求：skills 的 name 只能从以下列表选择："
                + "编程开发、数理建模、工程硬件、文案撰写、演讲路演、数据分析、UI视觉设计、视频多媒体、经管商业、外文语言、实验科研；"
                + "可结合简介对自评分上下调整，但不超过 15 分；不要新增列表外的技能；信息不足时保留自评分；"
                + "学生自评里出现的技能应尽量全部返回。";

        Map<String, Object> systemMessage = new HashMap<>();
        systemMessage.put("role", "system");
        systemMessage.put("content", systemPrompt);
        Map<String, Object> userMessage = new HashMap<>();
        userMessage.put("role", "user");
        userMessage.put("content", userContent);

        Map<String, Object> payload = new HashMap<>();
        payload.put("model", properties.getModel());
        payload.put("temperature", 0.2);
        payload.put("max_tokens", 600);
        payload.put("messages", new Object[]{systemMessage, userMessage});
        return objectMapper.writeValueAsString(payload);
    }

    private String callModel(String payload) throws Exception {
        String baseUrl = properties.getBaseUrl();
        if (isBlank(baseUrl)) {
            return null;
        }
        String endpoint = baseUrl.endsWith("/") ? baseUrl + "chat/completions" : baseUrl + "/chat/completions";
        int timeout = properties.getTimeout() > 0 ? properties.getTimeout() : 2500;

        HttpURLConnection connection = (HttpURLConnection) new URL(endpoint).openConnection();
        connection.setRequestMethod("POST");
        connection.setConnectTimeout(timeout);
        connection.setReadTimeout(timeout);
        connection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        connection.setRequestProperty("Authorization", "Bearer " + properties.getApiKey());
        connection.setDoOutput(true);

        try (OutputStream output = connection.getOutputStream()) {
            output.write(payload.getBytes(StandardCharsets.UTF_8));
        }

        int status = connection.getResponseCode();
        InputStream stream = status >= 200 && status < 300
                ? connection.getInputStream() : connection.getErrorStream();
        String response = readAll(stream);
        if (status < 200 || status >= 300) {
            log.warn("AI 画像接口返回 {}: {}", status, truncate(response, 200));
            return null;
        }

        JsonNode root = objectMapper.readTree(response);
        JsonNode content = root.path("choices").path(0).path("message").path("content");
        return content.isMissingNode() ? null : content.asText();
    }

    private String extractJson(String content) {
        String text = content.trim();
        if (text.startsWith("```")) {
            int firstBreak = text.indexOf('\n');
            text = firstBreak >= 0 ? text.substring(firstBreak + 1) : text;
            int fence = text.lastIndexOf("```");
            if (fence >= 0) {
                text = text.substring(0, fence);
            }
        }
        int start = text.indexOf('{');
        int end = text.lastIndexOf('}');
        return start >= 0 && end > start ? text.substring(start, end + 1) : text;
    }

    private String readAll(InputStream stream) throws Exception {
        if (stream == null) {
            return "";
        }
        StringBuilder builder = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(stream, StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null && builder.length() < 20000) {
                builder.append(line);
            }
        }
        return builder.toString();
    }

    private String truncate(String text, int max) {
        if (text == null) {
            return null;
        }
        return text.length() <= max ? text : text.substring(0, max);
    }

    private String safe(String value) {
        return value == null || value.trim().isEmpty() ? "未填写" : value;
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    @Data
    public static class Profile {
        /** 技能名 → 0~1 分值 */
        private Map<String, Double> skillRatios = new HashMap<>();
        /** AI / RULE */
        private String source = "RULE";
        /** 模型生成的能力概述 */
        private String summary;
    }

    @Data
    private static class CacheEntry {
        private Profile profile;
        private long expireAt;
    }
}
