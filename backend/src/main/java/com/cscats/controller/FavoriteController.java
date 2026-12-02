package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.Result;
import com.cscats.service.FavoriteService;
import com.cscats.vo.FavoriteItemVO;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 竞赛收藏接口
 */
@RestController
@RequestMapping("/api/favorites")
public class FavoriteController {

    private final FavoriteService favoriteService;

    public FavoriteController(FavoriteService favoriteService) {
        this.favoriteService = favoriteService;
    }

    @GetMapping
    public Result<List<FavoriteItemVO>> list(HttpSession session) {
        return Result.success(favoriteService.list(LoginUserContext.userId(session)));
    }

    @PostMapping("/{competitionId}")
    public Result<Void> add(@PathVariable Long competitionId, HttpSession session) {
        favoriteService.add(LoginUserContext.userId(session), competitionId);
        return Result.success();
    }

    @DeleteMapping("/{competitionId}")
    public Result<Void> remove(@PathVariable Long competitionId, HttpSession session) {
        favoriteService.remove(LoginUserContext.userId(session), competitionId);
        return Result.success();
    }
}
