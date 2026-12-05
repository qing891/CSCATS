package com.cscats.dto;

import lombok.Data;

import javax.validation.constraints.NotNull;

/**
 * 处理好友申请
 */
@Data
public class FriendRequestHandleRequest {

    @NotNull(message = "请选择处理方式")
    private Boolean approve;
}
