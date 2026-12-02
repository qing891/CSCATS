package com.cscats.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

/**
 * 管理端公告保存
 */
@Data
public class AnnouncementSaveRequest {

    @NotBlank(message = "请填写公告标题")
    @Size(max = 100, message = "标题不能超过 100 个字符")
    private String title;

    @NotBlank(message = "请填写公告正文")
    private String content;

    @Size(max = 32, message = "分类不能超过 32 个字符")
    private String category;

    /** 是否置顶 0否 1是 */
    private Integer isTop;

    /** 1发布 0撤回 */
    private Integer status;
}
