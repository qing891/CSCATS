package com.cscats.dto;

import lombok.Data;

import javax.validation.Valid;
import javax.validation.constraints.Max;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 发布招募（创建队伍）请求
 */
@Data
public class TeamCreateRequest {

    @NotNull(message = "请选择所属竞赛")
    private Long competitionId;

    @NotBlank(message = "请填写队伍名称")
    @Size(max = 64, message = "队伍名称不能超过 64 个字符")
    private String name;

    @Size(max = 500, message = "队伍简介不能超过 500 个字符")
    private String intro;

    @NotNull(message = "请填写人数上限")
    @Min(value = 2, message = "人数上限至少 2 人")
    @Max(value = 20, message = "人数上限最多 20 人")
    private Integer memberLimit;

    @NotNull(message = "请选择招新截止时间")
    private LocalDateTime recruitDeadline;

    /** 需求角色，可为空 */
    @Valid
    private List<RoleNeedItem> roleNeeds;

    @Data
    public static class RoleNeedItem {

        @NotNull(message = "需求角色不能为空")
        private Long roleTagId;

        @NotNull(message = "请填写需求人数")
        @Min(value = 1, message = "需求人数至少 1 人")
        @Max(value = 10, message = "需求人数最多 10 人")
        private Integer needCount;
    }
}
