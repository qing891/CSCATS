package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 管理端用户列表条目
 */
@Data
public class AdminUserVO {

    private Long id;
    private String username;
    private String realName;
    private String phone;
    private String email;
    private String major;
    private String grade;
    private String role;
    private String roleLabel;
    private Integer status;
    private String statusLabel;
    private LocalDateTime createdAt;
}
