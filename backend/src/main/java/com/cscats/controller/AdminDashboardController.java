package com.cscats.controller;

import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.service.AdminDashboardService;
import com.cscats.vo.AdminDashboardVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 管理端仪表盘接口
 */
@RestController
@RequestMapping("/api/admin/dashboard")
@RequireRole("ADMIN")
public class AdminDashboardController {

    private final AdminDashboardService adminDashboardService;

    public AdminDashboardController(AdminDashboardService adminDashboardService) {
        this.adminDashboardService = adminDashboardService;
    }

    @GetMapping
    public Result<AdminDashboardVO> overview() {
        return Result.success(adminDashboardService.overview());
    }
}
