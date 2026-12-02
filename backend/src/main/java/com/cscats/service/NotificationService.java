package com.cscats.service;

import com.cscats.vo.NotificationVO;

import java.util.List;

/**
 * 站内通知服务
 */
public interface NotificationService {

    /** 写入一条通知 */
    void push(Long userId, String type, String title, String content, String link, Long bizId);

    /** 我的通知列表 */
    List<NotificationVO> list(Long userId, Boolean onlyUnread);

    /** 未读数量 */
    long unreadCount(Long userId);

    /** 标记单条已读 */
    void markRead(Long userId, Long id);

    /** 全部标记已读 */
    void markAllRead(Long userId);
}
