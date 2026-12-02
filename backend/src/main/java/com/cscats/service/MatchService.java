package com.cscats.service;

import com.cscats.vo.MatchCaptainTeamVO;
import com.cscats.vo.MatchCompetitionVO;
import com.cscats.vo.MatchTeamVO;

import java.util.List;

/**
 * 智能匹配服务
 */
public interface MatchService {

    /**
     * 根据我的技能画像与竞赛意向，推荐正在招募且适合我的队伍
     */
    List<MatchTeamVO> matchTeams(Long userId);

    /**
     * 队员视角：按我勾选的意向学科推荐竞赛，并在每个竞赛下列出推荐队伍
     */
    List<MatchCompetitionVO> matchCompetitions(Long userId);

    /**
     * 队长视角：根据我带队的队伍招新角色，推荐合适的队员
     */
    List<MatchCaptainTeamVO> matchMembers(Long userId);
}
