package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 组队申请视图
 */
@Data
public class TeamRequestVO {

    private Long id;

    private Long teamId;

    private String teamName;

    private Long competitionId;

    private String competitionName;

    private Long fromUserId;

    private String fromUserName;

    private String fromMajor;

    private String fromGrade;

    private String reason;

    /** 0待处理 1已通过 2已拒绝 3已撤回 4已失效 */
    private Integer status;

    private String statusLabel;

    private String handleRemark;

    private LocalDateTime createdAt;

    private LocalDateTime handledAt;
}
