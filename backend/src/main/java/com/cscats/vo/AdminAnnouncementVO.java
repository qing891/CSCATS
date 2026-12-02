package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 管理端公告条目
 */
@Data
public class AdminAnnouncementVO {

    private Long id;
    private String title;
    private String content;
    private String category;
    private Integer isTop;
    private Integer status;
    private String statusLabel;
    private String createdByName;
    private Long readCount;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
