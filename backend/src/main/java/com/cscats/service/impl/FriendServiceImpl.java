package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.cscats.common.BusinessException;
import com.cscats.common.ResultCode;
import com.cscats.dto.FriendRequestCreateRequest;
import com.cscats.dto.FriendRequestHandleRequest;
import com.cscats.entity.ChatMessage;
import com.cscats.entity.FriendRequest;
import com.cscats.entity.Friendship;
import com.cscats.entity.User;
import com.cscats.mapper.ChatMessageMapper;
import com.cscats.mapper.FriendRequestMapper;
import com.cscats.mapper.FriendshipMapper;
import com.cscats.mapper.UserMapper;
import com.cscats.service.FriendService;
import com.cscats.service.NotificationService;
import com.cscats.vo.FriendRelationVO;
import com.cscats.vo.FriendRequestVO;
import com.cscats.vo.FriendUnreadCountVO;
import com.cscats.vo.FriendUnreadVO;
import com.cscats.vo.FriendVO;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 好友申请与好友关系实现
 */
@Service
public class FriendServiceImpl implements FriendService {

    private static final int STATUS_PENDING = 0;
    private static final int STATUS_ACCEPTED = 1;
    private static final int STATUS_REJECTED = 2;
    private static final int STATUS_WITHDRAWN = 3;

    private final FriendRequestMapper friendRequestMapper;
    private final FriendshipMapper friendshipMapper;
    private final ChatMessageMapper chatMessageMapper;
    private final UserMapper userMapper;
    private final NotificationService notificationService;

    public FriendServiceImpl(FriendRequestMapper friendRequestMapper,
                             FriendshipMapper friendshipMapper,
                             ChatMessageMapper chatMessageMapper,
                             UserMapper userMapper,
                             NotificationService notificationService) {
        this.friendRequestMapper = friendRequestMapper;
        this.friendshipMapper = friendshipMapper;
        this.chatMessageMapper = chatMessageMapper;
        this.userMapper = userMapper;
        this.notificationService = notificationService;
    }

