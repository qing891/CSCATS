package com.cscats.vo;

import lombok.Data;

import java.util.List;

/**
 * 个人档案
 */
@Data
public class ProfileVO {

    private Long id;

    private String username;

    private String realName;

    private String phone;

    private String email;

    private String studentNo;

    private String major;

    private String grade;

    /** 个人能力与组队诉求描述 */
    private String bio;

    private Long roleTagId;

    private String roleTagName;

    private String avatar;

    /** 档案完整度 0-100 */
    private int completeness;

    private List<UserSkillVO> skills;

    /** 竞赛意向（学科类别标签） */
    private List<TagVO> intentions;
}
