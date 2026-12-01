package com.cscats.service;

import com.cscats.dto.TeamApplyRequest;
import com.cscats.dto.TeamRequestHandleRequest;
import com.cscats.vo.TeamRequestVO;

import java.util.List;

/**
 * 组队申请与审批
 */
public interface TeamRequestService {

    Long apply(Long userId, TeamApplyRequest request);

    List<TeamRequestVO> mine(Long userId);

    List<TeamRequestVO> inbox(Long userId);

    void handle(Long userId, Long requestId, TeamRequestHandleRequest request);

    void withdraw(Long userId, Long requestId);
}
