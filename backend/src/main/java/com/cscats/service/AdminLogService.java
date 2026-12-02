package com.cscats.service;

import com.cscats.common.PageResult;
import com.cscats.dto.AdminLogQuery;
import com.cscats.vo.AdminLogVO;

/**
 * 管理端操作日志服务
 */
public interface AdminLogService {

    PageResult<AdminLogVO> page(AdminLogQuery query);
}
