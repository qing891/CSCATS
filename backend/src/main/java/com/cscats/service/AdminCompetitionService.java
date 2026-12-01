package com.cscats.service;

import com.cscats.common.PageResult;
import com.cscats.dto.AdminCompetitionQuery;
import com.cscats.dto.CompetitionSaveRequest;
import com.cscats.vo.AdminCompetitionVO;

/**
 * 管理端竞赛维护
 */
public interface AdminCompetitionService {

    PageResult<AdminCompetitionVO> page(AdminCompetitionQuery query);

    AdminCompetitionVO detail(Long id);

    Long create(CompetitionSaveRequest request, Long operatorId);

    void update(Long id, CompetitionSaveRequest request);

    void updateStatus(Long id, Integer status);
}
