package com.cscats.service;

import com.cscats.config.AiProperties;
import com.cscats.config.AssistantProperties;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * 通用大模型对话调用：复用现有 OpenAI 兼容配置
 */
@Slf4j
@Service
public class LlmChatService {

    private final AiProperties aiProperties;
    private final AssistantProperties assistantProperties;
    private final ObjectMapper objectMapper;

    public LlmChatService(AiProperties aiProperties,
                          AssistantProperties assistantProperties,
                          ObjectMapper objectMapper) {
        this.aiProperties = aiProperties;
        this.assistantProperties = assistantProperties;
        this.objectMapper = objectMapper;
    }

    /**
     * 模型是否可用：需要开启开关、配置 Key 与 BaseUrl
     */
    public boolean isAvailable() {
        return aiProperties.isEnabled()
                && !isBlank(aiProperties.getApiKey())
                && !isBlank(aiProperties.getBaseUrl())
                && !isBlank(aiProperties.getModel());
    }

    /**
     * 发起一次对话
     *
     * @param messages 完整消息列表（含 system / user / assistant）
     * @return 模型回复；调用失败返回 null
     */
    public String chat(List<Map<String, String>> messages, double temperature, int maxTokens) {
        if (!isAvailable() || messages == null || messages.isEmpty()) {
            return null;
        }
        try {
            String payload = buildPayload(messages, temperature, maxTokens);
            String response = post(payload);
            if (response == null) {
                return null;
            }
            JsonNode root = objectMapper.readTree(response);
            JsonNode content = root.path("choices").path(0).path("message").path("content");
            return content.isMissingNode() || content.isNull() ? null : content.asText();
        } catch (Exception e) {
            log.warn("AI 助手模型调用失败: {}", e.getMessage());
            return null;
        }
    }

    private String buildPayload(List<Map<String, String>> messages, double temperature, int maxTokens) throws Exception {
        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("model", aiProperties.getModel());
        payload.put("temperature", temperature);
        payload.put("max_tokens", maxTokens);
        payload.put("messages", messages);
        return objectMapper.writeValueAsString(payload);
    }

    private String post(String payload) throws Exception {
        String baseUrl = aiProperties.getBaseUrl();
        String endpoint = baseUrl.endsWith("/") ? baseUrl + "chat/completions" : baseUrl + "/chat/completions";
        int timeout = assistantProperties.getTimeoutMs() > 0 ? assistantProperties.getTimeoutMs() : 30000;

        HttpURLConnection connection = (HttpURLConnection) new URL(endpoint).openConnection();
        connection.setRequestMethod("POST");
        connection.setConnectTimeout(Math.min(timeout, 10000));
        connection.setReadTimeout(timeout);
        connection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        connection.setRequestProperty("Authorization", "Bearer " + aiProperties.getApiKey());
        connection.setDoOutput(true);

        try (OutputStream output = connection.getOutputStream()) {
            output.write(payload.getBytes(StandardCharsets.UTF_8));
        }

        int status = connection.getResponseCode();
        InputStream stream = status >= 200 && status < 300
                ? connection.getInputStream() : connection.getErrorStream();
        String response = readAll(stream);
        if (status < 200 || status >= 300) {
            log.warn("AI 助手接口返回 {}: {}", status, truncate(response, 200));
            return null;
        }
        return response;
    }

    private String readAll(InputStream stream) throws Exception {
        if (stream == null) {
            return "";
        }
        StringBuilder builder = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(stream, StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null && builder.length() < 60000) {
                builder.append(line);
            }
        }
        return builder.toString();
    }

    private String truncate(String text, int max) {
        if (text == null) {
            return null;
        }
        return text.length() <= max ? text : text.substring(0, max);
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
