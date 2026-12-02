package com.cscats.service;

import com.cscats.common.PageResult;
import com.cscats.vo.AnnouncementDetailVO;
import com.cscats.vo.AnnouncementVO;

/**
 * 学生端公告服务
 */
public interface AnnouncementService {

    PageResult<AnnouncementVO> page(long page, long size, Long userId);

    /** 查看详情并标记已读 */
    AnnouncementDetailVO detail(Long id, Long userId);
}
