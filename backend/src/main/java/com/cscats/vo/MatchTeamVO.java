package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 智能匹配 · 推荐队伍
 */
@Data
public class MatchTeamVO {

    private Long teamId;
    private String teamName;
    private Long competitionId;
    private String competitionName;
    private Long leaderId;
    private String leaderName;
    private Integer memberCount;
    private Integer memberLimit;
    private LocalDateTime recruitDeadline;

    /** 队伍需要的角色名称 */
    private List<String> needRoles;
    /** 我能胜任的角色 */
    private List<String> matchedRoles;
    /** 与需求相关的我的技能，格式：技能名 · 等级 */
    private List<String> matchedSkills;

    /** 匹配分 0-100 */
    private Integer score;
    /** 匹配说明 */
    private String reason;
}
