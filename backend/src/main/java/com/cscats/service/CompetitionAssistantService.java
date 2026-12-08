package com.cscats.service;

import com.cscats.common.BusinessException;
import com.cscats.config.AssistantProperties;
import com.cscats.dto.AssistantChatRequest;
import com.cscats.knowledge.CompetitionKnowledgeBase;
import com.cscats.knowledge.KnowledgeItem;
import com.cscats.vo.AssistantChatVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Deque;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 悬浮 AI 竞赛助手：优先检索本地知识库，必要时调用大模型与 Tavily 联网搜索
 */
@Slf4j
@Service
public class CompetitionAssistantService {

    /** 模型判断知识库不足时返回的标记 */
    private static final String NEED_WEB = "__NEED_WEB__";

    /** 等级提问，如“S级”“a级” */
    private static final Pattern LEVEL_PATTERN = Pattern.compile("([SABCDsabcd])\\s*级");

    /** 清单类意图：这类问题交给后端精确统计，不让模型自行数数 */
    private static final Pattern LIST_INTENT_PATTERN =
            Pattern.compile("有哪些|有哪|哪些|清单|列表|名单|汇总|多少|几个|几项|都有");

    private final CompetitionKnowledgeBase knowledgeBase;
    private final LlmChatService llmChatService;
    private final TavilySearchService tavilySearchService;
    private final AssistantProperties properties;

    /** 用户 ID → 最近一分钟提问时间戳 */
    private final Map<Long, Deque<Long>> rateBuckets = new ConcurrentHashMap<>();

    public CompetitionAssistantService(CompetitionKnowledgeBase knowledgeBase,
                                       LlmChatService llmChatService,
                                       TavilySearchService tavilySearchService,
                                       AssistantProperties properties) {
        this.knowledgeBase = knowledgeBase;
        this.llmChatService = llmChatService;
        this.tavilySearchService = tavilySearchService;
        this.properties = properties;
    }

    public AssistantChatVO chat(Long userId, AssistantChatRequest request) {
        long start = System.currentTimeMillis();
        String message = request.getMessage() == null ? "" : request.getMessage().trim();
        if (message.isEmpty()) {
            throw new BusinessException("请输入你想咨询的问题");
        }
        if (message.length() > properties.getMaxMessageLength()) {
            throw new BusinessException("问题不能超过 " + properties.getMaxMessageLength() + " 个字符");
        }
        checkRateLimit(userId);

        // 等级清单类问题由后端精确统计，避免模型自行计数导致数量不一致
        String level = extractLevel(message);
        if (level != null && LIST_INTENT_PATTERN.matcher(message).find()) {
            List<KnowledgeItem> levelItems = knowledgeBase.byLevel(level);
            if (!levelItems.isEmpty()) {
                return levelAnswer(level, levelItems, start);
            }
        }

        List<Map<String, String>> history = sanitizeHistory(request.getHistory());
        List<KnowledgeItem> matched = knowledgeBase.search(message, 3);
        boolean aiEnabled = llmChatService.isAvailable();
        boolean webEnabled = tavilySearchService.isAvailable();

        String reply = null;
        String mode = "LOCAL";
        List<AssistantChatVO.Source> sources = kbSources(matched);

        if (aiEnabled) {
            reply = llmChatService.chat(buildKbMessages(message, history, matched), 0.3, 1200);
            if (reply != null && reply.contains(NEED_WEB)) {
                TavilySearchService.SearchResponse search = webEnabled
                        ? tavilySearchService.search(buildWebQuery(message, matched)) : null;
                if (search != null && (!search.getResults().isEmpty() || !isBlank(search.getAnswer()))) {
                    reply = llmChatService.chat(buildWebMessages(message, history, search), 0.25, 1400);
                    if (reply != null) {
                        mode = "WEB";
                        sources = webSources(search);
                    }
                }
            } else if (reply != null) {
                mode = "AI";
            }
        }

        if (reply == null) {
            reply = localAnswer(message, matched, webEnabled);
            if ("WEB".equals(mode)) {
                mode = "LOCAL";
            }
        }
        reply = reply.replace(NEED_WEB, "").trim();

        AssistantChatVO vo = new AssistantChatVO();
        vo.setReply(reply);
        vo.setMode(mode);
        vo.setSources(sources);
        vo.setRelatedItems(relatedItems(matched));
        vo.setSuggestions(suggestions(matched));
        vo.setAiEnabled(aiEnabled);
        vo.setWebEnabled(webEnabled);
        vo.setKnowledgeVersion(knowledgeBase.getVersion());
        vo.setKnowledgeUpdatedAt(knowledgeBase.getUpdatedAt());
        vo.setElapsedMs(System.currentTimeMillis() - start);
        return vo;
    }

