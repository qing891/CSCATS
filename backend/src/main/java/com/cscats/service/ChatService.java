package com.cscats.service;

import com.cscats.dto.ChatSendRequest;
import com.cscats.vo.ChatMessageVO;

import java.util.List;

/**
 * 好友私聊
 */
public interface ChatService {

    List<ChatMessageVO> history(Long userId, Long friendId, Long afterId, Long beforeId, Integer size);

    ChatMessageVO send(Long userId, Long friendId, ChatSendRequest request);

    int markRead(Long userId, Long friendId);
}
