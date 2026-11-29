package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 操作日志
 */
@Data
@TableName("operation_log")
public class OperationLog {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long userId;

    private String username;

    private String role;

    private String module;

    private String action;

    private String method;

    private String params;

    private String ip;

    /** 1成功 0失败 */
    private Integer result;

    private String errorMsg;

    private Integer costMs;

    private LocalDateTime createdAt;
}
