package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 竞赛详情
 */
@Data
public class CompetitionDetailVO {

    private Long id;

    private String name;

    private String shortName;

    private String organizer;

    private String officialUrl;

    private Integer officialVerified;

    private LocalDateTime signupStart;

    private LocalDateTime signupEnd;

    private LocalDateTime contestStart;

    private LocalDateTime contestEnd;

    private String cover;

    private String description;

    private String remark;

    private String signupStatus;

    private String signupStatusLabel;

    private String categoryName;

    private String levelName;

    private List<String> majorNames;

    private List<TagVO> tags;

    private long favoriteCount;

    /** 当前登录用户是否已收藏 */
    private Boolean favorited;

    private long teamCount;
}
