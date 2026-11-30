package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.cscats.common.BusinessException;
import com.cscats.common.ResultCode;
import com.cscats.dto.PasswordChangeRequest;
import com.cscats.dto.ProfileUpdateRequest;
import com.cscats.entity.Tag;
import com.cscats.entity.User;
import com.cscats.entity.UserTag;
import com.cscats.enums.TagType;
import com.cscats.mapper.TagMapper;
import com.cscats.mapper.UserMapper;
import com.cscats.mapper.UserTagMapper;
import com.cscats.service.ProfileService;
import com.cscats.vo.ProfileVO;
import com.cscats.vo.TagVO;
import com.cscats.vo.UserSkillVO;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 个人档案服务实现
 */
@Service
public class ProfileServiceImpl implements ProfileService {

    /** 熟练度等级对应的分值：入门/了解/熟练/精通 */
    private static final int[] LEVEL_SCORES = {0, 20, 40, 70, 95};
    private static final int DEFAULT_SCORE = 40;

    private final UserMapper userMapper;
    private final UserTagMapper userTagMapper;
    private final TagMapper tagMapper;
    private final PasswordEncoder passwordEncoder;

    public ProfileServiceImpl(UserMapper userMapper,
                              UserTagMapper userTagMapper,
                              TagMapper tagMapper,
                              PasswordEncoder passwordEncoder) {
        this.userMapper = userMapper;
        this.userTagMapper = userTagMapper;
        this.tagMapper = tagMapper;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public ProfileVO get(Long userId) {
        User user = requireUser(userId);
        List<UserTag> relations = userTagMapper.selectList(
                new LambdaQueryWrapper<UserTag>().eq(UserTag::getUserId, userId));
        Set<Long> tagIds = new LinkedHashSet<>();
        for (UserTag relation : relations) {
            tagIds.add(relation.getTagId());
        }
        if (user.getRoleTagId() != null) {
            tagIds.add(user.getRoleTagId());
        }
        Map<Long, Tag> tagMap = loadTagMap(tagIds);

        List<UserSkillVO> skills = new ArrayList<>();
        List<TagVO> intentions = new ArrayList<>();
        for (UserTag relation : relations) {
            Tag tag = tagMap.get(relation.getTagId());
            if (tag == null) {
                continue;
            }
            if (TagType.SKILL.name().equals(tag.getType())) {
                UserSkillVO skill = new UserSkillVO();
                skill.setTagId(tag.getId());
                skill.setName(tag.getName());
                int score = relation.getProficiency() == null ? DEFAULT_SCORE : relation.getProficiency();
                skill.setScore(score);
                skill.setLevel(levelOfScore(score));
                skills.add(skill);
            } else if (TagType.CATEGORY.name().equals(tag.getType())) {
                intentions.add(toTagVO(tag));
            }
        }
        skills.sort(Comparator.comparingInt(skill -> tagSort(tagMap.get(skill.getTagId()))));
        intentions.sort(Comparator.comparingInt(TagVO::getSort));

        ProfileVO vo = new ProfileVO();
        vo.setId(user.getId());
        vo.setUsername(user.getUsername());
        vo.setRealName(user.getRealName());
        vo.setPhone(user.getPhone());
        vo.setEmail(user.getEmail());
        vo.setStudentNo(user.getStudentNo());
        vo.setMajor(user.getMajor());
        vo.setGrade(user.getGrade());
        vo.setBio(user.getBio());
        vo.setRoleTagId(user.getRoleTagId());
        vo.setAvatar(user.getAvatar());
        Tag roleTag = user.getRoleTagId() == null ? null : tagMap.get(user.getRoleTagId());
        vo.setRoleTagName(roleTag == null ? null : roleTag.getName());
        vo.setSkills(skills);
        vo.setIntentions(intentions);
        vo.setCompleteness(completeness(user, skills, intentions));
        return vo;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public ProfileVO update(Long userId, ProfileUpdateRequest request) {
        requireUser(userId);

        String phone = trimToNull(request.getPhone());
        if (phone == null) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "请输入手机号");
        }
        Long phoneCount = userMapper.selectCount(new LambdaQueryWrapper<User>()
                .eq(User::getPhone, phone)
                .ne(User::getId, userId));
        if (phoneCount != null && phoneCount > 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该手机号已被其他账号使用");
        }
        if (request.getRoleTagId() != null) {
            validateTags(new LinkedHashSet<>(java.util.Collections.singletonList(request.getRoleTagId())),
                    TagType.ROLE, "角色定位不正确");
        }

        UpdateWrapper<User> update = new UpdateWrapper<>();
        update.eq("id", userId)
                .set("real_name", trimToNull(request.getRealName()))
                .set("phone", phone)
                .set("email", trimToNull(request.getEmail()))
                .set("student_no", trimToNull(request.getStudentNo()))
                .set("major", trimToNull(request.getMajor()))
                .set("grade", trimToNull(request.getGrade()))
                .set("bio", trimToNull(request.getBio()));
        if (request.getRoleTagId() != null) {
            update.set("role_tag_id", request.getRoleTagId());
        }
        userMapper.update(null, update);

        if (request.getSkills() != null) {
            replaceSkills(userId, request.getSkills());
        }
        if (request.getIntentionTagIds() != null) {
            replaceIntentions(userId, request.getIntentionTagIds());
        }
        return get(userId);
    }

