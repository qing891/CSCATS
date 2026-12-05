package com.cscats.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ViewControllerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Web 配置：注册拦截器
 */
@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    private final LoginInterceptor loginInterceptor;

    public WebMvcConfig(LoginInterceptor loginInterceptor) {
        this.loginInterceptor = loginInterceptor;
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(loginInterceptor)
                .addPathPatterns("/api/**")
                .excludePathPatterns(
                        "/api/auth/login",
                        "/api/auth/register"
                );
    }

    /**
     * 前端使用 history 路由，刷新页面时把已知前端路径转发到 index.html
     */
    @Override
    public void addViewControllers(ViewControllerRegistry registry) {
        String[] routes = {
                "/competitions", "/competitions/*",
                "/recruitments", "/recruitments/*",
                "/teams", "/teams/*",
                "/applications", "/favorites", "/matches", "/profile",
                "/notifications", "/announcements", "/announcements/*",
                "/friends",
                "/403",
                "/admin", "/admin/dashboard", "/admin/competitions", "/admin/tags",
                "/admin/teams", "/admin/teams/*", "/admin/users", "/admin/users/*",
                "/admin/announcements", "/admin/logs"
        };
        for (String route : routes) {
            registry.addViewController(route).setViewName("forward:/index.html");
        }
    }
}
