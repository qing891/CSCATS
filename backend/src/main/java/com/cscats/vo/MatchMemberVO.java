package com.cscats.vo;

import lombok.Data;

import java.util.List;

/**
 * 智能匹配 · 队长视角推荐的队员
 */
@Data
public class MatchMemberVO {

    private Long userId;
    private String name;
    private String major;
    private String grade;

    /** 匹配分 0-100 */
    private Integer score;
    /** 能胜任的角色 */
    private List<String> matchedRoles;
    /** 与需求相关的技能，格式：技能名 · 等级 */
    private List<String> matchedSkills;
    /** 匹配说明 */
    private String reason;
}
