package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.Result;
import com.cscats.service.MatchService;
import com.cscats.vo.MatchCaptainTeamVO;
import com.cscats.vo.MatchCompetitionVO;
import com.cscats.vo.MatchTeamVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 智能匹配接口
 */
@RestController
@RequestMapping("/api/matches")
public class MatchController {

    private final MatchService matchService;

    public MatchController(MatchService matchService) {
        this.matchService = matchService;
    }

    @GetMapping("/teams")
    public Result<List<MatchTeamVO>> teams(HttpSession session) {
        return Result.success(matchService.matchTeams(LoginUserContext.userId(session)));
    }

    /**
     * 队员视角：按意向学科推荐竞赛，并在竞赛下列出推荐队伍
     */
    @GetMapping("/competitions")
    public Result<List<MatchCompetitionVO>> competitions(HttpSession session) {
        return Result.success(matchService.matchCompetitions(LoginUserContext.userId(session)));
    }

    /**
     * 队长视角：为我带的队伍推荐队员
     */
    @GetMapping("/members")
    public Result<List<MatchCaptainTeamVO>> members(HttpSession session) {
        return Result.success(matchService.matchMembers(LoginUserContext.userId(session)));
    }
}
