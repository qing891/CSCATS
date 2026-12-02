package com.cscats.dto;

import lombok.Data;

/**
 * 管理端队伍查询
 */
@Data
public class AdminTeamQuery {

    private String keyword;

    private Integer status;

    private long page = 1;

    private long size = 10;
}
