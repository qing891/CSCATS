package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.Result;
import com.cscats.service.NotificationService;
import com.cscats.vo.NotificationVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 站内通知接口
 */
@RestController
@RequestMapping("/api/notifications")
public class NotificationController {

    private final NotificationService notificationService;

    public NotificationController(NotificationService notificationService) {
        this.notificationService = notificationService;
    }

    @GetMapping
    public Result<List<NotificationVO>> list(@RequestParam(required = false) Boolean onlyUnread,
                                             HttpSession session) {
        return Result.success(notificationService.list(LoginUserContext.userId(session), onlyUnread));
    }

    @GetMapping("/unread-count")
    public Result<Long> unreadCount(HttpSession session) {
        return Result.success(notificationService.unreadCount(LoginUserContext.userId(session)));
    }

    @PutMapping("/{id}/read")
    public Result<Void> markRead(@PathVariable Long id, HttpSession session) {
        notificationService.markRead(LoginUserContext.userId(session), id);
        return Result.success();
    }

    @PutMapping("/read-all")
    public Result<Void> markAllRead(HttpSession session) {
        notificationService.markAllRead(LoginUserContext.userId(session));
        return Result.success();
    }
}
