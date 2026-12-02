package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 站内通知展示对象
 */
@Data
public class NotificationVO {

    private Long id;
    private String type;
    private String typeLabel;
    private String title;
    private String content;
    private String link;
    private Long bizId;
    private Integer isRead;
    private LocalDateTime createdAt;
}
