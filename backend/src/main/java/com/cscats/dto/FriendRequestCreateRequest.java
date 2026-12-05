package com.cscats.dto;

import lombok.Data;

import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 * 发送好友申请
 */
@Data
public class FriendRequestCreateRequest {

    @NotNull(message = "请选择要添加的用户")
    private Long toUserId;

    @Size(max = 200, message = "申请附言不能超过 200 个字符")
    private String message;
}
