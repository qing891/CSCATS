package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.PageResult;
import com.cscats.common.Result;
import com.cscats.dto.TeamCreateRequest;
import com.cscats.dto.TeamQuery;
import com.cscats.service.TeamService;
import com.cscats.vo.TeamDetailVO;
import com.cscats.vo.TeamListItemVO;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 队伍（招募）接口
 */
@RestController
@RequestMapping("/api/teams")
public class TeamController {

    private final TeamService teamService;

    public TeamController(TeamService teamService) {
        this.teamService = teamService;
    }

    /**
     * 组队广场：招募列表
     */
    @GetMapping
    public Result<PageResult<TeamListItemVO>> list(TeamQuery query) {
        return Result.success(teamService.page(query));
    }

    /**
     * 我的队伍：我创建与加入的队伍
     */
    @GetMapping("/my")
    public Result<List<TeamListItemVO>> my(HttpSession session) {
        return Result.success(teamService.my(LoginUserContext.userId(session)));
    }

    /**
     * 发布招募：创建队伍并写入需求角色
     */
    @PostMapping
    public Result<Long> create(@Validated @RequestBody TeamCreateRequest request, HttpSession session) {
        return Result.success(teamService.create(LoginUserContext.userId(session), request));
    }

    /**
     * 队伍（招募）详情
     */
    @GetMapping("/{id}")
    public Result<TeamDetailVO> detail(@PathVariable Long id) {
        return Result.success(teamService.detail(id));
    }
}
