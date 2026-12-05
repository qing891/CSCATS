package com.cscats.vo;

import lombok.Data;

/**
 * 按好友统计的未读消息数
 */
@Data
public class FriendUnreadCountVO {

    private Long friendId;

    private Long unreadCount;
}