    @Override
    public void changePassword(Long userId, PasswordChangeRequest request) {
        User user = requireUser(userId);
        if (!passwordEncoder.matches(request.getOldPassword(), user.getPassword())) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "原密码不正确");
        }
        if (request.getOldPassword().equals(request.getNewPassword())) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "新密码不能与原密码相同");
        }
        User update = new User();
        update.setId(userId);
        update.setPassword(passwordEncoder.encode(request.getNewPassword()));
        userMapper.updateById(update);
    }

    private void replaceSkills(Long userId, List<ProfileUpdateRequest.SkillItem> skills) {
        Map<Long, Integer> skillMap = new LinkedHashMap<>();
        for (ProfileUpdateRequest.SkillItem item : skills) {
            skillMap.put(item.getTagId(), scoreOfLevel(item.getLevel()));
        }
        validateTags(skillMap.keySet(), TagType.SKILL, "技能大类不正确");

        List<Long> skillTagIds = tagIdsOfType(TagType.SKILL);
        deleteUserTags(userId, skillTagIds);
        for (Map.Entry<Long, Integer> entry : skillMap.entrySet()) {
            UserTag userTag = new UserTag();
            userTag.setUserId(userId);
            userTag.setTagId(entry.getKey());
            userTag.setProficiency(entry.getValue());
            userTagMapper.insert(userTag);
        }
    }

    private void replaceIntentions(Long userId, List<Long> intentionTagIds) {
        Set<Long> ids = new LinkedHashSet<>(intentionTagIds);
        validateTags(ids, TagType.CATEGORY, "竞赛意向标签不正确");

        List<Long> categoryTagIds = tagIdsOfType(TagType.CATEGORY);
        deleteUserTags(userId, categoryTagIds);
        for (Long tagId : ids) {
            UserTag userTag = new UserTag();
            userTag.setUserId(userId);
            userTag.setTagId(tagId);
            userTagMapper.insert(userTag);
        }
    }

    private void deleteUserTags(Long userId, Collection<Long> tagIds) {
        if (tagIds == null || tagIds.isEmpty()) {
            return;
        }
        userTagMapper.delete(new LambdaQueryWrapper<UserTag>()
                .eq(UserTag::getUserId, userId)
                .in(UserTag::getTagId, tagIds));
    }

    private List<Long> tagIdsOfType(TagType type) {
        List<Tag> tags = tagMapper.selectList(new LambdaQueryWrapper<Tag>()
                .eq(Tag::getType, type.name()));
        List<Long> ids = new ArrayList<>(tags.size());
        for (Tag tag : tags) {
            ids.add(tag.getId());
        }
        return ids;
    }

    private void validateTags(Collection<Long> tagIds, TagType type, String message) {
        if (tagIds == null || tagIds.isEmpty()) {
            return;
        }
        List<Tag> tags = tagMapper.selectBatchIds(tagIds);
        if (tags.size() != tagIds.size()) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), message);
        }
        for (Tag tag : tags) {
            if (!type.name().equals(tag.getType())
                    || tag.getStatus() == null || tag.getStatus() != 1) {
                throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), message);
            }
        }
    }

    private Map<Long, Tag> loadTagMap(Collection<Long> tagIds) {
        Map<Long, Tag> result = new HashMap<>();
        if (tagIds == null || tagIds.isEmpty()) {
            return result;
        }
        List<Tag> tags = tagMapper.selectBatchIds(tagIds);
        for (Tag tag : tags) {
            result.put(tag.getId(), tag);
        }
        return result;
    }

    private User requireUser(Long userId) {
        User user = userId == null ? null : userMapper.selectById(userId);
        if (user == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "用户不存在");
        }
        return user;
    }

    private int completeness(User user, List<UserSkillVO> skills, List<TagVO> intentions) {
        int score = 0;
        if (StringUtils.hasText(user.getRealName())) {
            score += 10;
        }
        if (StringUtils.hasText(user.getPhone())) {
            score += 10;
        }
        if (StringUtils.hasText(user.getMajor())) {
            score += 10;
        }
        if (StringUtils.hasText(user.getGrade())) {
            score += 10;
        }
        if (StringUtils.hasText(user.getBio())) {
            score += 10;
        }
        if (!skills.isEmpty()) {
            score += 30;
        }
        if (!intentions.isEmpty()) {
            score += 20;
        }
        return score;
    }

    /** 等级转分值：1 入门 20 / 2 了解 40 / 3 熟练 70 / 4 精通 95 */
    private int scoreOfLevel(Integer level) {
        if (level == null || level < 1 || level >= LEVEL_SCORES.length) {
            return DEFAULT_SCORE;
        }
        return LEVEL_SCORES[level];
    }

    /** 分值转等级，用于回显 */
    private int levelOfScore(int score) {
        if (score >= 95) {
            return 4;
        }
        if (score >= 70) {
            return 3;
        }
        if (score >= 40) {
            return 2;
        }
        return score > 0 ? 1 : 0;
    }

    private TagVO toTagVO(Tag tag) {
        TagVO vo = new TagVO();
        vo.setId(tag.getId());
        vo.setType(tag.getType());
        vo.setName(tag.getName());
        vo.setSort(tag.getSort());
        return vo;
    }

    private int tagSort(Tag tag) {
        return tag == null || tag.getSort() == null ? 0 : tag.getSort();
    }

    private String trimToNull(String value) {
        if (!StringUtils.hasText(value)) {
            return null;
        }
        return value.trim();
    }
}
