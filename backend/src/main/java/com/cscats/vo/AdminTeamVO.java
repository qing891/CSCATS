package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 管理端队伍列表条目
 */
@Data
public class AdminTeamVO {

    private Long id;
    private String name;
    private Long competitionId;
    private String competitionName;
    private String leaderName;
    private Integer memberCount;
    private Integer memberLimit;
    private Integer status;
    private String statusLabel;
    private LocalDateTime recruitDeadline;
    private LocalDateTime createdAt;
    private String roleNames;
}
