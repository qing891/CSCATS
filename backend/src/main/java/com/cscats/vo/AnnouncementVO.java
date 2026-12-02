package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 学生端公告列表条目
 */
@Data
public class AnnouncementVO {

    private Long id;
    private String title;
    private String summary;
    private String category;
    private Integer isTop;
    private Integer isRead;
    private LocalDateTime createdAt;
}
