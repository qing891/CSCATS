package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 组队申请 / 邀请
 */
@Data
@TableName("team_request")
public class TeamRequest {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long teamId;

    /** APPLY 申请 / INVITE 邀请 */
    private String type;

    private Long fromUserId;

    private Long toUserId;

    private String reason;

    /** 0待处理 1已通过 2已拒绝 3已撤回 4已失效 */
    private Integer status;

    private String handleRemark;

    private LocalDateTime handledAt;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}
