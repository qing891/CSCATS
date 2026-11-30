package com.cscats.vo;

import lombok.Data;

/**
 * 用户技能（带熟练度）
 */
@Data
public class UserSkillVO {

    private Long tagId;

    private String name;

    /** 熟练度等级 1-4，对应入门/了解/熟练/精通 */
    private Integer level;

    /** 熟练度分值 20/40/70/95 */
    private Integer score;
}
