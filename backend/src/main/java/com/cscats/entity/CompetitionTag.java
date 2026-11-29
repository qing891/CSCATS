package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 竞赛标签
 */
@Data
@TableName("competition_tag")
public class CompetitionTag {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long competitionId;

    private Long tagId;
}
