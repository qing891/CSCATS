package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cscats.common.BusinessException;
import com.cscats.common.ResultCode;
import com.cscats.entity.Tag;
import com.cscats.enums.TagType;
import com.cscats.mapper.TagMapper;
import com.cscats.service.TagService;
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

    public TagServiceImpl(TagMapper tagMapper) {
        this.tagMapper = tagMapper;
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
}
