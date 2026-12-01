package com.cscats.dto;

import lombok.Data;

/**
 * 管理端竞赛列表查询条件
 */
@Data
public class AdminCompetitionQuery {

    /** 关键词：名称 / 简称 / 主办方 */
    private String keyword;

    /** 上架状态：null 全部，1 上架，0 下架 */
    private Integer status;

    /** 仅看报名时间待补充（signup_end 为空） */
    private Boolean missingSignup;

    private long page = 1;

    private long size = 10;
}
