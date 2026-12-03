package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cscats.common.BusinessException;
import com.cscats.common.PageResult;
import com.cscats.common.ResultCode;
import com.cscats.dto.CompetitionQuery;
import com.cscats.entity.Competition;
import com.cscats.entity.CompetitionFormat;
import com.cscats.entity.CompetitionRole;
import com.cscats.entity.CompetitionTag;
import com.cscats.entity.Favorite;
import com.cscats.entity.Tag;
import com.cscats.entity.Team;
import com.cscats.enums.SignupStatus;
import com.cscats.enums.TagType;
import com.cscats.mapper.CompetitionMapper;
import com.cscats.mapper.CompetitionFormatMapper;
import com.cscats.mapper.CompetitionRoleMapper;
import com.cscats.mapper.CompetitionTagMapper;
import com.cscats.mapper.FavoriteMapper;
import com.cscats.mapper.TagMapper;
import com.cscats.mapper.TeamMapper;
import com.cscats.service.CompetitionService;
import com.cscats.vo.CompetitionDetailVO;
import com.cscats.vo.CompetitionListItemVO;
import com.cscats.vo.TagVO;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 竞赛服务实现
 */
@Service
public class CompetitionServiceImpl implements CompetitionService {

    private static final List<String> TAG_TYPE_ORDER = Arrays.asList(
            TagType.CATEGORY.name(), TagType.LEVEL.name(), TagType.SUIT_MAJOR.name());

    private final CompetitionMapper competitionMapper;
    private final CompetitionFormatMapper competitionFormatMapper;
    private final CompetitionRoleMapper competitionRoleMapper;
    private final CompetitionTagMapper competitionTagMapper;
    private final TagMapper tagMapper;
    private final FavoriteMapper favoriteMapper;
    private final TeamMapper teamMapper;

    public CompetitionServiceImpl(CompetitionMapper competitionMapper,
                                  CompetitionFormatMapper competitionFormatMapper,
                                  CompetitionRoleMapper competitionRoleMapper,
                                  CompetitionTagMapper competitionTagMapper,
                                  TagMapper tagMapper,
                                  FavoriteMapper favoriteMapper,
                                  TeamMapper teamMapper) {
        this.competitionMapper = competitionMapper;
        this.competitionFormatMapper = competitionFormatMapper;
        this.competitionRoleMapper = competitionRoleMapper;
        this.competitionTagMapper = competitionTagMapper;
        this.tagMapper = tagMapper;
        this.favoriteMapper = favoriteMapper;
        this.teamMapper = teamMapper;
    }

