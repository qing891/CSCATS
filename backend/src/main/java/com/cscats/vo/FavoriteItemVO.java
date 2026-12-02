package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 我的收藏 · 竞赛条目
 */
@Data
public class FavoriteItemVO {

    private Long competitionId;
    private String name;
    private String shortName;
    private String organizer;
    private String cover;
    private LocalDateTime signupStart;
    private LocalDateTime signupEnd;
    private String signupStatus;
    private String signupStatusLabel;
    private LocalDateTime favoritedAt;
}
