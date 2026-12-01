package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 管理端竞赛视图
 */
@Data
public class AdminCompetitionVO {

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

    private String description;

    private String remark;

    /** 1 上架 0 下架 */
    private Integer status;

    private List<Long> categoryIds;

    private String categoryName;

    private Long levelId;

    private String levelName;
}
