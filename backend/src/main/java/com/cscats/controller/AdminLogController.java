package com.cscats.controller;

import com.cscats.common.PageResult;
import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.dto.AdminLogQuery;
import com.cscats.service.AdminLogService;
import com.cscats.vo.AdminLogVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 管理端操作日志接口
 */
@RestController
@RequestMapping("/api/admin/logs")
@RequireRole("ADMIN")
public class AdminLogController {

    private final AdminLogService adminLogService;

    public AdminLogController(AdminLogService adminLogService) {
        this.adminLogService = adminLogService;
    }

    @GetMapping
    public Result<PageResult<AdminLogVO>> list(AdminLogQuery query) {
        return Result.success(adminLogService.page(query));
    }
}