    /**
     * 等级清单直答：按知识库精确过滤，数量与条目一一对应
     */
    private AssistantChatVO levelAnswer(String level, List<KnowledgeItem> levelItems, long start) {
        String normalizedLevel = level.toUpperCase() + "级";
        StringBuilder builder = new StringBuilder();
        builder.append("平台知识库中 **").append(normalizedLevel).append("** 竞赛共 **")
                .append(levelItems.size()).append("** 项：\n\n");
        int index = 1;
        for (KnowledgeItem item : levelItems) {
            builder.append(index++).append(". **").append(item.getName()).append("**");
            if (!isBlank(item.getOrganizer())) {
                builder.append(" — ").append(item.getOrganizer());
            }
            builder.append("\n");
        }
        builder.append("\n> 等级依据赛事影响力、主办层级与获奖认可度综合评估，仅供参考；")
                .append("具体报名时间与赛程请以官网为准。\n");

        AssistantChatVO vo = new AssistantChatVO();
        vo.setReply(builder.toString());
        vo.setMode("LOCAL");
        vo.setSources(kbSources(levelItems));
        vo.setRelatedItems(relatedItems(levelItems));
        vo.setSuggestions(levelSuggestions(normalizedLevel));
        vo.setAiEnabled(llmChatService.isAvailable());
        vo.setWebEnabled(tavilySearchService.isAvailable());
        vo.setKnowledgeVersion(knowledgeBase.getVersion());
        vo.setKnowledgeUpdatedAt(knowledgeBase.getUpdatedAt());
        vo.setElapsedMs(System.currentTimeMillis() - start);
        return vo;
    }

    private String extractLevel(String message) {
        Matcher matcher = LEVEL_PATTERN.matcher(message);
        return matcher.find() ? matcher.group(1).toUpperCase() : null;
    }

    private List<String> levelSuggestions(String level) {
        List<String> suggestions = new ArrayList<>();
        suggestions.add(level + "竞赛的报名截止时间汇总？");
        suggestions.add(level + "竞赛适合哪些专业？");
        suggestions.add("各个等级的竞赛分别有哪些？");
        return suggestions;
    }

    /**
     * 无模型时直接返回知识库摘要；若开启联网但未配置模型，则列出搜索到的链接
     */
    private String localAnswer(String message, List<KnowledgeItem> matched, boolean webEnabled) {        StringBuilder builder = new StringBuilder();
        if (!matched.isEmpty()) {
            KnowledgeItem item = matched.get(0);
            builder.append("根据平台竞赛知识库，为你找到 **").append(item.getName()).append("**：\n\n");
            appendField(builder, "主办单位", item.getOrganizer());
            appendField(builder, "竞赛等级", item.getLevel());
            appendField(builder, "参赛形式", formatText(item.getFormat()));
            appendField(builder, "报名时间", timeText(item.getSignup()));
            appendField(builder, "比赛时间", timeText(item.getContest()));
            appendNote(builder, "报名说明", item.getSignup());
            appendNote(builder, "赛程说明", item.getContest());
            if (!isBlank(item.getSummary())) {
                builder.append("\n").append(item.getSummary()).append("\n");
            }
            if (!isBlank(item.getOfficialUrl())) {
                builder.append("\n官网：").append(item.getOfficialUrl()).append("\n");
            }
            if ("PARTIAL".equals(item.getDataStatus())) {
                builder.append("\n> 部分信息仍在核实中，请以赛事官网最新通知为准。\n");
            }
            return builder.toString();
        }

        if (webEnabled) {
            TavilySearchService.SearchResponse search = tavilySearchService.search(message);
            if (!search.getResults().isEmpty()) {
                builder.append("平台知识库暂未收录该问题的直接答案，以下是联网检索到的相关信息：\n\n");
                int index = 1;
                for (TavilySearchService.SearchResult result : search.getResults()) {
                    builder.append(index++).append(". [").append(safe(result.getTitle(), "相关页面"))
                            .append("](").append(result.getUrl()).append(")\n");
                }
                builder.append("\n建议以官方页面信息为准。");
                return builder.toString();
            }
        }

        return "平台知识库暂未收录与该问题直接相关的竞赛。\n\n"
                + "你可以尝试：\n"
                + "- 直接说出竞赛名称，例如“数学建模国赛报名时间”\n"
                + "- 询问某个竞赛的适合专业、组队角色或含金量\n"
                + "- 询问“有哪些 S 级竞赛推荐”";
    }

