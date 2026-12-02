package com.cscats.controller;

import com.cscats.common.PageResult;
import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.dto.AdminTeamQuery;
import com.cscats.service.AdminTeamService;
import com.cscats.service.TeamService;
import com.cscats.vo.AdminTeamVO;
import com.cscats.vo.TeamDetailVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 管理端队伍接口
 */
@RestController
@RequestMapping("/api/admin/teams")
@RequireRole("ADMIN")
public class AdminTeamController {

    private final AdminTeamService adminTeamService;
    private final TeamService teamService;

    public AdminTeamController(AdminTeamService adminTeamService, TeamService teamService) {
        this.adminTeamService = adminTeamService;
        this.teamService = teamService;
    }

    @GetMapping
    public Result<PageResult<AdminTeamVO>> list(AdminTeamQuery query) {
        return Result.success(adminTeamService.page(query));
    }

    @GetMapping("/{id}")
    public Result<TeamDetailVO> detail(@PathVariable Long id) {
        return Result.success(teamService.detail(id));
    }

    @PutMapping("/{id}/dissolve")
    @com.cscats.aspect.OpLog(module = "队伍", action = "解散")
    public Result<Void> dissolve(@PathVariable Long id) {
        adminTeamService.dissolve(id);
        return Result.success();
    }
}
