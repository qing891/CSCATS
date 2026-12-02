package com.cscats.vo;

import lombok.Data;

import java.util.List;

/**
 * 智能匹配 · 按意向学科推荐的竞赛（含推荐队伍）
 */
@Data
public class MatchCompetitionVO {

    private Long competitionId;
    private String competitionName;

    /** 与我意向学科匹配的竞赛分类 */
    private List<String> categoryNames;

    /** 该竞赛下推荐的队伍 */
    private List<MatchTeamVO> teams;
}
