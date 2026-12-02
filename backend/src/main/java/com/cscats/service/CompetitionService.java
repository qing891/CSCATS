package com.cscats.service;

import com.cscats.dto.CompetitionQuery;
import com.cscats.common.PageResult;
import com.cscats.vo.CompetitionDetailVO;
import com.cscats.vo.CompetitionListItemVO;

/**
 * 竞赛服务
 */
public interface CompetitionService {

    /**
     * 学生端竞赛列表：筛选、排序、分页
     */
    PageResult<CompetitionListItemVO> page(CompetitionQuery query);

    /**
     * 竞赛详情，已下架或不存在时返回 404；userId 用于标记是否已收藏
     */
    CompetitionDetailVO detail(Long id, Long userId);
}
