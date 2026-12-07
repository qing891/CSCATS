package com.cscats.vo;

import lombok.Data;

/**
 * 悬浮 AI 竞赛助手运行状态
 */
@Data
public class AssistantStatusVO {

    private boolean aiEnabled;

    private boolean webEnabled;

    private int knowledgeVersion;

    private String knowledgeUpdatedAt;

    private int knowledgeItemCount;
}
