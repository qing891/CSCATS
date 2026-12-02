package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.PageResult;
import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.dto.AdminAnnouncementQuery;
import com.cscats.dto.AnnouncementSaveRequest;
import com.cscats.service.AdminAnnouncementService;
import com.cscats.vo.AdminAnnouncementVO;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;

/**
 * 管理端公告接口
 */
@RestController
@RequestMapping("/api/admin/announcements")
@RequireRole("ADMIN")
public class AdminAnnouncementController {

    private final AdminAnnouncementService adminAnnouncementService;

    public AdminAnnouncementController(AdminAnnouncementService adminAnnouncementService) {
        this.adminAnnouncementService = adminAnnouncementService;
    }

    @GetMapping
    public Result<PageResult<AdminAnnouncementVO>> list(AdminAnnouncementQuery query) {
        return Result.success(adminAnnouncementService.page(query));
    }

    @PostMapping
    @com.cscats.aspect.OpLog(module = "公告", action = "新增")
    public Result<Long> create(@Validated @RequestBody AnnouncementSaveRequest request, HttpSession session) {
        return Result.success(adminAnnouncementService.create(request, LoginUserContext.userId(session)));
    }

    @PutMapping("/{id}")
    @com.cscats.aspect.OpLog(module = "公告", action = "修改")
    public Result<Void> update(@PathVariable Long id, @Validated @RequestBody AnnouncementSaveRequest request) {
        adminAnnouncementService.update(id, request);
        return Result.success();
    }

    @PutMapping("/{id}/status")
    @com.cscats.aspect.OpLog(module = "公告", action = "发布撤回")
    public Result<Void> updateStatus(@PathVariable Long id, @RequestParam Integer status) {
        adminAnnouncementService.updateStatus(id, status);
        return Result.success();
    }

    @PutMapping("/{id}/top")
    @com.cscats.aspect.OpLog(module = "公告", action = "置顶")
    public Result<Void> updateTop(@PathVariable Long id, @RequestParam Integer isTop) {
        adminAnnouncementService.updateTop(id, isTop);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    @com.cscats.aspect.OpLog(module = "公告", action = "删除")
    public Result<Void> delete(@PathVariable Long id) {
        adminAnnouncementService.delete(id);
        return Result.success();
    }
}
