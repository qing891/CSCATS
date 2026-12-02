package com.cscats.service;

import com.cscats.common.PageResult;
import com.cscats.dto.AdminTeamQuery;
import com.cscats.vo.AdminTeamVO;

/**
 * 管理端队伍服务
 */
public interface AdminTeamService {

    PageResult<AdminTeamVO> page(AdminTeamQuery query);

    /** 强制解散队伍 */
    void dissolve(Long id);
}
