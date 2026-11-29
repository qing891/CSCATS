package com.cscats.common;

import com.cscats.vo.LoginUserVO;

import javax.servlet.http.HttpSession;

/**
 * 当前登录用户上下文（基于 Session）
 */
public final class LoginUserContext {

    public static final String SESSION_KEY = "LOGIN_USER";

    private LoginUserContext() {
    }

    public static LoginUserVO get(HttpSession session) {
        if (session == null) {
            return null;
        }
        return (LoginUserVO) session.getAttribute(SESSION_KEY);
    }

    public static void set(HttpSession session, LoginUserVO user) {
        session.setAttribute(SESSION_KEY, user);
    }

    public static void clear(HttpSession session) {
        if (session != null) {
            session.removeAttribute(SESSION_KEY);
        }
    }

    public static Long userId(HttpSession session) {
        LoginUserVO user = get(session);
        return user == null ? null : user.getId();
    }
}
