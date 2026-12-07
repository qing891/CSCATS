package com.cscats.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;
import java.util.ArrayList;
import java.util.List;

/**
 * 悬浮 AI 竞赛助手提问
 */
@Data
public class AssistantChatRequest {

    @NotBlank(message = "请输入你想咨询的问题")
    private String message;

    /** 最近若干轮对话，按时间正序 */
    private List<Message> history = new ArrayList<>();

    @Data
    public static class Message {
        /** user / assistant */
        private String role;
        private String content;
    }
}
