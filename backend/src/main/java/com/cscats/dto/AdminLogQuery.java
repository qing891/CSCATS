package com.cscats.dto;

import lombok.Data;

/**
 * 管理端操作日志查询
 */
@Data
public class AdminLogQuery {

    /** 匹配操作人 / 模块 / 动作 / IP */
    private String keyword;

    private String module;

    /** 1成功 0失败 */
    private Integer result;

    private long page = 1;

    private long size = 10;
}
