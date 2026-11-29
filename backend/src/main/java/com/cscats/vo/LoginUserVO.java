package com.cscats.vo;

import lombok.Data;

/**
 * 登录用户信息（存入 Session，不下发密码）
 */
@Data
public class LoginUserVO {

    private Long id;

    private String username;

    private String realName;

    private String role;

    private String avatar;
}
