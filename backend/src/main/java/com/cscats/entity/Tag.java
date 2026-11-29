package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 标签字典：CATEGORY / LEVEL / SUIT_MAJOR / SKILL / ROLE
 */
@Data
@TableName("tag")
public class Tag {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String type;

    private String name;

    private Integer sort;

    private Integer status;

    private LocalDateTime createdAt;
}
