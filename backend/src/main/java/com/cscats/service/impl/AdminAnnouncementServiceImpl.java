package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cscats.common.BusinessException;
import com.cscats.common.PageResult;
import com.cscats.common.ResultCode;
import com.cscats.dto.AdminAnnouncementQuery;
import com.cscats.dto.AnnouncementSaveRequest;
import com.cscats.entity.Announcement;
import com.cscats.entity.AnnouncementRead;
import com.cscats.entity.User;
import com.cscats.mapper.AnnouncementMapper;
import com.cscats.mapper.AnnouncementReadMapper;
import com.cscats.mapper.UserMapper;
import com.cscats.service.AdminAnnouncementService;
import com.cscats.vo.AdminAnnouncementVO;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.List;

/**
 * 管理端公告实现
 */
@Service
public class AdminAnnouncementServiceImpl implements AdminAnnouncementService {

    private final AnnouncementMapper announcementMapper;
    private final AnnouncementReadMapper announcementReadMapper;
    private final UserMapper userMapper;

    public AdminAnnouncementServiceImpl(AnnouncementMapper announcementMapper,
                                        AnnouncementReadMapper announcementReadMapper,
                                        UserMapper userMapper) {
        this.announcementMapper = announcementMapper;
        this.announcementReadMapper = announcementReadMapper;
        this.userMapper = userMapper;
    }

    @Override
    public PageResult<AdminAnnouncementVO> page(AdminAnnouncementQuery query) {
        long pageNo = query.getPage() < 1 ? 1 : query.getPage();
        long pageSize = query.getSize() < 1 ? 10 : Math.min(query.getSize(), 100);

        LambdaQueryWrapper<Announcement> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(query.getKeyword())) {
            String keyword = query.getKeyword().trim();
            wrapper.and(w -> w.like(Announcement::getTitle, keyword)
                    .or().like(Announcement::getCategory, keyword));
        }
        if (query.getStatus() != null) {
            wrapper.eq(Announcement::getStatus, query.getStatus());
        }
        wrapper.orderByDesc(Announcement::getIsTop).orderByDesc(Announcement::getId);

        Page<Announcement> page = announcementMapper.selectPage(new Page<>(pageNo, pageSize), wrapper);

        PageResult<AdminAnnouncementVO> result = new PageResult<>();
        result.setTotal(page.getTotal());
        result.setPage(page.getCurrent());
        result.setSize(page.getSize());

        List<AdminAnnouncementVO> items = new ArrayList<>(page.getRecords().size());
        for (Announcement item : page.getRecords()) {
            AdminAnnouncementVO vo = new AdminAnnouncementVO();
            vo.setId(item.getId());
            vo.setTitle(item.getTitle());
            vo.setContent(item.getContent());
            vo.setCategory(item.getCategory());
            vo.setIsTop(item.getIsTop() == null ? 0 : item.getIsTop());
            vo.setStatus(item.getStatus() == null ? 1 : item.getStatus());
            vo.setStatusLabel(vo.getStatus() == 1 ? "已发布" : "已撤回");
            vo.setCreatedByName(resolveUsername(item.getCreatedBy()));
            vo.setReadCount(countRead(item.getId()));
            vo.setCreatedAt(item.getCreatedAt());
            vo.setUpdatedAt(item.getUpdatedAt());
            items.add(vo);
        }
        result.setRecords(items);
        return result;
    }

    @Override
    public Long create(AnnouncementSaveRequest request, Long operatorId) {
        Announcement announcement = new Announcement();
        announcement.setTitle(request.getTitle().trim());
        announcement.setContent(request.getContent());
        announcement.setCategory(normalizeCategory(request.getCategory()));
        announcement.setIsTop(request.getIsTop() == null ? 0 : request.getIsTop());
        announcement.setStatus(request.getStatus() == null ? 1 : request.getStatus());
        announcement.setCreatedBy(operatorId);
        announcementMapper.insert(announcement);
        return announcement.getId();
    }

    @Override
    public void update(Long id, AnnouncementSaveRequest request) {
        requireAnnouncement(id);
        UpdateWrapper<Announcement> update = new UpdateWrapper<>();
        update.eq("id", id)
                .set("title", request.getTitle().trim())
                .set("content", request.getContent())
                .set("category", normalizeCategory(request.getCategory()))
                .set("is_top", request.getIsTop() == null ? 0 : request.getIsTop());
        if (request.getStatus() != null) {
            update.set("status", request.getStatus());
        }
        announcementMapper.update(null, update);
    }

    @Override
    public void updateStatus(Long id, Integer status) {
        requireAnnouncement(id);
        if (status == null || (status != 0 && status != 1)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "状态取值不正确");
        }
        UpdateWrapper<Announcement> update = new UpdateWrapper<>();
        update.eq("id", id).set("status", status);
        announcementMapper.update(null, update);
    }

    @Override
    public void updateTop(Long id, Integer isTop) {
        requireAnnouncement(id);
        if (isTop == null || (isTop != 0 && isTop != 1)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "置顶取值不正确");
        }
        UpdateWrapper<Announcement> update = new UpdateWrapper<>();
        update.eq("id", id).set("is_top", isTop);
        announcementMapper.update(null, update);
    }

    @Override
    public void delete(Long id) {
        requireAnnouncement(id);
        announcementMapper.deleteById(id);
    }

    private Announcement requireAnnouncement(Long id) {
        Announcement announcement = id == null ? null : announcementMapper.selectById(id);
        if (announcement == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "公告不存在");
        }
        return announcement;
    }

    private String normalizeCategory(String category) {
        return StringUtils.hasText(category) ? category.trim() : null;
    }

    private String resolveUsername(Long userId) {
        if (userId == null) {
            return null;
        }
        User user = userMapper.selectById(userId);
        if (user == null) {
            return null;
        }
        return StringUtils.hasText(user.getRealName()) ? user.getRealName() : user.getUsername();
    }

    private Long countRead(Long announcementId) {
        Long count = announcementReadMapper.selectCount(new LambdaQueryWrapper<AnnouncementRead>()
                .eq(AnnouncementRead::getAnnouncementId, announcementId));
        return count == null ? 0L : count;
    }
}
