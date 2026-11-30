package com.cscats.dto;

import lombok.Data;

import javax.validation.Valid;
import javax.validation.constraints.Email;
import javax.validation.constraints.Max;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Pattern;
import javax.validation.constraints.Size;
import java.util.List;

/**
 * 个人档案更新请求（整表提交）
 */
@Data
public class ProfileUpdateRequest {

    @Size(max = 32, message = "姓名长度不能超过 32 个字符")
    private String realName;

    @Pattern(regexp = "^1[3-9]\\d{9}$", message = "手机号格式不正确")
    private String phone;

    @Email(message = "邮箱格式不正确")
    @Size(max = 64, message = "邮箱长度不能超过 64 个字符")
    private String email;

    @Size(max = 32, message = "学号长度不能超过 32 个字符")
    private String studentNo;

    @Size(max = 64, message = "专业长度不能超过 64 个字符")
    private String major;

    @Size(max = 16, message = "年级长度不能超过 16 个字符")
    private String grade;

    /** 个人能力与组队诉求描述，最多 500 字 */
    @Size(max = 500, message = "个人能力与组队诉求描述不能超过 500 个字符")
    private String bio;

    /** 档案角色定位，必须为 ROLE 标签 */
    private Long roleTagId;

    /** 技能列表；为 null 表示不修改 */
    @Valid
    private List<SkillItem> skills;

    /** 竞赛意向（CATEGORY 标签 ID）；为 null 表示不修改 */
    private List<Long> intentionTagIds;

    @Data
    public static class SkillItem {

        @NotNull(message = "技能标签不能为空")
        private Long tagId;

        /** 熟练度等级：1 入门 / 2 了解 / 3 熟练 / 4 精通 */
        @NotNull(message = "请选择技能熟练度")
        @Min(value = 1, message = "熟练度取值 1-4")
        @Max(value = 4, message = "熟练度取值 1-4")
        private Integer level;
    }
}
