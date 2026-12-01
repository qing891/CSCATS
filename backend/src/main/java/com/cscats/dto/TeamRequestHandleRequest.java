package com.cscats.dto;

import lombok.Data;

import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 * 队长处理申请
 */
@Data
public class TeamRequestHandleRequest {

    @NotNull(message = "请选择处理结果")
    private Boolean approve;

    @Size(max = 255, message = "处理备注不能超过 255 个字符")
    private String remark;
}
