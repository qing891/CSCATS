package com.cscats.dto;

import lombok.Data;

/**
 * 组队广场（招募列表）查询条件
 */
@Data
public class TeamQuery {

    /** 关键词：队伍名称 / 简介 / 竞赛名称 */
    private String keyword;

    private Long competitionId;

    /** 需求角色标签 ID */
    private Long roleTagId;

    /** 队伍状态：null 表示招募中/已满员/已关闭 */
    private Integer status;

    /** latest 最新 / deadline 截止时间 */
    private String sort;

    private long page = 1;

    private long size = 12;
}
