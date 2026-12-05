package com.cscats.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.cscats.entity.ChatMessage;
import com.cscats.vo.FriendUnreadCountVO;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface ChatMessageMapper extends BaseMapper<ChatMessage> {

    @Select("SELECT from_user_id AS friendId, COUNT(*) AS unreadCount " +
            "FROM chat_message WHERE to_user_id = #{userId} AND is_read = 0 " +
            "GROUP BY from_user_id")
    List<FriendUnreadCountVO> selectUnreadByFriend(@Param("userId") Long userId);

    @Select("SELECT m.* FROM chat_message m JOIN (" +
            "  SELECT MAX(id) AS id FROM chat_message " +
            "  WHERE from_user_id = #{userId} OR to_user_id = #{userId} " +
            "  GROUP BY pair_key" +
            ") latest ON latest.id = m.id")
    List<ChatMessage> selectLatestPerFriend(@Param("userId") Long userId);
}
