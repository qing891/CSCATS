package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.PageResult;
import com.cscats.common.Result;
import com.cscats.service.AnnouncementService;
import com.cscats.vo.AnnouncementDetailVO;
import com.cscats.vo.AnnouncementVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;

/**
 * 学生端公告接口
 */
@RestController
@RequestMapping("/api/announcements")
public class AnnouncementController {

    private final AnnouncementService announcementService;

    public AnnouncementController(AnnouncementService announcementService) {
        this.announcementService = announcementService;
    }

    @GetMapping
    public Result<PageResult<AnnouncementVO>> list(@RequestParam(defaultValue = "1") long page,
                                                   @RequestParam(defaultValue = "10") long size,
                                                   HttpSession session) {
        return Result.success(announcementService.page(page, size, LoginUserContext.userId(session)));
    }

    @GetMapping("/{id}")
    public Result<AnnouncementDetailVO> detail(@PathVariable Long id, HttpSession session) {
        return Result.success(announcementService.detail(id, LoginUserContext.userId(session)));
    }
}
