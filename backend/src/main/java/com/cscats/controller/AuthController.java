package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.Result;
import com.cscats.dto.LoginRequest;
import com.cscats.dto.RegisterRequest;
import com.cscats.service.AuthService;
import com.cscats.vo.LoginUserVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

/**
 * 认证接口
 */
@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping("/register")
    public Result<Void> register(@Valid @RequestBody RegisterRequest request) {
        authService.register(request);
        return Result.success();
    }

    @PostMapping("/login")
    public Result<LoginUserVO> login(@Valid @RequestBody LoginRequest request, HttpSession session) {
        LoginUserVO user = authService.login(request);
        LoginUserContext.set(session, user);
        return Result.success(user);
    }

    @PostMapping("/logout")
    public Result<Void> logout(HttpSession session) {
        LoginUserContext.clear(session);
        session.invalidate();
        return Result.success();
    }

    @GetMapping("/me")
    public Result<LoginUserVO> me(HttpSession session) {
        return Result.success(LoginUserContext.get(session));
    }
}
