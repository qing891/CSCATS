package com.cscats.vo;

import lombok.Data;

import java.util.ArrayList;
import java.util.List;

/**
 * 智能匹配 · 队员视角总览
 */
@Data
public class MatchOverviewVO {

    /** 画像来源：AI / RULE */
    private String profileSource = "RULE";

    /** 画像概述（仅 AI 画像时有值） */
    private String profileSummary;

    /** 推荐的竞赛与队伍 */
    private List<MatchCompetitionVO> competitions = new ArrayList<>();
}
