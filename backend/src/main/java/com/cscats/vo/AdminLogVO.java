package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 管理端操作日志条目
 */
@Data
public class AdminLogVO {

    private Long id;
    private Long userId;
    private String username;
    private String role;
    private String roleLabel;
    private String module;
    private String action;
    private String method;
    private String params;
    private String ip;
    private Integer result;
    private String resultLabel;
    private String errorMsg;
    private Integer costMs;
    private LocalDateTime createdAt;
}
