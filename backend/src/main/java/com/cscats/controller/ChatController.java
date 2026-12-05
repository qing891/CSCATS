package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.dto.ChatSendRequest;
import com.cscats.service.ChatService;
import com.cscats.vo.ChatMessageVO;
import org.springframework.validation.annotation.Validated;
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
 * 好友私聊接口
 */
@RestController
@RequestMapping("/api/friends")
@RequireRole("STUDENT")
public class ChatController {

    private final ChatService chatService;

    public ChatController(ChatService chatService) {
        this.chatService = chatService;
    }

    @GetMapping("/{friendId}/messages")
    public Result<List<ChatMessageVO>> history(@PathVariable Long friendId,
                                               @RequestParam(required = false) Long afterId,
                                               @RequestParam(required = false) Long beforeId,
                                               @RequestParam(required = false) Integer size,
                                               HttpSession session) {
        return Result.success(chatService.history(
                LoginUserContext.userId(session), friendId, afterId, beforeId, size));
    }

    @PostMapping("/{friendId}/messages")
    public Result<ChatMessageVO> send(@PathVariable Long friendId,
                                      @Validated @RequestBody ChatSendRequest request,
                                      HttpSession session) {
        return Result.success(chatService.send(
                LoginUserContext.userId(session), friendId, request));
    }

    @PutMapping("/{friendId}/messages/read")
    public Result<Integer> markRead(@PathVariable Long friendId, HttpSession session) {
        return Result.success(chatService.markRead(
                LoginUserContext.userId(session), friendId));
    }
}
