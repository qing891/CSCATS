package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 管理端标签视图
 */
@Data
public class AdminTagVO {

    private Long id;

    private String type;

    private String name;

    private Integer sort;

    private Integer status;

    private String statusLabel;

    /** 被竞赛 / 用户档案 / 队伍需求引用的总次数 */
    private Long usageCount;

    private LocalDateTime createdAt;
}
