package com.cscats.controller;

import com.cscats.aspect.OpLog;
import com.cscats.common.BusinessException;
import com.cscats.common.LoginUserContext;
import com.cscats.common.Result;
import com.cscats.common.ResultCode;
import com.cscats.dto.PasswordChangeRequest;
import com.cscats.dto.ProfileUpdateRequest;
import com.cscats.service.ProfileService;
import com.cscats.vo.ProfileVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

/**
 * 个人档案接口
 */
@RestController
@RequestMapping("/api/profile")
public class ProfileController {

    private final ProfileService profileService;

    public ProfileController(ProfileService profileService) {
        this.profileService = profileService;
    }

    @GetMapping
    public Result<ProfileVO> get(HttpSession session) {
        return Result.success(profileService.get(currentUserId(session)));
    }

    @PutMapping
    @OpLog(module = "个人档案", action = "修改")
    public Result<ProfileVO> update(@Valid @RequestBody ProfileUpdateRequest request, HttpSession session) {
        return Result.success(profileService.update(currentUserId(session), request));
    }

    @PutMapping("/password")
    public Result<Void> changePassword(@Valid @RequestBody PasswordChangeRequest request, HttpSession session) {
        profileService.changePassword(currentUserId(session), request);
        return Result.success();
    }

    private Long currentUserId(HttpSession session) {
        Long userId = LoginUserContext.userId(session);
        if (userId == null) {
            throw new BusinessException(ResultCode.UNAUTHORIZED);
        }
        return userId;
    }
}