    @Override
    public PageResult<CompetitionListItemVO> page(CompetitionQuery query) {
        long pageNo = query.getPage() < 1 ? 1 : query.getPage();
        long pageSize = query.getSize() < 1 ? 12 : Math.min(query.getSize(), 100);

        QueryWrapper<Competition> wrapper = new QueryWrapper<>();
        wrapper.eq("status", 1);

        if (StringUtils.hasText(query.getKeyword())) {
            String keyword = query.getKeyword().trim();
            wrapper.and(w -> w.like("name", keyword)
                    .or().like("short_name", keyword)
                    .or().like("organizer", keyword));
        }

        List<Long> tagIds = new ArrayList<>();
        addTagId(tagIds, query.getCategoryId());
        addTagId(tagIds, query.getLevelId());
        addTagId(tagIds, query.getMajorId());
        tagIds.addAll(parseTagIds(query.getTagIds()));
        for (Long tagId : tagIds) {
            wrapper.inSql("id",
                    "SELECT competition_id FROM competition_tag WHERE tag_id = " + tagId);
        }

        applySignupStatus(wrapper, query.getSignupStatus());
        applySort(wrapper, query.getSort());

        Page<Competition> page = competitionMapper.selectPage(new Page<>(pageNo, pageSize), wrapper);
        List<Competition> records = page.getRecords();
        List<Long> competitionIds = new ArrayList<>(records.size());
        for (Competition competition : records) {
            competitionIds.add(competition.getId());
        }
        Map<Long, List<Tag>> tagsByCompetition = loadTags(competitionIds);
        Map<Long, Long> favoriteCounts = favoriteCounts(competitionIds);
        Map<Long, Long> teamCounts = teamCounts(competitionIds);

        LocalDateTime now = LocalDateTime.now();
        List<CompetitionListItemVO> items = new ArrayList<>(records.size());
        for (Competition competition : records) {
            List<Tag> tags = tagsByCompetition.getOrDefault(competition.getId(), new ArrayList<>());
            CompetitionListItemVO vo = new CompetitionListItemVO();
            vo.setId(competition.getId());
            vo.setName(competition.getName());
            vo.setShortName(competition.getShortName());
            vo.setOrganizer(competition.getOrganizer());
            vo.setSignupStart(competition.getSignupStart());
            vo.setSignupEnd(competition.getSignupEnd());
            SignupStatus signupStatus = SignupStatus.of(
                    competition.getSignupStart(), competition.getSignupEnd(),
                    competition.getContestEnd(), now);
            vo.setSignupStatus(signupStatus.name());
            vo.setSignupStatusLabel(signupStatus.getLabel());
            vo.setOfficialVerified(competition.getOfficialVerified());
            vo.setCategoryName(joinTagNames(tags, TagType.CATEGORY.name()));
            vo.setLevelName(joinTagNames(tags, TagType.LEVEL.name()));
            vo.setMajorNames(tagNames(tags, TagType.SUIT_MAJOR.name()));
            vo.setRemark(competition.getRemark());
            vo.setFavoriteCount(favoriteCounts.getOrDefault(competition.getId(), 0L));
            vo.setTeamCount(teamCounts.getOrDefault(competition.getId(), 0L));
            items.add(vo);
        }

        PageResult<CompetitionListItemVO> result = new PageResult<>();
        result.setRecords(items);
        result.setTotal(page.getTotal());
        result.setPage(page.getCurrent());
        result.setSize(page.getSize());
        return result;
    }

