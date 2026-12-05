package com.cscats.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

/**
 * 发送私聊消息
 */
@Data
public class ChatSendRequest {

    @NotBlank(message = "消息内容不能为空")
    @Size(max = 1000, message = "消息不能超过 1000 个字符")
    private String content;
}
