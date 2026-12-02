package com.cscats.service;

import com.cscats.common.PageResult;
import com.cscats.dto.AdminUserQuery;
import com.cscats.vo.AdminUserVO;

/**
 * 管理端用户服务
 */
public interface AdminUserService {

    PageResult<AdminUserVO> page(AdminUserQuery query);

    /** 启用 / 禁用 */
    void updateStatus(Long operatorId, Long id, Integer status);

    /** 调整系统角色 */
    void updateRole(Long operatorId, Long id, String role);
}
