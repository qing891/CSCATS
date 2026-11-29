package com.cscats.service;

import com.cscats.dto.LoginRequest;
import com.cscats.dto.RegisterRequest;
import com.cscats.vo.LoginUserVO;

/**
 * 认证服务
 */
public interface AuthService {

    /**
     * 注册学生账号
     */
    void register(RegisterRequest request);

    /**
     * 账号密码登录，成功返回登录用户信息
     */
    LoginUserVO login(LoginRequest request);
}