    @Override
    public Long sendRequest(Long userId, FriendRequestCreateRequest request) {
        Long toUserId = request.getToUserId();
        if (toUserId == null || toUserId.equals(userId)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "不能添加自己为好友");
        }
        User target = userMapper.selectById(toUserId);
        if (target == null || target.getStatus() == null || target.getStatus() != 1) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "用户不存在或不可用");
        }
        if (!"STUDENT".equals(target.getRole())) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "只能添加学生用户为好友");
        }
        if (isFriend(userId, toUserId)) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "你们已经是好友了");
        }
        Long pendingOut = friendRequestMapper.selectCount(new LambdaQueryWrapper<FriendRequest>()
                .eq(FriendRequest::getFromUserId, userId)
                .eq(FriendRequest::getToUserId, toUserId)
                .eq(FriendRequest::getStatus, STATUS_PENDING));
        if (pendingOut != null && pendingOut > 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "你已提交过好友申请，请等待对方处理");
        }
        Long pendingIn = friendRequestMapper.selectCount(new LambdaQueryWrapper<FriendRequest>()
                .eq(FriendRequest::getFromUserId, toUserId)
                .eq(FriendRequest::getToUserId, userId)
                .eq(FriendRequest::getStatus, STATUS_PENDING));
        if (pendingIn != null && pendingIn > 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "对方已向你发送好友申请，请先处理");
        }

        FriendRequest entity = new FriendRequest();
        entity.setFromUserId(userId);
        entity.setToUserId(toUserId);
        entity.setMessage(trimToNull(request.getMessage()));
        entity.setStatus(STATUS_PENDING);
        try {
            friendRequestMapper.insert(entity);
        } catch (DuplicateKeyException e) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "你已提交过好友申请，请等待对方处理");
        }

        User applicant = userMapper.selectById(userId);
        String fromName = displayName(applicant);
        String content = fromName + " 想加你为好友"
                + (entity.getMessage() == null ? "" : "：" + entity.getMessage()) + "。";
        notificationService.push(toUserId, "FRIEND", "收到好友申请", content,
                "/friends?tab=requests", entity.getId());
        return entity.getId();
    }

    @Override
    public List<FriendRequestVO> inbox(Long userId) {
        List<FriendRequest> requests = friendRequestMapper.selectList(new LambdaQueryWrapper<FriendRequest>()
                .eq(FriendRequest::getToUserId, userId)
                .orderByAsc(FriendRequest::getStatus)
                .orderByDesc(FriendRequest::getId)
                .last("LIMIT 100"));
        return toVOs(requests);
    }

    @Override
    public List<FriendRequestVO> outbox(Long userId) {
        List<FriendRequest> requests = friendRequestMapper.selectList(new LambdaQueryWrapper<FriendRequest>()
                .eq(FriendRequest::getFromUserId, userId)
                .orderByAsc(FriendRequest::getStatus)
                .orderByDesc(FriendRequest::getId)
                .last("LIMIT 100"));
        return toVOs(requests);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void handle(Long userId, Long requestId, FriendRequestHandleRequest request) {
        FriendRequest entity = requestId == null ? null : friendRequestMapper.selectById(requestId);
        if (entity == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "好友申请不存在");
        }
        if (!userId.equals(entity.getToUserId())) {
            throw new BusinessException(ResultCode.FORBIDDEN.getCode(), "只能处理发给自己的好友申请");
        }
        if (entity.getStatus() == null || entity.getStatus() != STATUS_PENDING) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该申请已处理");
        }

        LocalDateTime now = LocalDateTime.now();
        boolean approve = Boolean.TRUE.equals(request.getApprove());
        UpdateWrapper<FriendRequest> update = new UpdateWrapper<>();
        update.eq("id", requestId)
                .eq("to_user_id", userId)
                .eq("status", STATUS_PENDING)
                .set("status", approve ? STATUS_ACCEPTED : STATUS_REJECTED)
                .set("handled_at", now)
                .set("updated_at", now);
        int rows = friendRequestMapper.update(null, update);
        if (rows == 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该申请已处理");
        }

        User handler = userMapper.selectById(userId);
        String handlerName = displayName(handler);
        if (approve) {
            createFriendship(entity.getFromUserId(), entity.getToUserId(), entity.getId());
            notificationService.push(entity.getFromUserId(), "FRIEND", "好友申请已通过",
                    handlerName + " 已通过你的好友申请，现在可以开始聊天了。",
                    "/friends?chat=" + userId, entity.getId());
        } else {
            notificationService.push(entity.getFromUserId(), "FRIEND", "好友申请未通过",
                    handlerName + " 暂时没有通过你的好友申请。",
                    "/friends?tab=requests", entity.getId());
        }
    }

    @Override
    public void withdraw(Long userId, Long requestId) {
        FriendRequest entity = requestId == null ? null : friendRequestMapper.selectById(requestId);
        if (entity == null || !userId.equals(entity.getFromUserId())) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "好友申请不存在");
        }
        if (entity.getStatus() == null || entity.getStatus() != STATUS_PENDING) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该申请已处理，无法撤回");
        }
        LocalDateTime now = LocalDateTime.now();
        UpdateWrapper<FriendRequest> update = new UpdateWrapper<>();
        update.eq("id", requestId)
                .eq("from_user_id", userId)
                .eq("status", STATUS_PENDING)
                .set("status", STATUS_WITHDRAWN)
                .set("handled_at", now)
                .set("updated_at", now);
        int rows = friendRequestMapper.update(null, update);
        if (rows == 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该申请已处理，无法撤回");
        }
    }

    @Override
    public List<FriendVO> listFriends(Long userId) {
        List<Friendship> relations = friendshipMapper.selectList(new LambdaQueryWrapper<Friendship>()
                .eq(Friendship::getUserId, userId));
        List<FriendVO> result = new ArrayList<>();
        if (relations.isEmpty()) {
            return result;
        }
        Set<Long> friendIds = new LinkedHashSet<>();
        for (Friendship relation : relations) {
            friendIds.add(relation.getFriendId());
        }
        Map<Long, User> users = new HashMap<>();
        for (User user : userMapper.selectBatchIds(friendIds)) {
            users.put(user.getId(), user);
        }
        Map<Long, Long> unread = new HashMap<>();
        for (FriendUnreadCountVO row : chatMessageMapper.selectUnreadByFriend(userId)) {
            unread.put(row.getFriendId(), row.getUnreadCount());
        }
        Map<Long, ChatMessage> latest = new HashMap<>();
        for (ChatMessage message : chatMessageMapper.selectLatestPerFriend(userId)) {
            Long otherId = userId.equals(message.getFromUserId())
                    ? message.getToUserId() : message.getFromUserId();
            latest.put(otherId, message);
        }

        for (Friendship relation : relations) {
            User friend = users.get(relation.getFriendId());
            if (friend == null) {
                continue;
            }
            FriendVO vo = new FriendVO();
            vo.setUserId(friend.getId());
            vo.setUsername(friend.getUsername());
            vo.setRealName(friend.getRealName());
            vo.setMajor(friend.getMajor());
            vo.setGrade(friend.getGrade());
            vo.setBio(friend.getBio());
            vo.setUnreadCount(unread.getOrDefault(friend.getId(), 0L).intValue());
            ChatMessage last = latest.get(friend.getId());
            if (last != null) {
                vo.setLastMessage(last.getContent());
                vo.setLastMessageAt(last.getCreatedAt());
            }
            result.add(vo);
        }
        result.sort((a, b) -> {
            if (a.getLastMessageAt() == null && b.getLastMessageAt() == null) {
                return displayName(a).compareTo(displayName(b));
            }
            if (a.getLastMessageAt() == null) {
                return 1;
            }
            if (b.getLastMessageAt() == null) {
                return -1;
            }
            return b.getLastMessageAt().compareTo(a.getLastMessageAt());
        });
        return result;
    }

    @Override
    public List<FriendRelationVO> relations(Long userId, List<Long> userIds) {
        List<FriendRelationVO> result = new ArrayList<>();
        if (userIds == null || userIds.isEmpty()) {
            return result;
        }
        Set<Long> targets = new LinkedHashSet<>();
        for (Long id : userIds) {
            if (id != null && !id.equals(userId)) {
                targets.add(id);
            }
        }
        Set<Long> friends = new HashSet<>();
        Set<Long> pendingOut = new HashSet<>();
        Set<Long> pendingIn = new HashSet<>();
        if (!targets.isEmpty()) {
            for (Friendship friendship : friendshipMapper.selectList(new LambdaQueryWrapper<Friendship>()
                    .eq(Friendship::getUserId, userId)
                    .in(Friendship::getFriendId, targets))) {
                friends.add(friendship.getFriendId());
            }
            for (FriendRequest request : friendRequestMapper.selectList(new LambdaQueryWrapper<FriendRequest>()
                    .eq(FriendRequest::getFromUserId, userId)
                    .eq(FriendRequest::getStatus, STATUS_PENDING)
                    .in(FriendRequest::getToUserId, targets))) {
                pendingOut.add(request.getToUserId());
            }
            for (FriendRequest request : friendRequestMapper.selectList(new LambdaQueryWrapper<FriendRequest>()
                    .eq(FriendRequest::getToUserId, userId)
                    .eq(FriendRequest::getStatus, STATUS_PENDING)
                    .in(FriendRequest::getFromUserId, targets))) {
                pendingIn.add(request.getFromUserId());
            }
        }

        Set<Long> ordered = new LinkedHashSet<>();
        for (Long id : userIds) {
            if (id != null) {
                ordered.add(id);
            }
        }
        for (Long id : ordered) {
            FriendRelationVO vo = new FriendRelationVO();
            vo.setUserId(id);
            if (id.equals(userId)) {
                vo.setRelation("SELF");
            } else if (friends.contains(id)) {
                vo.setRelation("FRIEND");
            } else if (pendingOut.contains(id)) {
                vo.setRelation("PENDING_OUT");
            } else if (pendingIn.contains(id)) {
                vo.setRelation("PENDING_IN");
            } else {
                vo.setRelation("NONE");
            }
            result.add(vo);
        }
        return result;
    }

    @Override
    public FriendUnreadVO unreadSummary(Long userId) {
        Long requestCount = friendRequestMapper.selectCount(new LambdaQueryWrapper<FriendRequest>()
                .eq(FriendRequest::getToUserId, userId)
                .eq(FriendRequest::getStatus, STATUS_PENDING));
        Long chatCount = chatMessageMapper.selectCount(new LambdaQueryWrapper<ChatMessage>()
                .eq(ChatMessage::getToUserId, userId)
                .eq(ChatMessage::getIsRead, 0));
        long requests = requestCount == null ? 0 : requestCount;
        long chats = chatCount == null ? 0 : chatCount;
        FriendUnreadVO vo = new FriendUnreadVO();
        vo.setRequestCount(requests);
        vo.setChatCount(chats);
        vo.setTotal(requests + chats);
        return vo;
    }

    @Override
    public void removeFriend(Long userId, Long friendId) {
        if (friendId == null || friendId.equals(userId)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "好友参数不正确");
        }
        friendshipMapper.delete(new LambdaQueryWrapper<Friendship>()
                .eq(Friendship::getUserId, userId)
                .eq(Friendship::getFriendId, friendId));
        friendshipMapper.delete(new LambdaQueryWrapper<Friendship>()
                .eq(Friendship::getUserId, friendId)
                .eq(Friendship::getFriendId, userId));
    }

    private boolean isFriend(Long userId, Long friendId) {
        Long count = friendshipMapper.selectCount(new LambdaQueryWrapper<Friendship>()
                .eq(Friendship::getUserId, userId)
                .eq(Friendship::getFriendId, friendId));
        return count != null && count > 0;
    }

    private void createFriendship(Long userId, Long friendId, Long requestId) {
        insertFriendship(userId, friendId, requestId);
        insertFriendship(friendId, userId, requestId);
    }

    private void insertFriendship(Long userId, Long friendId, Long requestId) {
        if (isFriend(userId, friendId)) {
            return;
        }
        Friendship friendship = new Friendship();
        friendship.setUserId(userId);
        friendship.setFriendId(friendId);
        friendship.setSourceRequestId(requestId);
        try {
            friendshipMapper.insert(friendship);
        } catch (DuplicateKeyException ignored) {
            // 并发或重复接受时视为已存在
        }
    }

    private List<FriendRequestVO> toVOs(List<FriendRequest> requests) {
        List<FriendRequestVO> result = new ArrayList<>();
        if (requests.isEmpty()) {
            return result;
        }
        Set<Long> userIds = new LinkedHashSet<>();
        for (FriendRequest request : requests) {
            userIds.add(request.getFromUserId());
            userIds.add(request.getToUserId());
        }
        Map<Long, User> users = new HashMap<>();
        for (User user : userMapper.selectBatchIds(userIds)) {
            users.put(user.getId(), user);
        }
        for (FriendRequest request : requests) {
            FriendRequestVO vo = new FriendRequestVO();
            vo.setId(request.getId());
            vo.setFromUserId(request.getFromUserId());
            User from = users.get(request.getFromUserId());
            if (from != null) {
                vo.setFromName(displayName(from));
                vo.setFromMajor(from.getMajor());
                vo.setFromGrade(from.getGrade());
            }
            vo.setToUserId(request.getToUserId());
            User to = users.get(request.getToUserId());
            if (to != null) {
                vo.setToName(displayName(to));
            }
            vo.setMessage(request.getMessage());
            vo.setStatus(request.getStatus());
            vo.setStatusLabel(statusLabel(request.getStatus()));
            vo.setCreatedAt(request.getCreatedAt());
            vo.setHandledAt(request.getHandledAt());
            result.add(vo);
        }
        return result;
    }

    private String displayName(User user) {
        if (user == null) {
            return "一位同学";
        }
        return StringUtils.hasText(user.getRealName()) ? user.getRealName() : user.getUsername();
    }

    private String displayName(FriendVO friend) {
        return StringUtils.hasText(friend.getRealName()) ? friend.getRealName() : friend.getUsername();
    }

    private String statusLabel(Integer status) {
        if (status == null) {
            return null;
        }
        switch (status) {
            case STATUS_PENDING:
                return "待处理";
            case STATUS_ACCEPTED:
                return "已通过";
            case STATUS_REJECTED:
                return "已拒绝";
            case STATUS_WITHDRAWN:
                return "已撤回";
            default:
                return null;
        }
    }

    private String trimToNull(String value) {
        return StringUtils.hasText(value) ? value.trim() : null;
    }
}
