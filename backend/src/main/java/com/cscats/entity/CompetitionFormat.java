package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 竞赛参赛形式
 */
@Data
@TableName("competition_format")
public class CompetitionFormat {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long competitionId;

    /** SOLO 个人 / TEAM 团队 / MIXED 均可 */
    private String mode;

    private Integer minSize;

    private Integer maxSize;
}