    private List<Map<String, String>> buildKbMessages(String message,
                                                      List<Map<String, String>> history,
                                                      List<KnowledgeItem> matched) {
        StringBuilder system = new StringBuilder();
        system.append("你是“竞遇”平台的大学生竞赛 AI 助手，负责解答竞赛信息、报名时间、含金量、组队与备赛问题。\n\n")
                .append("规则：\n")
                .append("1. 优先依据【平台知识库】作答，平台知识库的信息优先于你的记忆。\n")
                .append("2. 如果知识库不足以回答，或问题涉及最新的报名/比赛时间、政策、赛事动态，请只输出 ")
                .append(NEED_WEB)
                .append("（不要输出任何其他内容），系统会为你联网检索。\n")
                .append("3. 使用简体中文，条理清晰，适当使用 Markdown 标题、列表和加粗，控制在 350 字以内。\n")
                .append("4. 不要编造报名时间、官网地址等具体事实；知识库中标注“平台基线”或“待官方公布”的时间仅供参考，")
                .append("回答时必须提示以赛事官网为准；不确定时要明确说明。\n")
                .append("5. 与竞赛无关的问题（闲聊、作业等），礼貌说明你只负责竞赛相关咨询。\n\n");

        system.append("【平台等级分布】").append(knowledgeBase.buildLevelSummary())
                .append("。涉及等级或数量的提问，必须严格按此数据回答，不得自行增减。\n\n");

        if (matched.isEmpty()) {
            system.append("【平台知识库】共收录 ").append(knowledgeBase.all().size()).append(" 项竞赛：\n")
                    .append(knowledgeBase.buildCatalog())
                    .append("\n当前提问未命中具体条目；如上面列表仍不足以回答，请输出 ")
                    .append(NEED_WEB).append("。\n");
        } else {
            system.append("【平台知识库命中条目】\n");
            for (KnowledgeItem item : matched) {
                appendItemContext(system, item);
            }
        }

        List<Map<String, String>> messages = new ArrayList<>();
        messages.add(message("system", system.toString()));
        messages.addAll(history);
        messages.add(message("user", message));
        return messages;
    }

    private List<Map<String, String>> buildWebMessages(String message,
                                                       List<Map<String, String>> history,
                                                       TavilySearchService.SearchResponse search) {
        StringBuilder system = new StringBuilder();
        system.append("你是“竞遇”平台的大学生竞赛 AI 助手。平台知识库没有覆盖用户的问题，")
                .append("下面是 Tavily 联网搜索的结果，请基于这些结果回答，并在文末列出参考来源标题与链接。\n")
                .append("要求：使用简体中文，Markdown 格式，控制在 350 字以内；")
                .append("不要编造搜索结果之外的事实；结果不足时如实说明并建议查看官网。\n\n");
        system.append("【联网搜索结果】\n");
        if (!isBlank(search.getAnswer())) {
            system.append("摘要：").append(truncate(search.getAnswer(), 600)).append("\n\n");
        }
        int index = 1;
        for (TavilySearchService.SearchResult result : search.getResults()) {
            system.append(index++).append(". ").append(safe(result.getTitle(), "相关页面"))
                    .append("\n   链接：").append(result.getUrl())
                    .append("\n   内容：").append(truncate(result.getContent(), 600)).append("\n");
        }

        List<Map<String, String>> messages = new ArrayList<>();
        messages.add(message("system", system.toString()));
        messages.addAll(history);
        messages.add(message("user", message));
        return messages;
    }

