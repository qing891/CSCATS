package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.Result;
import com.cscats.dto.TeamApplyRequest;
import com.cscats.dto.TeamRequestHandleRequest;
import com.cscats.service.TeamRequestService;
import com.cscats.vo.TeamRequestVO;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 组队申请与审批接口
 */
@RestController
@RequestMapping("/api/team-requests")
public class TeamRequestController {

    private final TeamRequestService teamRequestService;

    public TeamRequestController(TeamRequestService teamRequestService) {
        this.teamRequestService = teamRequestService;
    }

    @PostMapping
    public Result<Long> apply(@Validated @RequestBody TeamApplyRequest request, HttpSession session) {
        return Result.success(teamRequestService.apply(LoginUserContext.userId(session), request));
    }

    @GetMapping("/mine")
    public Result<List<TeamRequestVO>> mine(HttpSession session) {
        return Result.success(teamRequestService.mine(LoginUserContext.userId(session)));
    }

    @GetMapping("/inbox")
    public Result<List<TeamRequestVO>> inbox(HttpSession session) {
        return Result.success(teamRequestService.inbox(LoginUserContext.userId(session)));
    }

    @PutMapping("/{id}/handle")
    public Result<Void> handle(@PathVariable Long id,
                               @Validated @RequestBody TeamRequestHandleRequest request,
                               HttpSession session) {
        teamRequestService.handle(LoginUserContext.userId(session), id, request);
        return Result.success();
    }

    @PutMapping("/{id}/withdraw")
    public Result<Void> withdraw(@PathVariable Long id, HttpSession session) {
        teamRequestService.withdraw(LoginUserContext.userId(session), id);
        return Result.success();
    }
}
