package com.cscats.vo;

import lombok.Data;

/**
 * 好友与私聊未读汇总
 */
@Data
public class FriendUnreadVO {

    private Long requestCount;

    private Long chatCount;

    private Long total;
}
