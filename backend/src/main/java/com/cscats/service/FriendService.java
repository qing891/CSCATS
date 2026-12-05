package com.cscats.service;

import com.cscats.dto.FriendRequestCreateRequest;
import com.cscats.dto.FriendRequestHandleRequest;
import com.cscats.vo.FriendRelationVO;
import com.cscats.vo.FriendRequestVO;
import com.cscats.vo.FriendUnreadVO;
import com.cscats.vo.FriendVO;

import java.util.List;

/**
 * 好友申请与好友关系
 */
public interface FriendService {

    Long sendRequest(Long userId, FriendRequestCreateRequest request);

    List<FriendRequestVO> inbox(Long userId);

    List<FriendRequestVO> outbox(Long userId);

    void handle(Long userId, Long requestId, FriendRequestHandleRequest request);

    void withdraw(Long userId, Long requestId);

    List<FriendVO> listFriends(Long userId);

    List<FriendRelationVO> relations(Long userId, List<Long> userIds);

    FriendUnreadVO unreadSummary(Long userId);

    void removeFriend(Long userId, Long friendId);
}
