package com.cscats.service;

import com.cscats.common.PageResult;
import com.cscats.dto.AdminAnnouncementQuery;
import com.cscats.dto.AnnouncementSaveRequest;
import com.cscats.vo.AdminAnnouncementVO;

/**
 * 管理端公告服务
 */
public interface AdminAnnouncementService {

    PageResult<AdminAnnouncementVO> page(AdminAnnouncementQuery query);

    Long create(AnnouncementSaveRequest request, Long operatorId);

    void update(Long id, AnnouncementSaveRequest request);

    /** 发布 / 撤回 */
    void updateStatus(Long id, Integer status);

    /** 置顶 / 取消置顶 */
    void updateTop(Long id, Integer isTop);

    void delete(Long id);
}