    private void appendItemContext(StringBuilder builder, KnowledgeItem item) {
        builder.append("\n- 名称：").append(item.getName());
        if (!isBlank(item.getOrganizer())) {
            builder.append("\n  主办单位：").append(item.getOrganizer());
        }
        if (!isBlank(item.getLevel())) {
            builder.append("\n  等级：").append(item.getLevel());
        }
        if (!isBlank(item.getFormat())) {
            builder.append("\n  参赛形式：").append(formatText(item.getFormat()));
        }
        if (item.getSuitMajors() != null && !item.getSuitMajors().isEmpty()) {
            builder.append("\n  适合专业：").append(String.join("、", item.getSuitMajors()));
        }
        if (item.getRoles() != null && !item.getRoles().isEmpty()) {
            builder.append("\n  常见角色：").append(String.join("、", item.getRoles()));
        }
        if (!isBlank(timeText(item.getSignup()))) {
            builder.append("\n  报名时间：").append(timeText(item.getSignup()));
            if (!isBlank(item.getSignup().getNote())) {
                builder.append("（说明：").append(item.getSignup().getNote()).append("）");
            }
        }
        if (!isBlank(timeText(item.getContest()))) {
            builder.append("\n  比赛时间：").append(timeText(item.getContest()));
            if (!isBlank(item.getContest().getNote())) {
                builder.append("（说明：").append(item.getContest().getNote()).append("）");
            }
        }
        if (!isBlank(item.getOfficialUrl())) {
            builder.append("\n  官网：").append(item.getOfficialUrl());
        }
        if (!isBlank(item.getSummary())) {
            builder.append("\n  摘要：").append(item.getSummary());
        }
        if (item.getKeyFacts() != null) {
            for (KnowledgeItem.KeyFact fact : item.getKeyFacts()) {
                if (fact != null && !isBlank(fact.getLabel()) && !isBlank(fact.getValue())) {
                    builder.append("\n  ").append(fact.getLabel()).append("：").append(fact.getValue());
                }
            }
        }
        builder.append("\n");
    }

    private void appendField(StringBuilder builder, String label, String value) {
        if (!isBlank(value)) {
            builder.append("- ").append(label).append("：").append(value).append("\n");
        }
    }

    private void appendNote(StringBuilder builder, String label, KnowledgeItem.TimeRange range) {
        if (range != null && !isBlank(range.getNote())) {
            builder.append("- ").append(label).append("：").append(range.getNote()).append("\n");
        }
    }

    private String timeText(KnowledgeItem.TimeRange range) {
        if (range == null) {
            return null;
        }
        if (isBlank(range.getStart()) && isBlank(range.getEnd())) {
            return range.getNote();
        }
        String start = isBlank(range.getStart()) ? "待公布" : range.getStart();
        String end = isBlank(range.getEnd()) ? "待公布" : range.getEnd();
        return start + " 至 " + end;
    }

    private String formatText(String format) {
        if (format == null) {
            return null;
        }
        Map<String, String> map = new LinkedHashMap<>();
        map.put("SOLO", "个人赛");
        map.put("TEAM", "团队赛");
        map.put("MIXED", "个人赛或团队赛");
        return map.getOrDefault(format, format);
    }

    private String buildWebQuery(String message, List<KnowledgeItem> matched) {
        if (!matched.isEmpty()) {
            return matched.get(0).getName() + " " + message;
        }
        return message;
    }

