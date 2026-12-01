package com.cscats.dto;

import lombok.Data;

import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 * 提交组队申请
 */
@Data
public class TeamApplyRequest {

    @NotNull(message = "请选择队伍")
    private Long teamId;

    @Size(max = 500, message = "申请理由不能超过 500 个字符")
    private String reason;
}
