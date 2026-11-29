package com.cscats.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * AI 匹配配置
 */
@Data
@Component
@ConfigurationProperties(prefix = "ai")
public class AiProperties {

    private boolean enabled = false;

    private String baseUrl;

    private String apiKey;

    private String model;

    private int timeout = 5000;

    private int cacheHours = 24;
}