    @Override
    public CompetitionDetailVO detail(Long id, Long userId) {
        Competition competition = competitionMapper.selectById(id);
        if (competition == null || competition.getStatus() == null || competition.getStatus() != 1) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "竞赛不存在或已下架");
        }

        Map<Long, List<Tag>> tagsByCompetition = loadTags(Arrays.asList(id));
        List<Tag> tags = new ArrayList<>(tagsByCompetition.getOrDefault(id, new ArrayList<>()));
        tags.sort(Comparator
                .comparingInt((Tag tag) -> typeOrder(tag.getType()))
                .thenComparing(tag -> tag.getSort() == null ? 0 : tag.getSort())
                .thenComparing(Tag::getId));

        SignupStatus signupStatus = SignupStatus.of(
                competition.getSignupStart(), competition.getSignupEnd(),
                competition.getContestEnd(), LocalDateTime.now());

        CompetitionDetailVO vo = new CompetitionDetailVO();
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
        vo.setCover(competition.getCover());
        vo.setDescription(competition.getDescription());
        vo.setRemark(competition.getRemark());
        vo.setSignupStatus(signupStatus.name());
        vo.setSignupStatusLabel(signupStatus.getLabel());
        vo.setCategoryName(joinTagNames(tags, TagType.CATEGORY.name()));
        vo.setLevelName(joinTagNames(tags, TagType.LEVEL.name()));
        vo.setMajorNames(tagNames(tags, TagType.SUIT_MAJOR.name()));
        vo.setTags(toTagVOs(tags));
        vo.setFavoriteCount(countFavorites(id));
        vo.setFavorited(userId != null && favoriteMapper.selectCount(new LambdaQueryWrapper<Favorite>()
                .eq(Favorite::getUserId, userId)
                .eq(Favorite::getCompetitionId, id)) > 0);
        vo.setTeamCount(countTeams(id));

        CompetitionFormat format = competitionFormatMapper.selectOne(
                new LambdaQueryWrapper<CompetitionFormat>()
                        .eq(CompetitionFormat::getCompetitionId, id));
        String mode = format == null || !StringUtils.hasText(format.getMode())
                ? "TEAM" : format.getMode();
        vo.setParticipationMode(mode);
        vo.setParticipationLabel(participationLabel(mode));
        vo.setTeamMin(format == null ? null : format.getMinSize());
        vo.setTeamMax(format == null ? null : format.getMaxSize());
        vo.setRoles(loadRoles(id, mode));
        return vo;
    }

    private String participationLabel(String mode) {
        if ("SOLO".equals(mode)) {
            return "个人赛";
        }
        if ("MIXED".equals(mode)) {
            return "个人或团队";
        }
        return "团队赛";
    }

    private List<TagVO> loadRoles(Long competitionId, String mode) {
        if ("SOLO".equals(mode)) {
            return new ArrayList<>();
        }
        List<CompetitionRole> relations = competitionRoleMapper.selectList(
                new LambdaQueryWrapper<CompetitionRole>()
                        .eq(CompetitionRole::getCompetitionId, competitionId)
                        .orderByAsc(CompetitionRole::getSort)
                        .orderByAsc(CompetitionRole::getRoleTagId));
        if (relations.isEmpty()) {
            return new ArrayList<>();
        }
        List<Long> roleTagIds = new ArrayList<>();
        for (CompetitionRole relation : relations) {
            roleTagIds.add(relation.getRoleTagId());
        }
        Map<Long, Tag> roleTags = new HashMap<>();
        for (Tag tag : tagMapper.selectBatchIds(roleTagIds)) {
            roleTags.put(tag.getId(), tag);
        }
        List<TagVO> result = new ArrayList<>();
        for (CompetitionRole relation : relations) {
            Tag tag = roleTags.get(relation.getRoleTagId());
            if (tag == null) {
                continue;
            }
            TagVO tagVO = new TagVO();
            tagVO.setId(tag.getId());
            tagVO.setType(tag.getType());
            tagVO.setName(tag.getName());
            tagVO.setSort(tag.getSort());
            result.add(tagVO);
        }
        return result;
    }

    private void applySignupStatus(QueryWrapper<Competition> wrapper, String signupStatus) {
        if (!StringUtils.hasText(signupStatus)) {
            return;
        }
        SignupStatus status = SignupStatus.parse(signupStatus.trim());
        if (status == null) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "报名状态参数不正确");
        }
        LocalDateTime now = LocalDateTime.now();
        switch (status) {
            case PENDING:
                wrapper.and(w -> w.isNull("signup_end").or().le("contest_end", now));
                break;
            case NOT_STARTED:
                wrapper.gt("signup_start", now);
                break;
            case OPEN:
                wrapper.gt("signup_end", now.plusDays(3))
                        .and(w -> w.isNull("signup_start").or().le("signup_start", now));
                break;
            case CLOSING_SOON:
                wrapper.isNotNull("signup_end")
                        .gt("signup_end", now)
                        .le("signup_end", now.plusDays(3));
                break;
            case CLOSED:
                wrapper.isNotNull("signup_end")
                        .le("signup_end", now)
                        .and(w -> w.isNull("contest_end").or().gt("contest_end", now));
                break;
            default:
                break;
        }
    }

    private void applySort(QueryWrapper<Competition> wrapper, String sort) {
        String value = StringUtils.hasText(sort) ? sort.trim() : "latest";
        switch (value) {
            case "deadline":
                // 报名截止升序，未公布时间的排在最后
                wrapper.orderByAsc("signup_end IS NULL")
                        .orderByAsc("signup_end")
                        .orderByAsc("id");
                break;
            case "hot":
                wrapper.orderByDesc("(SELECT COUNT(*) FROM favorite f WHERE f.competition_id = competition.id)")
                        .orderByDesc("id");
                break;
            case "latest":
            default:
                wrapper.orderByDesc("created_at")
                        .orderByDesc("id");
                break;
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
        Set<Long> tagIds = new LinkedHashSet<>();
        for (CompetitionTag relation : relations) {
            tagIds.add(relation.getTagId());
        }
        if (tagIds.isEmpty()) {
            return result;
        }
        List<Tag> tags = tagMapper.selectList(new LambdaQueryWrapper<Tag>()
                .in(Tag::getId, tagIds)
                .eq(Tag::getStatus, 1));
        Map<Long, Tag> tagMap = new HashMap<>();
        for (Tag tag : tags) {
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

    private Map<Long, Long> favoriteCounts(Collection<Long> competitionIds) {
        Map<Long, Long> result = new HashMap<>();
        if (competitionIds == null || competitionIds.isEmpty()) {
            return result;
        }
        QueryWrapper<Favorite> wrapper = new QueryWrapper<>();
        wrapper.select("competition_id AS comp_id", "COUNT(*) AS cnt")
                .in("competition_id", competitionIds)
                .groupBy("competition_id");
        for (Map<String, Object> row : favoriteMapper.selectMaps(wrapper)) {
            result.put(toLong(value(row, "comp_id")), toLong(value(row, "cnt")));
        }
        return result;
    }

    private Map<Long, Long> teamCounts(Collection<Long> competitionIds) {
        Map<Long, Long> result = new HashMap<>();
        if (competitionIds == null || competitionIds.isEmpty()) {
            return result;
        }
        QueryWrapper<Team> wrapper = new QueryWrapper<>();
        wrapper.select("competition_id AS comp_id", "COUNT(*) AS cnt")
                .in("competition_id", competitionIds)
                .ne("status", 4)
                .groupBy("competition_id");
        for (Map<String, Object> row : teamMapper.selectMaps(wrapper)) {
            result.put(toLong(value(row, "comp_id")), toLong(value(row, "cnt")));
        }
        return result;
    }

    private long countFavorites(Long competitionId) {
        return favoriteMapper.selectCount(new LambdaQueryWrapper<Favorite>()
                .eq(Favorite::getCompetitionId, competitionId));
    }

    private long countTeams(Long competitionId) {
        return teamMapper.selectCount(new LambdaQueryWrapper<Team>()
                .eq(Team::getCompetitionId, competitionId)
                .ne(Team::getStatus, 4));
    }

    private Object value(Map<String, Object> row, String key) {
        Object value = row.get(key);
        if (value != null) {
            return value;
        }
        for (Map.Entry<String, Object> entry : row.entrySet()) {
            if (key.equalsIgnoreCase(entry.getKey())) {
                return entry.getValue();
            }
        }
        return null;
    }

    private Long toLong(Object value) {
        if (value == null) {
            return null;
        }
        if (value instanceof Number) {
            return ((Number) value).longValue();
        }
        try {
            return Long.parseLong(value.toString());
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private void addTagId(List<Long> tagIds, Long tagId) {
        if (tagId != null) {
            tagIds.add(tagId);
        }
    }

    private List<Long> parseTagIds(String raw) {
        List<Long> result = new ArrayList<>();
        if (!StringUtils.hasText(raw)) {
            return result;
        }
        for (String token : raw.split(",")) {
            String value = token.trim();
            if (value.isEmpty()) {
                continue;
            }
            try {
                result.add(Long.parseLong(value));
            } catch (NumberFormatException e) {
                throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "标签参数不正确");
            }
        }
        return new ArrayList<>(new LinkedHashSet<>(result));
    }

    private int typeOrder(String type) {
        int index = TAG_TYPE_ORDER.indexOf(type);
        return index < 0 ? TAG_TYPE_ORDER.size() : index;
    }

    private String joinTagNames(List<Tag> tags, String type) {
        List<String> names = tagNames(tags, type);
        return names.isEmpty() ? null : String.join(" / ", names);
    }

    private List<String> tagNames(List<Tag> tags, String type) {
        List<String> names = new ArrayList<>();
        for (Tag tag : tags) {
            if (type.equals(tag.getType())) {
                names.add(tag.getName());
            }
        }
        return names;
    }

    private List<TagVO> toTagVOs(List<Tag> tags) {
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
