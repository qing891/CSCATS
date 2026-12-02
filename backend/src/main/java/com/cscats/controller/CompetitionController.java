package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.PageResult;
import com.cscats.common.Result;
import com.cscats.dto.CompetitionQuery;
import com.cscats.service.CompetitionService;
import com.cscats.vo.CompetitionDetailVO;
import com.cscats.vo.CompetitionListItemVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;

/**
 * 竞赛接口
 */
@RestController
@RequestMapping("/api/competitions")
public class CompetitionController {

    private final CompetitionService competitionService;

    public CompetitionController(CompetitionService competitionService) {
        this.competitionService = competitionService;
    }

    /**
     * 竞赛列表：关键词、类别、级别、专业、报名状态筛选，支持报名截止/热度/最新排序
     */
    @GetMapping
    public Result<PageResult<CompetitionListItemVO>> list(CompetitionQuery query) {
        return Result.success(competitionService.page(query));
    }

    /**
     * 竞赛详情
     */
    @GetMapping("/{id}")
    public Result<CompetitionDetailVO> detail(@PathVariable Long id, HttpSession session) {
        return Result.success(competitionService.detail(id, LoginUserContext.userId(session)));
    }
}
