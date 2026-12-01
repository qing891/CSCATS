package com.cscats.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 管理端新增 / 编辑竞赛请求
 */
@Data
public class CompetitionSaveRequest {

    @NotBlank(message = "请填写竞赛名称")
    @Size(max = 128, message = "竞赛名称不能超过 128 个字符")
    private String name;

    @Size(max = 64, message = "简称不能超过 64 个字符")
    private String shortName;

    @Size(max = 128, message = "主办方不能超过 128 个字符")
    private String organizer;

    @Size(max = 500, message = "官网链接不能超过 500 个字符")
    private String officialUrl;

    private Boolean officialVerified;

    private LocalDateTime signupStart;

    private LocalDateTime signupEnd;

    private LocalDateTime contestStart;

    private LocalDateTime contestEnd;

    private String description;

    @Size(max = 255, message = "备注不能超过 255 个字符")
    private String remark;

    /** 1 上架 0 下架，默认上架 */
    private Integer status;

    /** 学科类别标签 ID */
    private List<Long> categoryIds;

    /** 竞赛级别标签 ID */
    private Long levelId;
}
