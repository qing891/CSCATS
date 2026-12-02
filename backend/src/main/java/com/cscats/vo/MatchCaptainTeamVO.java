package com.cscats.vo;

import lombok.Data;

import java.util.List;

/**
 * 智能匹配 · 我作为队长的队伍及推荐队员
 */
@Data
public class MatchCaptainTeamVO {

    private Long teamId;
    private String teamName;
    private Long competitionId;
    private String competitionName;
    private Integer memberCount;
    private Integer memberLimit;

    /** 队伍需要的角色名称 */
    private List<String> needRoles;

    /** 推荐队员 */
    private List<MatchMemberVO> candidates;
}
