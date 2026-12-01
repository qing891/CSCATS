package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 队伍（招募）详情
 */
@Data
public class TeamDetailVO {

    private Long id;

    private Long competitionId;

    private String competitionName;

    private String name;

    private String intro;

    private Integer memberLimit;

    private Integer memberCount;

    private LocalDateTime recruitDeadline;

    /** 1招募中 2已满员 3已关闭 4已解散 5已结束 */
    private Integer status;

    private String statusLabel;

    private Long leaderId;

    private String leaderName;

    private List<RoleNeedVO> roleNeeds;

    private List<MemberVO> members;

    @Data
    public static class RoleNeedVO {

        private Long roleTagId;

        private String roleName;

        private Integer needCount;
    }

    @Data
    public static class MemberVO {

        private Long userId;

        private String realName;

        private String role;

        private Long roleTagId;

        private String roleTagName;

        /** 该队员的技能画像（11 项技能大类，未填写为 0） */
        private List<SkillVO> skills;
    }

    @Data
    public static class SkillVO {

        private Long skillTagId;

        private String name;

        private Integer proficiency;
    }
}
