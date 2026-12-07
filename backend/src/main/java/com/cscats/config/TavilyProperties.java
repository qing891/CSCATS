package com.cscats.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * Tavily 联网搜索配置：未配置 key 时助手自动降级为本地知识库
 */
@Data
@Component
@ConfigurationProperties(prefix = "tavily")
public class TavilyProperties {

    private boolean enabled = false;

    private String baseUrl = "https://api.tavily.com";

    private String apiKey;

    /** 单次搜索返回结果数 */
    private int maxResults = 5;

    /** 搜索超时时间（毫秒） */
    private int timeoutMs = 8000;
}
