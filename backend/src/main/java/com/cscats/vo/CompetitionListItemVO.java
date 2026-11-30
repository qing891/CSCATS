package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 竞赛列表卡片
 */
@Data
public class CompetitionListItemVO {

    private Long id;

    private String name;

    private String shortName;

    private String organizer;

    private LocalDateTime signupStart;

    private LocalDateTime signupEnd;

    /** 报名状态枚举名，见 SignupStatus */
    private String signupStatus;

    private String signupStatusLabel;

    private Integer officialVerified;

    private String categoryName;

    private String levelName;

    private List<String> majorNames;

    private String remark;

    private long favoriteCount;

    private long teamCount;
}
