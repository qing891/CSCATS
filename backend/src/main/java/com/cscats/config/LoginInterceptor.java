package com.cscats.config;

import com.cscats.common.BusinessException;
import com.cscats.common.LoginUserContext;
import com.cscats.common.RequireRole;
import com.cscats.common.ResultCode;
import com.cscats.vo.LoginUserVO;
import org.springframework.stereotype.Component;
import org.springframework.web.method.HandlerMethod;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.Arrays;

/**
 * 登录与角色拦截器：后端是唯一权限边界
 */
@Component
public class LoginInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        if (!(handler instanceof HandlerMethod)) {
            return true;
        }
        HandlerMethod handlerMethod = (HandlerMethod) handler;
        LoginUserVO user = LoginUserContext.get(request.getSession(false));
        if (user == null) {
            writeJson(response, ResultCode.UNAUTHORIZED);
            return false;
        }
        RequireRole requireRole = handlerMethod.getMethodAnnotation(RequireRole.class);
        if (requireRole == null) {
            requireRole = handlerMethod.getBeanType().getAnnotation(RequireRole.class);
        }
        if (requireRole != null && !Arrays.asList(requireRole.value()).contains(user.getRole())) {
            writeJson(response, ResultCode.FORBIDDEN);
            return false;
        }
        return true;
    }

    private void writeJson(HttpServletResponse response, ResultCode code) throws Exception {
        response.setStatus(HttpServletResponse.SC_OK);
        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().write("{\"code\":" + code.getCode() + ",\"message\":\"" + code.getMessage() + "\",\"data\":null}");
    }
}
