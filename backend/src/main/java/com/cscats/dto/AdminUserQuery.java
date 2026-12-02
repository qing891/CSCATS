package com.cscats.dto;

import lombok.Data;

/**
 * 管理端用户查询
 */
@Data
public class AdminUserQuery {

    private String keyword;

    /** ADMIN / STUDENT */
    private String role;

    /** 1正常 0禁用 */
    private Integer status;

    private long page = 1;

    private long size = 10;
}
