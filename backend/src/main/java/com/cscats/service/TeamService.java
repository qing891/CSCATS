package com.cscats.service;

import com.cscats.common.PageResult;
import com.cscats.dto.TeamCreateRequest;
import com.cscats.dto.TeamQuery;
import com.cscats.vo.TeamDetailVO;
import com.cscats.vo.TeamListItemVO;

import java.util.List;

/**
 * 队伍（招募）服务
 */
public interface TeamService {

    Long create(Long userId, TeamCreateRequest request);

    PageResult<TeamListItemVO> page(TeamQuery query);

    List<TeamListItemVO> my(Long userId);

    TeamDetailVO detail(Long id);
}
