package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 学生端公告详情
 */
@Data
public class AnnouncementDetailVO {

    private Long id;
    private String title;
    private String content;
    private String category;
    private Integer isTop;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
