package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.PageResult;
import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.dto.AdminUserQuery;
import com.cscats.service.AdminUserService;
import com.cscats.vo.AdminUserVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;

/**
 * 管理端用户接口
 */
@RestController
@RequestMapping("/api/admin/users")
@RequireRole("ADMIN")
public class AdminUserController {

    private final AdminUserService adminUserService;

    public AdminUserController(AdminUserService adminUserService) {
        this.adminUserService = adminUserService;
    }

    @GetMapping
    public Result<PageResult<AdminUserVO>> list(AdminUserQuery query) {
        return Result.success(adminUserService.page(query));
    }

    @PutMapping("/{id}/status")
    @com.cscats.aspect.OpLog(module = "用户", action = "禁用启用")
    public Result<Void> updateStatus(@PathVariable Long id,
                                     @RequestParam Integer status,
                                     HttpSession session) {
        adminUserService.updateStatus(LoginUserContext.userId(session), id, status);
        return Result.success();
    }

    @PutMapping("/{id}/role")
    @com.cscats.aspect.OpLog(module = "用户", action = "调整角色")
    public Result<Void> updateRole(@PathVariable Long id,
                                   @RequestParam String role,
                                   HttpSession session) {
        adminUserService.updateRole(LoginUserContext.userId(session), id, role);
        return Result.success();
    }
}
