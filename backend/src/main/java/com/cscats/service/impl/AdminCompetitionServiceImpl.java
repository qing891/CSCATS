package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cscats.common.BusinessException;
import com.cscats.common.PageResult;
import com.cscats.common.ResultCode;
import com.cscats.dto.AdminCompetitionQuery;
import com.cscats.dto.CompetitionSaveRequest;
import com.cscats.entity.Competition;
import com.cscats.entity.CompetitionTag;
import com.cscats.entity.Tag;
import com.cscats.enums.TagType;
import com.cscats.mapper.CompetitionMapper;
import com.cscats.mapper.CompetitionTagMapper;
import com.cscats.mapper.TagMapper;
import com.cscats.service.AdminCompetitionService;
import com.cscats.vo.AdminCompetitionVO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 管理端竞赛维护实现
 */
@Service
public class AdminCompetitionServiceImpl implements AdminCompetitionService {

    private final CompetitionMapper competitionMapper;
    private final CompetitionTagMapper competitionTagMapper;
    private final TagMapper tagMapper;

    public AdminCompetitionServiceImpl(CompetitionMapper competitionMapper,
                                       CompetitionTagMapper competitionTagMapper,
                                       TagMapper tagMapper) {
        this.competitionMapper = competitionMapper;
        this.competitionTagMapper = competitionTagMapper;
        this.tagMapper = tagMapper;
    }

    @Override
    public PageResult<AdminCompetitionVO> page(AdminCompetitionQuery query) {
        long pageNo = query.getPage() < 1 ? 1 : query.getPage();
        long pageSize = query.getSize() < 1 ? 10 : Math.min(query.getSize(), 100);

        QueryWrapper<Competition> wrapper = new QueryWrapper<>();
        if (StringUtils.hasText(query.getKeyword())) {
            String keyword = query.getKeyword().trim();
            wrapper.and(w -> w.like("name", keyword)
                    .or().like("short_name", keyword)
                    .or().like("organizer", keyword));
        }
        if (query.getStatus() != null) {
            wrapper.eq("status", query.getStatus());
        }
        if (Boolean.TRUE.equals(query.getMissingSignup())) {
            wrapper.isNull("signup_end");
        }
        wrapper.orderByDesc("id");

        Page<Competition> page = competitionMapper.selectPage(new Page<>(pageNo, pageSize), wrapper);
        Map<Long, List<Tag>> tagsByCompetition = loadTags(idsOf(page.getRecords()));

        List<AdminCompetitionVO> items = new ArrayList<>(page.getRecords().size());
        for (Competition competition : page.getRecords()) {
            items.add(toVO(competition, tagsByCompetition.getOrDefault(competition.getId(), new ArrayList<>())));
        }
        PageResult<AdminCompetitionVO> result = new PageResult<>();
        result.setRecords(items);
        result.setTotal(page.getTotal());
        result.setPage(page.getCurrent());
        result.setSize(page.getSize());
        return result;
    }

