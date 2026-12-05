package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 私聊消息视图
 */
@Data
public class ChatMessageVO {

    private Long id;

    private Long fromUserId;

    private Long toUserId;

    private String content;

    private Integer isRead;

    private Boolean fromMe;

    private LocalDateTime createdAt;
}
