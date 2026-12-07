package com.cscats.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * 悬浮 AI 竞赛助手配置
 */
@Data
@Component
@ConfigurationProperties(prefix = "assistant")
public class AssistantProperties {

    /** 最多携带的历史消息条数 */
    private int maxHistory = 6;

    /** 单条提问最大字符数 */
    private int maxMessageLength = 1000;

    /** 模型调用超时时间（毫秒） */
    private int timeoutMs = 30000;

    /** 每个用户每分钟最大提问次数 */
    private int rateLimitPerMinute = 20;
}
