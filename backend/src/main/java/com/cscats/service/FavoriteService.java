package com.cscats.service;

import com.cscats.vo.FavoriteItemVO;

import java.util.List;

/**
 * 竞赛收藏服务
 */
public interface FavoriteService {

    /** 我的收藏列表 */
    List<FavoriteItemVO> list(Long userId);

    /** 收藏，已收藏则忽略 */
    void add(Long userId, Long competitionId);

    /** 取消收藏 */
    void remove(Long userId, Long competitionId);
}
