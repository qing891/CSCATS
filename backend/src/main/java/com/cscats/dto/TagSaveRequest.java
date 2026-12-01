package com.cscats.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

/**
 * 管理端标签保存
 */
@Data
public class TagSaveRequest {

    @NotBlank(message = "请选择标签类型")
    private String type;

    @NotBlank(message = "请填写标签名称")
    @Size(max = 50, message = "标签名称不能超过 50 个字符")
    private String name;

    private Integer sort;

    private Integer status;
}
