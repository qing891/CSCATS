package com.cscats.dto;

import lombok.Data;

/**
 * 竞赛列表查询参数
 */
@Data
public class CompetitionQuery {

    private long page = 1;

    private long size = 12;

    /** 关键词，匹配名称、简称、主办方 */
    private String keyword;

    private Long categoryId;

    private Long levelId;

    private Long majorId;

    /** 额外标签 ID，英文逗号分隔，多个标签为“同时满足” */
    private String tagIds;

    /** 报名状态：PENDING / NOT_STARTED / OPEN / CLOSING_SOON / CLOSED */
    private String signupStatus;

    /** 排序：deadline 报名截止升序 / hot 热度 / latest 最新 */
    private String sort = "latest";
}
