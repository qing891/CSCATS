package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cscats.common.BusinessException;
import com.cscats.common.PageResult;
import com.cscats.common.ResultCode;
import com.cscats.entity.Announcement;
import com.cscats.entity.AnnouncementRead;
import com.cscats.mapper.AnnouncementMapper;
import com.cscats.mapper.AnnouncementReadMapper;
import com.cscats.service.AnnouncementService;
import com.cscats.vo.AnnouncementDetailVO;
import com.cscats.vo.AnnouncementVO;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.List;

/**
 * 学生端公告实现
 */
@Service
public class AnnouncementServiceImpl implements AnnouncementService {

    private static final int SUMMARY_LENGTH = 100;

    private final AnnouncementMapper announcementMapper;
    private final AnnouncementReadMapper announcementReadMapper;

    public AnnouncementServiceImpl(AnnouncementMapper announcementMapper,
                                   AnnouncementReadMapper announcementReadMapper) {
        this.announcementMapper = announcementMapper;
        this.announcementReadMapper = announcementReadMapper;
    }

    @Override
    public PageResult<AnnouncementVO> page(long page, long size, Long userId) {
        long pageNo = page < 1 ? 1 : page;
        long pageSize = size < 1 ? 10 : Math.min(size, 100);

        LambdaQueryWrapper<Announcement> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Announcement::getStatus, 1)
                .orderByDesc(Announcement::getIsTop)
                .orderByDesc(Announcement::getId);

        Page<Announcement> result = announcementMapper.selectPage(new Page<>(pageNo, pageSize), wrapper);

        PageResult<AnnouncementVO> pageResult = new PageResult<>();
        pageResult.setTotal(result.getTotal());
        pageResult.setPage(result.getCurrent());
        pageResult.setSize(result.getSize());

        List<AnnouncementVO> items = new ArrayList<>(result.getRecords().size());
        for (Announcement item : result.getRecords()) {
            AnnouncementVO vo = new AnnouncementVO();
            vo.setId(item.getId());
            vo.setTitle(item.getTitle());
            vo.setSummary(buildSummary(item.getContent()));
            vo.setCategory(item.getCategory());
            vo.setIsTop(item.getIsTop() == null ? 0 : item.getIsTop());
            vo.setIsRead(hasRead(item.getId(), userId) ? 1 : 0);
            vo.setCreatedAt(item.getCreatedAt());
            items.add(vo);
        }
        pageResult.setRecords(items);
        return pageResult;
    }

    @Override
    public AnnouncementDetailVO detail(Long id, Long userId) {
        Announcement announcement = id == null ? null : announcementMapper.selectById(id);
        if (announcement == null || announcement.getStatus() == null || announcement.getStatus() != 1) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "公告不存在或已撤回");
        }
        markRead(id, userId);

        AnnouncementDetailVO vo = new AnnouncementDetailVO();
        vo.setId(announcement.getId());
        vo.setTitle(announcement.getTitle());
        vo.setContent(announcement.getContent());
        vo.setCategory(announcement.getCategory());
        vo.setIsTop(announcement.getIsTop() == null ? 0 : announcement.getIsTop());
        vo.setCreatedAt(announcement.getCreatedAt());
        vo.setUpdatedAt(announcement.getUpdatedAt());
        return vo;
    }

    private boolean hasRead(Long announcementId, Long userId) {
        if (userId == null) {
            return false;
        }
        Long count = announcementReadMapper.selectCount(new LambdaQueryWrapper<AnnouncementRead>()
                .eq(AnnouncementRead::getAnnouncementId, announcementId)
                .eq(AnnouncementRead::getUserId, userId));
        return count != null && count > 0;
    }

    private void markRead(Long announcementId, Long userId) {
        if (userId == null || hasRead(announcementId, userId)) {
            return;
        }
        AnnouncementRead record = new AnnouncementRead();
        record.setAnnouncementId(announcementId);
        record.setUserId(userId);
        announcementReadMapper.insert(record);
    }

    private String buildSummary(String content) {
        if (!StringUtils.hasText(content)) {
            return null;
        }
        String text = content.replaceAll("\\s+", " ").trim();
        return text.length() <= SUMMARY_LENGTH ? text : text.substring(0, SUMMARY_LENGTH) + "…";
    }
}
