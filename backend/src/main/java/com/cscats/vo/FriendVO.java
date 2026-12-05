package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 好友列表项
 */
@Data
public class FriendVO {

    private Long userId;

    private String username;

    private String realName;

    private String major;

    private String grade;

    private String bio;

    private Integer unreadCount;

    private String lastMessage;

    private LocalDateTime lastMessageAt;
}
