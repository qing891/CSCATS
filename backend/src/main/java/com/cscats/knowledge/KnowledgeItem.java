package com.cscats.knowledge;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.Data;

import java.util.ArrayList;
import java.util.List;

/**
 * 竞赛知识库条目
 */
@Data
@JsonIgnoreProperties(ignoreUnknown = true)
public class KnowledgeItem {

    private Long id;

    private String name;

    private List<String> aliases = new ArrayList<>();

    private String organizer;

    private String officialUrl;

    private String level;

    private String format;

    private List<String> suitMajors = new ArrayList<>();

    private List<String> roles = new ArrayList<>();

    private TimeRange signup = new TimeRange();

    private TimeRange contest = new TimeRange();

    private String summary;

    private List<KeyFact> keyFacts = new ArrayList<>();

    private List<Source> sources = new ArrayList<>();

    private String confidence;

    /** COMPLETE / PARTIAL */
    private String dataStatus;

    @Data
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class TimeRange {
        private String start;
        private String end;
        private String note;
    }

    @Data
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class KeyFact {
        private String label;
        private String value;
        private Boolean verified;
    }

    @Data
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class Source {
        private String type;
        private String title;
        private String url;
        private String retrievedAt;
        private Boolean verified;
    }
}
