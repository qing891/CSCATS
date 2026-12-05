package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.dto.FriendRequestCreateRequest;
import com.cscats.dto.FriendRequestHandleRequest;
import com.cscats.service.FriendService;
import com.cscats.vo.FriendRelationVO;
import com.cscats.vo.FriendRequestVO;
import com.cscats.vo.FriendUnreadVO;
import com.cscats.vo.FriendVO;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 好友申请与好友关系接口
 */
@RestController
@RequestMapping("/api/friends")
@RequireRole("STUDENT")
public class FriendController {

    private final FriendService friendService;

    public FriendController(FriendService friendService) {
        this.friendService = friendService;
    }

    @GetMapping
    public Result<List<FriendVO>> list(HttpSession session) {
        return Result.success(friendService.listFriends(LoginUserContext.userId(session)));
    }

    @GetMapping("/requests/inbox")
    public Result<List<FriendRequestVO>> inbox(HttpSession session) {
        return Result.success(friendService.inbox(LoginUserContext.userId(session)));
    }

    @GetMapping("/requests/outbox")
    public Result<List<FriendRequestVO>> outbox(HttpSession session) {
        return Result.success(friendService.outbox(LoginUserContext.userId(session)));
    }

    @PostMapping("/requests")
    public Result<Long> send(@Validated @RequestBody FriendRequestCreateRequest request, HttpSession session) {
        return Result.success(friendService.sendRequest(LoginUserContext.userId(session), request));
    }

    @PutMapping("/requests/{id}/handle")
    public Result<Void> handle(@PathVariable Long id,
                               @Validated @RequestBody FriendRequestHandleRequest request,
                               HttpSession session) {
        friendService.handle(LoginUserContext.userId(session), id, request);
        return Result.success();
    }

    @PutMapping("/requests/{id}/withdraw")
    public Result<Void> withdraw(@PathVariable Long id, HttpSession session) {
        friendService.withdraw(LoginUserContext.userId(session), id);
        return Result.success();
    }

    @GetMapping("/relations")
    public Result<List<FriendRelationVO>> relations(@RequestParam(required = false) List<Long> userIds,
                                                    HttpSession session) {
        return Result.success(friendService.relations(LoginUserContext.userId(session), userIds));
    }

    @GetMapping("/unread-summary")
    public Result<FriendUnreadVO> unreadSummary(HttpSession session) {
        return Result.success(friendService.unreadSummary(LoginUserContext.userId(session)));
    }

    @DeleteMapping("/{friendId}")
    public Result<Void> remove(@PathVariable Long friendId, HttpSession session) {
        friendService.removeFriend(LoginUserContext.userId(session), friendId);
        return Result.success();
    }
}
