package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.PageResult;
import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.dto.AdminCompetitionQuery;
import com.cscats.dto.CompetitionSaveRequest;
import com.cscats.service.AdminCompetitionService;
import com.cscats.vo.AdminCompetitionVO;
import org.springframework.validation.annotation.Validated;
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
 * 管理端竞赛维护接口
 */
@RestController
@RequestMapping("/api/admin/competitions")
@RequireRole("ADMIN")
public class AdminCompetitionController {

    private final AdminCompetitionService adminCompetitionService;

    public AdminCompetitionController(AdminCompetitionService adminCompetitionService) {
        this.adminCompetitionService = adminCompetitionService;
    }

    @GetMapping
    public Result<PageResult<AdminCompetitionVO>> list(AdminCompetitionQuery query) {
        return Result.success(adminCompetitionService.page(query));
    }

    @GetMapping("/{id}")
    public Result<AdminCompetitionVO> detail(@PathVariable Long id) {
        return Result.success(adminCompetitionService.detail(id));
    }

    @PostMapping
    @com.cscats.aspect.OpLog(module = "竞赛", action = "新增")
    public Result<Long> create(@Validated @RequestBody CompetitionSaveRequest request, HttpSession session) {
        return Result.success(adminCompetitionService.create(request, LoginUserContext.userId(session)));
    }

    @PutMapping("/{id}")
    @com.cscats.aspect.OpLog(module = "竞赛", action = "修改")
    public Result<Void> update(@PathVariable Long id, @Validated @RequestBody CompetitionSaveRequest request) {
        adminCompetitionService.update(id, request);
        return Result.success(null);
    }

    @PutMapping("/{id}/status")
    @com.cscats.aspect.OpLog(module = "竞赛", action = "上下架")
    public Result<Void> updateStatus(@PathVariable Long id, @RequestParam Integer status) {
        adminCompetitionService.updateStatus(id, status);
        return Result.success(null);
    }
}