    @Override
    public AdminCompetitionVO detail(Long id) {
        Competition competition = requireCompetition(id);
        Map<Long, List<Tag>> tagsByCompetition = loadTags(java.util.Collections.singletonList(id));
        return toVO(competition, tagsByCompetition.getOrDefault(id, new ArrayList<>()));
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public Long create(CompetitionSaveRequest request, Long operatorId) {
        validateDates(request);
        Competition competition = new Competition();
        applyFields(competition, request);
        competition.setCreatedBy(operatorId);
        competitionMapper.insert(competition);
        replaceTags(competition.getId(), request.getCategoryIds(), request.getLevelId());
        return competition.getId();
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void update(Long id, CompetitionSaveRequest request) {
        requireCompetition(id);
        validateDates(request);

        UpdateWrapper<Competition> update = new UpdateWrapper<>();
        update.eq("id", id)
                .set("name", request.getName().trim())
                .set("short_name", trimToNull(request.getShortName()))
                .set("organizer", trimToNull(request.getOrganizer()))
                .set("official_url", trimToNull(request.getOfficialUrl()))
                .set("official_verified", toFlag(request.getOfficialVerified()))
                .set("signup_start", request.getSignupStart())
                .set("signup_end", request.getSignupEnd())
                .set("contest_start", request.getContestStart())
                .set("contest_end", request.getContestEnd())
                .set("description", trimToNull(request.getDescription()))
                .set("remark", trimToNull(request.getRemark()))
                .set("status", normalizeStatus(request.getStatus()));
        competitionMapper.update(null, update);

        replaceTags(id, request.getCategoryIds(), request.getLevelId());
    }

    @Override
    public void updateStatus(Long id, Integer status) {
        requireCompetition(id);
        if (status == null || (status != 0 && status != 1)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "状态参数不正确");
        }
        UpdateWrapper<Competition> update = new UpdateWrapper<>();
        update.eq("id", id).set("status", status);
        competitionMapper.update(null, update);
    }

    private void validateDates(CompetitionSaveRequest request) {
        if (request.getSignupStart() != null && request.getSignupEnd() != null
                && request.getSignupEnd().isBefore(request.getSignupStart())) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "报名截止时间不能早于开始时间");
        }
        if (request.getContestStart() != null && request.getContestEnd() != null
                && request.getContestEnd().isBefore(request.getContestStart())) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "比赛结束时间不能早于开始时间");
        }
    }

    private void applyFields(Competition competition, CompetitionSaveRequest request) {
        competition.setName(request.getName().trim());
        competition.setShortName(trimToNull(request.getShortName()));
        competition.setOrganizer(trimToNull(request.getOrganizer()));
        competition.setOfficialUrl(trimToNull(request.getOfficialUrl()));
        competition.setOfficialVerified(toFlag(request.getOfficialVerified()));
        competition.setSignupStart(request.getSignupStart());
        competition.setSignupEnd(request.getSignupEnd());
        competition.setContestStart(request.getContestStart());
        competition.setContestEnd(request.getContestEnd());
        competition.setDescription(trimToNull(request.getDescription()));
        competition.setRemark(trimToNull(request.getRemark()));
        competition.setStatus(normalizeStatus(request.getStatus()));
    }

    private void replaceTags(Long competitionId, List<Long> categoryIds, Long levelId) {
        Set<Long> targetIds = new LinkedHashSet<>();
        if (categoryIds != null) {
            targetIds.addAll(categoryIds);
        }
        if (levelId != null) {
            targetIds.add(levelId);
        }
        validateTags(targetIds, categoryIds == null ? null : new LinkedHashSet<>(categoryIds), levelId);

        competitionTagMapper.delete(new LambdaQueryWrapper<CompetitionTag>()
                .eq(CompetitionTag::getCompetitionId, competitionId));
        for (Long tagId : targetIds) {
            CompetitionTag relation = new CompetitionTag();
            relation.setCompetitionId(competitionId);
            relation.setTagId(tagId);
            competitionTagMapper.insert(relation);
        }
    }

    private void validateTags(Set<Long> targetIds, Set<Long> categoryIds, Long levelId) {
        if (targetIds.isEmpty()) {
            return;
        }
        List<Tag> tags = tagMapper.selectBatchIds(targetIds);
        if (tags.size() != targetIds.size()) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "标签不存在");
        }
        for (Tag tag : tags) {
            boolean enabled = tag.getStatus() != null && tag.getStatus() == 1;
            boolean categoryOk = TagType.CATEGORY.name().equals(tag.getType())
                    && categoryIds != null && categoryIds.contains(tag.getId());
            boolean levelOk = TagType.LEVEL.name().equals(tag.getType())
                    && levelId != null && levelId.equals(tag.getId());
            if (!enabled || (!categoryOk && !levelOk)) {
                throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "标签类型不正确");
            }
        }
    }

    private Map<Long, List<Tag>> loadTags(Collection<Long> competitionIds) {
        Map<Long, List<Tag>> result = new HashMap<>();
        if (competitionIds == null || competitionIds.isEmpty()) {
            return result;
        }
        List<CompetitionTag> relations = competitionTagMapper.selectList(
                new LambdaQueryWrapper<CompetitionTag>()
                        .in(CompetitionTag::getCompetitionId, competitionIds));
        if (relations.isEmpty()) {
            return result;
        }
        Set<Long> tagIds = new LinkedHashSet<>();
        for (CompetitionTag relation : relations) {
            tagIds.add(relation.getTagId());
        }
        Map<Long, Tag> tagMap = new HashMap<>();
        for (Tag tag : tagMapper.selectBatchIds(tagIds)) {
            tagMap.put(tag.getId(), tag);
        }
        for (CompetitionTag relation : relations) {
            Tag tag = tagMap.get(relation.getTagId());
            if (tag == null) {
                continue;
            }
            result.computeIfAbsent(relation.getCompetitionId(), key -> new ArrayList<>()).add(tag);
        }
        return result;
    }

    private AdminCompetitionVO toVO(Competition competition, List<Tag> tags) {
        AdminCompetitionVO vo = new AdminCompetitionVO();
        vo.setId(competition.getId());
        vo.setName(competition.getName());
        vo.setShortName(competition.getShortName());
        vo.setOrganizer(competition.getOrganizer());
        vo.setOfficialUrl(competition.getOfficialUrl());
        vo.setOfficialVerified(competition.getOfficialVerified());
        vo.setSignupStart(competition.getSignupStart());
        vo.setSignupEnd(competition.getSignupEnd());
        vo.setContestStart(competition.getContestStart());
        vo.setContestEnd(competition.getContestEnd());
        vo.setDescription(competition.getDescription());
        vo.setRemark(competition.getRemark());
        vo.setStatus(competition.getStatus());

        List<Long> categoryIds = new ArrayList<>();
        List<String> categoryNames = new ArrayList<>();
        Long levelId = null;
        String levelName = null;
        for (Tag tag : tags) {
            if (TagType.CATEGORY.name().equals(tag.getType())) {
                categoryIds.add(tag.getId());
                categoryNames.add(tag.getName());
            } else if (TagType.LEVEL.name().equals(tag.getType()) && levelId == null) {
                levelId = tag.getId();
                levelName = tag.getName();
            }
        }
        vo.setCategoryIds(categoryIds);
        vo.setCategoryName(categoryNames.isEmpty() ? null : String.join(" / ", categoryNames));
        vo.setLevelId(levelId);
        vo.setLevelName(levelName);
        return vo;
    }

    private Competition requireCompetition(Long id) {
        Competition competition = id == null ? null : competitionMapper.selectById(id);
        if (competition == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "竞赛不存在");
        }
        return competition;
    }

    private List<Long> idsOf(List<Competition> competitions) {
        List<Long> ids = new ArrayList<>(competitions.size());
        for (Competition competition : competitions) {
            ids.add(competition.getId());
        }
        return ids;
    }

    private Integer normalizeStatus(Integer status) {
        return status != null && status == 0 ? 0 : 1;
    }

    private Integer toFlag(Boolean value) {
        return Boolean.TRUE.equals(value) ? 1 : 0;
    }

    private String trimToNull(String value) {
        if (!StringUtils.hasText(value)) {
            return null;
        }
        return value.trim();
    }
}
