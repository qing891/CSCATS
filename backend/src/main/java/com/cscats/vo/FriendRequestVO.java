package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 好友申请视图
 */
@Data
public class FriendRequestVO {

    private Long id;

    private Long fromUserId;

    private String fromName;

    private String fromMajor;

    private String fromGrade;

    private Long toUserId;

    private String toName;

    private String message;

    /** 0待处理 1已通过 2已拒绝 3已撤回 */
    private Integer status;

    private String statusLabel;

    private LocalDateTime createdAt;

    private LocalDateTime handledAt;
}
