package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.cscats.common.BusinessException;
import com.cscats.common.ResultCode;
import com.cscats.dto.ChatSendRequest;
import com.cscats.entity.ChatMessage;
import com.cscats.entity.Friendship;
import com.cscats.mapper.ChatMessageMapper;
import com.cscats.mapper.FriendshipMapper;
import com.cscats.service.ChatService;
import com.cscats.vo.ChatMessageVO;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * 好友私聊实现
 */
@Service
public class ChatServiceImpl implements ChatService {

    private final ChatMessageMapper chatMessageMapper;
    private final FriendshipMapper friendshipMapper;

    public ChatServiceImpl(ChatMessageMapper chatMessageMapper, FriendshipMapper friendshipMapper) {
        this.chatMessageMapper = chatMessageMapper;
        this.friendshipMapper = friendshipMapper;
    }

    @Override
    public List<ChatMessageVO> history(Long userId, Long friendId, Long afterId, Long beforeId, Integer size) {
        requireFriend(userId, friendId);
        if (afterId != null && afterId > 0 && beforeId != null && beforeId > 0) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "afterId 与 beforeId 不能同时使用");
        }
        int limit = size == null || size < 1 ? 30 : Math.min(size, 50);
        LambdaQueryWrapper<ChatMessage> wrapper = pairWrapper(userId, friendId);
        boolean ascending = false;
        if (afterId != null && afterId > 0) {
            wrapper.gt(ChatMessage::getId, afterId).orderByAsc(ChatMessage::getId).last("LIMIT " + limit);
            ascending = true;
        } else if (beforeId != null && beforeId > 0) {
            wrapper.lt(ChatMessage::getId, beforeId).orderByDesc(ChatMessage::getId).last("LIMIT " + limit);
        } else {
            wrapper.orderByDesc(ChatMessage::getId).last("LIMIT " + limit);
        }
        List<ChatMessage> messages = chatMessageMapper.selectList(wrapper);
        if (!ascending) {
            Collections.reverse(messages);
        }
        List<ChatMessageVO> result = new ArrayList<>(messages.size());
        for (ChatMessage message : messages) {
            result.add(toVO(message, userId));
        }
        return result;
    }

    @Override
    public ChatMessageVO send(Long userId, Long friendId, ChatSendRequest request) {
        requireFriend(userId, friendId);
        String content = StringUtils.hasText(request.getContent()) ? request.getContent().trim() : null;
        if (content == null) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "消息内容不能为空");
        }
        if (content.length() > 1000) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "消息不能超过 1000 个字符");
        }
        ChatMessage message = new ChatMessage();
        message.setFromUserId(userId);
        message.setToUserId(friendId);
        message.setContent(content);
        message.setIsRead(0);
        chatMessageMapper.insert(message);
        return toVO(message, userId);
    }

    @Override
    public int markRead(Long userId, Long friendId) {
        requireFriend(userId, friendId);
        LocalDateTime now = LocalDateTime.now();
        UpdateWrapper<ChatMessage> update = new UpdateWrapper<>();
        update.eq("from_user_id", friendId)
                .eq("to_user_id", userId)
                .eq("is_read", 0)
                .set("is_read", 1)
                .set("read_at", now);
        return chatMessageMapper.update(null, update);
    }

    private void requireFriend(Long userId, Long friendId) {
        if (friendId == null || friendId.equals(userId)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "好友参数不正确");
        }
        Long count = friendshipMapper.selectCount(new LambdaQueryWrapper<Friendship>()
                .eq(Friendship::getUserId, userId)
                .eq(Friendship::getFriendId, friendId));
        if (count == null || count == 0) {
            throw new BusinessException(ResultCode.FORBIDDEN.getCode(), "仅好友之间可以私聊");
        }
    }

    private LambdaQueryWrapper<ChatMessage> pairWrapper(Long userId, Long friendId) {
        LambdaQueryWrapper<ChatMessage> wrapper = new LambdaQueryWrapper<>();
        wrapper.and(w -> w.eq(ChatMessage::getFromUserId, userId)
                        .eq(ChatMessage::getToUserId, friendId))
                .or(w -> w.eq(ChatMessage::getFromUserId, friendId)
                        .eq(ChatMessage::getToUserId, userId));
        return wrapper;
    }

    private ChatMessageVO toVO(ChatMessage message, Long userId) {
        ChatMessageVO vo = new ChatMessageVO();
        vo.setId(message.getId());
        vo.setFromUserId(message.getFromUserId());
        vo.setToUserId(message.getToUserId());
        vo.setContent(message.getContent());
        vo.setIsRead(message.getIsRead());
        vo.setFromMe(userId.equals(message.getFromUserId()));
        vo.setCreatedAt(message.getCreatedAt());
        return vo;
    }
}
