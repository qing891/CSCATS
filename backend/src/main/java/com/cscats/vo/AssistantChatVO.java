package com.cscats.vo;

import lombok.Data;

import java.util.ArrayList;
import java.util.List;

/**
 * 悬浮 AI 竞赛助手回复
 */
@Data
public class AssistantChatVO {

    /** Markdown 格式回复 */
    private String reply;

    /** LOCAL：知识库直答；AI：模型基于知识库；WEB：联网补充 */
    private String mode;

    /** 引用来源 */
    private List<Source> sources = new ArrayList<>();

    /** 命中的知识库竞赛 */
    private List<RelatedItem> relatedItems = new ArrayList<>();

    /** 推荐追问 */
    private List<String> suggestions = new ArrayList<>();

    private boolean aiEnabled;

    private boolean webEnabled;

    private int knowledgeVersion;

    private String knowledgeUpdatedAt;

    private long elapsedMs;

    @Data
    public static class Source {
        private String title;
        private String url;
        /** KB / WEB */
        private String type;
    }

    @Data
    public static class RelatedItem {
        private Long id;
        private String name;
        private String level;
        private String officialUrl;
    }
}
