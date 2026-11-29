package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 队伍需求角色
 */
@Data
@TableName("team_role_need")
public class TeamRoleNeed {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long teamId;

    private Long roleTagId;

    private Integer needCount;
}