    private List<AssistantChatVO.Source> kbSources(List<KnowledgeItem> matched) {
        List<AssistantChatVO.Source> sources = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        for (KnowledgeItem item : matched) {
            if (item.getSources() == null) {
                continue;
            }
            for (KnowledgeItem.Source source : item.getSources()) {
                if (source == null || isBlank(source.getUrl()) || !seen.add(source.getUrl())) {
                    continue;
                }
                AssistantChatVO.Source vo = new AssistantChatVO.Source();
                vo.setTitle(safe(source.getTitle(), item.getName() + "官网"));
                vo.setUrl(source.getUrl());
                vo.setType("KB");
                sources.add(vo);
                if (sources.size() >= 5) {
                    return sources;
                }
            }
        }
        return sources;
    }

    private List<AssistantChatVO.Source> webSources(TavilySearchService.SearchResponse search) {
        List<AssistantChatVO.Source> sources = new ArrayList<>();
        for (TavilySearchService.SearchResult result : search.getResults()) {
            AssistantChatVO.Source vo = new AssistantChatVO.Source();
            vo.setTitle(safe(result.getTitle(), "相关页面"));
            vo.setUrl(result.getUrl());
            vo.setType("WEB");
            sources.add(vo);
            if (sources.size() >= 5) {
                break;
            }
        }
        return sources;
    }

    private List<AssistantChatVO.RelatedItem> relatedItems(List<KnowledgeItem> matched) {
        List<AssistantChatVO.RelatedItem> items = new ArrayList<>();
        for (KnowledgeItem item : matched) {
            AssistantChatVO.RelatedItem vo = new AssistantChatVO.RelatedItem();
            vo.setId(item.getId());
            vo.setName(item.getName());
            vo.setLevel(item.getLevel());
            vo.setOfficialUrl(item.getOfficialUrl());
            items.add(vo);
        }
        return items;
    }

    private List<String> suggestions(List<KnowledgeItem> matched) {
        if (matched.isEmpty()) {
            List<String> defaults = new ArrayList<>();
            defaults.add("有哪些 S 级竞赛推荐？");
            defaults.add("数学建模国赛什么时候报名？");
            defaults.add("如何选择适合我的竞赛？");
            return defaults;
        }
        String name = matched.get(0).getName();
        List<String> suggestions = new ArrayList<>();
        suggestions.add(name + "的报名截止时间？");
        suggestions.add(name + "适合哪些专业？");
        suggestions.add(name + "怎么组队？");
        return suggestions;
    }

    private List<Map<String, String>> sanitizeHistory(List<AssistantChatRequest.Message> history) {
        if (history == null || history.isEmpty()) {
            return Collections.emptyList();
        }
        int max = Math.max(0, properties.getMaxHistory());
        int from = Math.max(0, history.size() - max);
        List<Map<String, String>> result = new ArrayList<>();
        for (int i = from; i < history.size(); i++) {
            AssistantChatRequest.Message item = history.get(i);
            if (item == null || isBlank(item.getContent())) {
                continue;
            }
            String role = "assistant".equals(item.getRole()) ? "assistant" : "user";
            result.add(message(role, truncate(item.getContent(), 1200)));
        }
        return result;
    }

    private void checkRateLimit(Long userId) {
        long now = System.currentTimeMillis();
        Deque<Long> bucket = rateBuckets.computeIfAbsent(userId, key -> new ArrayDeque<>());
        synchronized (bucket) {
            while (!bucket.isEmpty() && now - bucket.peekFirst() > 60_000L) {
                bucket.pollFirst();
            }
            if (bucket.size() >= Math.max(1, properties.getRateLimitPerMinute())) {
                throw new BusinessException(42901, "提问过于频繁，请稍后再试");
            }
            bucket.addLast(now);
        }
    }

    private Map<String, String> message(String role, String content) {
        Map<String, String> message = new LinkedHashMap<>();
        message.put("role", role);
        message.put("content", content);
        return message;
    }

    private String truncate(String text, int max) {
        if (text == null) {
            return "";
        }
        String trimmed = text.trim();
        return trimmed.length() <= max ? trimmed : trimmed.substring(0, max) + "…";
    }

    private String safe(String value, String fallback) {
        return isBlank(value) ? fallback : value;
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
