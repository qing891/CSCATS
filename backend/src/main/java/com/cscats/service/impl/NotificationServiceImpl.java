package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.cscats.common.BusinessException;
import com.cscats.common.ResultCode;
import com.cscats.entity.Notification;
import com.cscats.mapper.NotificationMapper;
import com.cscats.service.NotificationService;
import com.cscats.vo.NotificationVO;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.List;

/**
 * 站内通知实现
 */
@Service
public class NotificationServiceImpl implements NotificationService {

    private static final int LIST_LIMIT = 100;

    private final NotificationMapper notificationMapper;

    public NotificationServiceImpl(NotificationMapper notificationMapper) {
        this.notificationMapper = notificationMapper;
    }

    @Override
    public void push(Long userId, String type, String title, String content, String link, Long bizId) {
        if (userId == null) {
            return;
        }
        Notification entity = new Notification();
        entity.setUserId(userId);
        entity.setType(type);
        entity.setTitle(title);
        entity.setContent(content);
        entity.setLink(link);
        entity.setBizId(bizId);
        entity.setIsRead(0);
        notificationMapper.insert(entity);
    }

    @Override
    public List<NotificationVO> list(Long userId, Boolean onlyUnread) {
        LambdaQueryWrapper<Notification> wrapper = new LambdaQueryWrapper<Notification>()
                .eq(Notification::getUserId, userId)
                .orderByDesc(Notification::getId);
        if (Boolean.TRUE.equals(onlyUnread)) {
            wrapper.eq(Notification::getIsRead, 0);
        }
        wrapper.last("LIMIT " + LIST_LIMIT);

        List<Notification> rows = notificationMapper.selectList(wrapper);
        List<NotificationVO> result = new ArrayList<>(rows.size());
        for (Notification row : rows) {
            NotificationVO vo = new NotificationVO();
            vo.setId(row.getId());
            vo.setType(row.getType());
            vo.setTypeLabel(typeLabel(row.getType()));
            vo.setTitle(row.getTitle());
            vo.setContent(row.getContent());
            vo.setLink(row.getLink());
            vo.setBizId(row.getBizId());
            vo.setIsRead(row.getIsRead());
            vo.setCreatedAt(row.getCreatedAt());
            result.add(vo);
        }
        return result;
    }

    @Override
    public long unreadCount(Long userId) {
        Long count = notificationMapper.selectCount(new LambdaQueryWrapper<Notification>()
                .eq(Notification::getUserId, userId)
                .eq(Notification::getIsRead, 0));
        return count == null ? 0 : count;
    }

    @Override
    public void markRead(Long userId, Long id) {
        Notification entity = id == null ? null : notificationMapper.selectById(id);
        if (entity == null || !userId.equals(entity.getUserId())) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "通知不存在");
        }
        if (entity.getIsRead() != null && entity.getIsRead() == 1) {
            return;
        }
        UpdateWrapper<Notification> update = new UpdateWrapper<>();
        update.eq("id", id).eq("user_id", userId).set("is_read", 1);
        notificationMapper.update(null, update);
    }

    @Override
    public void markAllRead(Long userId) {
        UpdateWrapper<Notification> update = new UpdateWrapper<>();
        update.eq("user_id", userId).eq("is_read", 0).set("is_read", 1);
        notificationMapper.update(null, update);
    }

    private String typeLabel(String type) {
        if (!StringUtils.hasText(type)) {
            return "系统";
        }
        switch (type) {
            case "APPLY":
                return "入队申请";
            case "AUDIT":
                return "审批结果";
            case "INVITE":
                return "队伍邀请";
            case "REMINDER":
                return "赛事提醒";
            case "ANNOUNCEMENT":
                return "公告";
            case "FRIEND":
                return "好友申请";
            default:
                return "系统";
        }
    }
}
