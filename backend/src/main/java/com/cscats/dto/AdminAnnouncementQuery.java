package com.cscats.dto;

import lombok.Data;

/**
 * 管理端公告查询
 */
@Data
public class AdminAnnouncementQuery {

    /** 匹配标题 / 分类 */
    private String keyword;

    /** 1发布 0撤回 */
    private Integer status;

    private long page = 1;

    private long size = 10;
}
