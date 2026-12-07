package com.cscats.service;

import com.cscats.config.TavilyProperties;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Tavily 联网搜索：知识库未覆盖时补充实时信息
 */
@Slf4j
@Service
public class TavilySearchService {

    private final TavilyProperties properties;
    private final ObjectMapper objectMapper;

    public TavilySearchService(TavilyProperties properties, ObjectMapper objectMapper) {
        this.properties = properties;
        this.objectMapper = objectMapper;
    }

    public boolean isAvailable() {
        return properties.isEnabled() && !isBlank(properties.getApiKey());
    }

    /**
     * 执行搜索，失败或不启用时返回空结果
     */
    public SearchResponse search(String query) {
        SearchResponse response = new SearchResponse();
        if (!isAvailable() || isBlank(query)) {
            return response;
        }
        try {
            String payload = buildPayload(query);
            String body = post(payload);
            if (body == null) {
                return response;
            }
            JsonNode root = objectMapper.readTree(body);
            response.setAnswer(root.path("answer").asText(""));
            JsonNode results = root.path("results");
            if (results.isArray()) {
                for (JsonNode node : results) {
                    SearchResult result = new SearchResult();
                    result.setTitle(node.path("title").asText(""));
                    result.setUrl(node.path("url").asText(""));
                    result.setContent(node.path("content").asText(""));
                    if (!isBlank(result.getUrl())) {
                        response.getResults().add(result);
                    }
                }
            }
            return response;
        } catch (Exception e) {
            log.warn("Tavily 搜索失败，已降级为本地回答: {}", e.getMessage());
            return response;
        }
    }

    private String buildPayload(String query) throws Exception {
        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("api_key", properties.getApiKey());
        payload.put("query", query);
        payload.put("search_depth", "basic");
        payload.put("max_results", Math.max(1, properties.getMaxResults()));
        payload.put("include_answer", true);
        payload.put("include_raw_content", false);
        return objectMapper.writeValueAsString(payload);
    }

    private String post(String payload) throws Exception {
        String baseUrl = properties.getBaseUrl();
        if (isBlank(baseUrl)) {
            return null;
        }
        String endpoint = baseUrl.endsWith("/") ? baseUrl + "search" : baseUrl + "/search";
        int timeout = properties.getTimeoutMs() > 0 ? properties.getTimeoutMs() : 8000;

        HttpURLConnection connection = (HttpURLConnection) new URL(endpoint).openConnection();
        connection.setRequestMethod("POST");
        connection.setConnectTimeout(Math.min(timeout, 5000));
        connection.setReadTimeout(timeout);
        connection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        connection.setDoOutput(true);

        try (OutputStream output = connection.getOutputStream()) {
            output.write(payload.getBytes(StandardCharsets.UTF_8));
        }

        int status = connection.getResponseCode();
        InputStream stream = status >= 200 && status < 300
                ? connection.getInputStream() : connection.getErrorStream();
        String body = readAll(stream);
        if (status < 200 || status >= 300) {
            log.warn("Tavily 接口返回 {}: {}", status, truncate(body, 200));
            return null;
        }
        return body;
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

    @Data
    public static class SearchResponse {
        private String answer;
        private List<SearchResult> results = new ArrayList<>();
    }

    @Data
    public static class SearchResult {
        private String title;
        private String url;
        private String content;
    }
}
