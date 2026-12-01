package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 组队广场列表项
 */
@Data
public class TeamListItemVO {

    private Long id;

    private String name;

    private String intro;

    private Long competitionId;

    private String competitionName;

    private Long leaderId;

    private String leaderName;

    private Integer memberLimit;

    private Integer memberCount;

    private LocalDateTime recruitDeadline;

    private Integer status;

    private String statusLabel;

    /** 我在队伍中的身份：LEADER / MEMBER（组队广场为空） */
    private String myRole;

    private List<RoleNeedVO> roleNeeds;

    private LocalDateTime createdAt;

    @Data
    public static class RoleNeedVO {

        private Long roleTagId;

        private String roleName;

        private Integer needCount;
    }
}
