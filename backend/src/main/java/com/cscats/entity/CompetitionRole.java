package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 竞赛可选队内角色
 */
@Data
@TableName("competition_role")
public class CompetitionRole {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long competitionId;

    private Long roleTagId;

    private Integer sort;
}
