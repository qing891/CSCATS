package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 竞赛
 */
@Data
@TableName("competition")
public class Competition {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String name;

    private String shortName;

    private String organizer;

    private String officialUrl;

    /** 官网链接是否已核实 */
    private Integer officialVerified;

    private LocalDateTime signupStart;

    private LocalDateTime signupEnd;

    private LocalDateTime contestStart;

    private LocalDateTime contestEnd;

    private String cover;

    private String description;

    private String remark;

    /** 1上架 0下架 */
    private Integer status;

    private Long createdBy;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;

    @TableLogic
    private Integer deleted;
}
