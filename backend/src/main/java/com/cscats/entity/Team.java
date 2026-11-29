package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 队伍（含招募信息）
 */
@Data
@TableName("team")
public class Team {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long competitionId;

    private Long leaderId;

    private String name;

    private String intro;

    /** 队伍总人数上限（含队长） */
    private Integer memberLimit;

    /** 当前成员数（含队长） */
    private Integer memberCount;

    private LocalDateTime recruitDeadline;

    /** 1招募中 2已满员 3已关闭 4已解散 5已结束 */
    private Integer status;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;

    @TableLogic
    private Integer deleted;
}
