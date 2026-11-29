package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * AI 匹配结果缓存
 */
@Data
@TableName("ai_match_result")
public class AiMatchResult {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long userId;

    /** TEAM / USER */
    private String targetType;

    private Long targetId;

    private BigDecimal score;

    private String reasons;

    private String missingSkills;

    /** AI / LOCAL / CACHE */
    private String source;

    /** 0待处理 1已接纳 2已忽略 3已失效 */
    private Integer status;

    private LocalDateTime createdAt;

    private LocalDateTime expireAt;
}
