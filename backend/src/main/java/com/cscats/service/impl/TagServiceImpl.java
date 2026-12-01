package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.cscats.common.BusinessException;
import com.cscats.common.ResultCode;
import com.cscats.dto.TagSaveRequest;
import com.cscats.entity.CompetitionTag;
import com.cscats.entity.Tag;
import com.cscats.entity.TeamRoleNeed;
import com.cscats.entity.UserTag;
import com.cscats.enums.TagType;
import com.cscats.mapper.CompetitionTagMapper;
import com.cscats.mapper.TagMapper;
import com.cscats.mapper.TeamRoleNeedMapper;
import com.cscats.mapper.UserTagMapper;
import com.cscats.service.TagService;
import com.cscats.vo.AdminTagVO;
import com.cscats.vo.TagVO;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.List;

/**
 * 标签字典服务实现
 */
@Service
public class TagServiceImpl implements TagService {

    private final TagMapper tagMapper;
    private final CompetitionTagMapper competitionTagMapper;
    private final UserTagMapper userTagMapper;
    private final TeamRoleNeedMapper teamRoleNeedMapper;

    public TagServiceImpl(TagMapper tagMapper,
                          CompetitionTagMapper competitionTagMapper,
                          UserTagMapper userTagMapper,
                          TeamRoleNeedMapper teamRoleNeedMapper) {
        this.tagMapper = tagMapper;
        this.competitionTagMapper = competitionTagMapper;
        this.userTagMapper = userTagMapper;
        this.teamRoleNeedMapper = teamRoleNeedMapper;
    }

    @Override
    public List<TagVO> listEnabled(String type) {
        if (StringUtils.hasText(type) && !TagType.isValid(type)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "标签类型不正确");
        }
        LambdaQueryWrapper<Tag> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Tag::getStatus, 1)
                .eq(StringUtils.hasText(type), Tag::getType, type)
                .orderByAsc(Tag::getType)
                .orderByAsc(Tag::getSort)
                .orderByAsc(Tag::getId);
        List<Tag> tags = tagMapper.selectList(wrapper);
        List<TagVO> result = new ArrayList<>(tags.size());
        for (Tag tag : tags) {
            TagVO vo = new TagVO();
            vo.setId(tag.getId());
            vo.setType(tag.getType());
            vo.setName(tag.getName());
            vo.setSort(tag.getSort());
            result.add(vo);
        }
        return result;
    }

    @Override
    public List<AdminTagVO> listAll(String type, String keyword) {
        if (StringUtils.hasText(type) && !TagType.isValid(type)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "标签类型不正确");
        }
        LambdaQueryWrapper<Tag> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StringUtils.hasText(type), Tag::getType, type)
                .like(StringUtils.hasText(keyword), Tag::getName, StringUtils.hasText(keyword) ? keyword.trim() : null)
                .orderByAsc(Tag::getType)
                .orderByAsc(Tag::getSort)
                .orderByAsc(Tag::getId);
        List<Tag> tags = tagMapper.selectList(wrapper);

        List<AdminTagVO> result = new ArrayList<>(tags.size());
        for (Tag tag : tags) {
            AdminTagVO vo = new AdminTagVO();
            vo.setId(tag.getId());
            vo.setType(tag.getType());
            vo.setName(tag.getName());
            vo.setSort(tag.getSort());
            vo.setStatus(tag.getStatus());
            vo.setStatusLabel(tag.getStatus() != null && tag.getStatus() == 1 ? "启用" : "停用");
            vo.setUsageCount(usageCount(tag.getId()));
            vo.setCreatedAt(tag.getCreatedAt());
            result.add(vo);
        }
        return result;
    }

    @Override
    public Long create(TagSaveRequest request) {
        validateType(request.getType());
        String name = request.getName().trim();
        ensureNameUnique(request.getType(), name, null);

        Tag tag = new Tag();
        tag.setType(request.getType());
        tag.setName(name);
        tag.setSort(request.getSort() == null ? 0 : request.getSort());
        tag.setStatus(request.getStatus() == null ? 1 : request.getStatus());
        tagMapper.insert(tag);
        return tag.getId();
    }

    @Override
    public void update(Long id, TagSaveRequest request) {
        Tag tag = requireTag(id);
        validateType(request.getType());
        String name = request.getName().trim();
        ensureNameUnique(request.getType(), name, id);

        UpdateWrapper<Tag> update = new UpdateWrapper<>();
        update.eq("id", id)
                .set("type", request.getType())
                .set("name", name)
                .set("sort", request.getSort() == null ? tag.getSort() : request.getSort());
        if (request.getStatus() != null) {
            update.set("status", request.getStatus());
        }
        tagMapper.update(null, update);
    }

    @Override
    public void updateStatus(Long id, Integer status) {
        requireTag(id);
        if (status == null || (status != 0 && status != 1)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "状态不正确");
        }
        UpdateWrapper<Tag> update = new UpdateWrapper<>();
        update.eq("id", id).set("status", status);
        tagMapper.update(null, update);
    }

    @Override
    public void delete(Long id) {
        requireTag(id);
        long usage = usageCount(id);
        if (usage > 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该标签已被引用，无法删除，可以将其停用");
        }
        tagMapper.deleteById(id);
    }

    private long usageCount(Long tagId) {
        Long competitionUsage = competitionTagMapper.selectCount(new LambdaQueryWrapper<CompetitionTag>()
                .eq(CompetitionTag::getTagId, tagId));
        Long userUsage = userTagMapper.selectCount(new LambdaQueryWrapper<UserTag>()
                .eq(UserTag::getTagId, tagId));
        Long teamUsage = teamRoleNeedMapper.selectCount(new LambdaQueryWrapper<TeamRoleNeed>()
                .eq(TeamRoleNeed::getRoleTagId, tagId));
        return (competitionUsage == null ? 0 : competitionUsage)
                + (userUsage == null ? 0 : userUsage)
                + (teamUsage == null ? 0 : teamUsage);
    }

    private Tag requireTag(Long id) {
        Tag tag = id == null ? null : tagMapper.selectById(id);
        if (tag == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "标签不存在");
        }
        return tag;
    }

    private void validateType(String type) {
        if (!StringUtils.hasText(type) || !TagType.isValid(type)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "标签类型不正确");
        }
    }

    private void ensureNameUnique(String type, String name, Long excludeId) {
        LambdaQueryWrapper<Tag> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Tag::getType, type)
                .eq(Tag::getName, name)
                .ne(excludeId != null, Tag::getId, excludeId);
        Long count = tagMapper.selectCount(wrapper);
        if (count != null && count > 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "同类型下已存在同名标签");
        }
    }
}
