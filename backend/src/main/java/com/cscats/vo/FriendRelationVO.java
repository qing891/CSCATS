package com.cscats.vo;

import lombok.Data;

/**
 * 当前用户与目标用户的关系
 */
@Data
public class FriendRelationVO {

    private Long userId;

    /** SELF/FRIEND/PENDING_OUT/PENDING_IN/NONE */
    private String relation;
}
