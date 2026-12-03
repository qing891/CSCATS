package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cscats.common.BusinessException;
import com.cscats.common.PageResult;
import com.cscats.common.ResultCode;
import com.cscats.dto.TeamCreateRequest;
import com.cscats.dto.TeamQuery;
import com.cscats.entity.Competition;
import com.cscats.entity.CompetitionFormat;
import com.cscats.entity.CompetitionRole;
import com.cscats.entity.Tag;
import com.cscats.entity.Team;
import com.cscats.entity.TeamMember;
import com.cscats.entity.TeamRoleNeed;
import com.cscats.entity.User;
import com.cscats.entity.UserTag;
import com.cscats.enums.TagType;
import com.cscats.mapper.CompetitionFormatMapper;
import com.cscats.mapper.CompetitionMapper;
import com.cscats.mapper.CompetitionRoleMapper;
import com.cscats.mapper.TagMapper;
import com.cscats.mapper.TeamMapper;
import com.cscats.mapper.TeamMemberMapper;
import com.cscats.mapper.TeamRoleNeedMapper;
import com.cscats.mapper.UserMapper;
import com.cscats.mapper.UserTagMapper;
import com.cscats.service.TeamService;
import com.cscats.vo.TeamDetailVO;
import com.cscats.vo.TeamListItemVO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 队伍（招募）服务实现
 */
@Service
public class TeamServiceImpl implements TeamService {

    /** 占用中的队伍状态：招募中 / 已满员 / 已关闭 */
    private static final List<Integer> ACTIVE_STATUS = Arrays.asList(1, 2, 3);

    private final TeamMapper teamMapper;
    private final TeamMemberMapper teamMemberMapper;
    private final TeamRoleNeedMapper teamRoleNeedMapper;
    private final CompetitionMapper competitionMapper;
    private final CompetitionFormatMapper competitionFormatMapper;
    private final CompetitionRoleMapper competitionRoleMapper;
    private final TagMapper tagMapper;
    private final UserMapper userMapper;
    private final UserTagMapper userTagMapper;

    public TeamServiceImpl(TeamMapper teamMapper,
                           TeamMemberMapper teamMemberMapper,
                           TeamRoleNeedMapper teamRoleNeedMapper,
                           CompetitionMapper competitionMapper,
                           CompetitionFormatMapper competitionFormatMapper,
                           CompetitionRoleMapper competitionRoleMapper,
                           TagMapper tagMapper,
                           UserMapper userMapper,
                           UserTagMapper userTagMapper) {
        this.teamMapper = teamMapper;
        this.teamMemberMapper = teamMemberMapper;
        this.teamRoleNeedMapper = teamRoleNeedMapper;
        this.competitionMapper = competitionMapper;
        this.competitionFormatMapper = competitionFormatMapper;
        this.competitionRoleMapper = competitionRoleMapper;
        this.tagMapper = tagMapper;
        this.userMapper = userMapper;
        this.userTagMapper = userTagMapper;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public Long create(Long userId, TeamCreateRequest request) {
        Competition competition = competitionMapper.selectById(request.getCompetitionId());
        if (competition == null || competition.getStatus() == null || competition.getStatus() != 1) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "竞赛不存在或已下架");
        }
        LocalDateTime now = LocalDateTime.now();
        CompetitionFormat format = competitionFormatMapper.selectOne(
                new LambdaQueryWrapper<CompetitionFormat>()
                        .eq(CompetitionFormat::getCompetitionId, request.getCompetitionId()));
        if (format != null && "SOLO".equals(format.getMode())) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该竞赛为个人赛，无需组队");
        }
        if (format != null && format.getMaxSize() != null
                && request.getMemberLimit() != null && request.getMemberLimit() > format.getMaxSize()) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(),
                    "该竞赛队伍人数上限为 " + format.getMaxSize() + " 人");
        }
        if (format != null && format.getMinSize() != null
                && request.getMemberLimit() != null && request.getMemberLimit() < format.getMinSize()) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(),
                    "该竞赛队伍人数下限为 " + format.getMinSize() + " 人");
        }
        if (competition.getSignupEnd() != null && competition.getSignupEnd().isBefore(now)) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该竞赛报名已截止，无法发布招募");
        }
        if (request.getRecruitDeadline().isBefore(now)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "招新截止时间需晚于当前时间");
        }
        ensureNotInTeam(userId, request.getCompetitionId());
        Map<Long, Integer> roleNeeds = validateRoleNeeds(request.getRoleNeeds());
        ensureRolesAllowed(request.getCompetitionId(), roleNeeds.keySet());

        Team team = new Team();
        team.setCompetitionId(request.getCompetitionId());
        team.setLeaderId(userId);
        team.setName(request.getName().trim());
        team.setIntro(trimToNull(request.getIntro()));
        team.setMemberLimit(request.getMemberLimit());
        team.setMemberCount(1);
        team.setRecruitDeadline(request.getRecruitDeadline());
        team.setStatus(1);
        teamMapper.insert(team);

        TeamMember leader = new TeamMember();
        leader.setTeamId(team.getId());
        leader.setUserId(userId);
        leader.setRole("LEADER");
        leader.setStatus(1);
        teamMemberMapper.insert(leader);

        for (Map.Entry<Long, Integer> entry : roleNeeds.entrySet()) {
            TeamRoleNeed need = new TeamRoleNeed();
            need.setTeamId(team.getId());
            need.setRoleTagId(entry.getKey());
            need.setNeedCount(entry.getValue());
            teamRoleNeedMapper.insert(need);
        }
        return team.getId();
    }

    @Override
    public PageResult<TeamListItemVO> page(TeamQuery query) {
        long pageNo = query.getPage() < 1 ? 1 : query.getPage();
        long pageSize = query.getSize() < 1 ? 12 : Math.min(query.getSize(), 100);

        QueryWrapper<Team> wrapper = new QueryWrapper<>();
        if (query.getStatus() != null) {
            wrapper.eq("status", query.getStatus());
        } else {
            wrapper.in("status", ACTIVE_STATUS);
        }
        if (query.getCompetitionId() != null) {
            wrapper.eq("competition_id", query.getCompetitionId());
        }
        if (query.getRoleTagId() != null) {
            wrapper.inSql("id", "SELECT team_id FROM team_role_need WHERE role_tag_id = " + query.getRoleTagId());
        }
        if (StringUtils.hasText(query.getKeyword())) {
            String keyword = query.getKeyword().trim();
            List<Long> competitionIds = new ArrayList<>();
            for (Competition competition : competitionMapper.selectList(new LambdaQueryWrapper<Competition>()
                    .select(Competition::getId)
                    .like(Competition::getName, keyword))) {
                competitionIds.add(competition.getId());
            }
            wrapper.and(w -> {
                w.like("name", keyword).or().like("intro", keyword);
                if (!competitionIds.isEmpty()) {
                    w.or().in("competition_id", competitionIds);
                }
            });
        }
        if ("deadline".equals(query.getSort())) {
            wrapper.orderByAsc("recruit_deadline").orderByAsc("id");
        } else {
            wrapper.orderByAsc("status").orderByDesc("id");
        }

        Page<Team> page = teamMapper.selectPage(new Page<>(pageNo, pageSize), wrapper);
        PageResult<TeamListItemVO> result = new PageResult<>();
        result.setRecords(buildItems(page.getRecords(), null));
        result.setTotal(page.getTotal());
        result.setPage(page.getCurrent());
        result.setSize(page.getSize());
        return result;
    }

    @Override
    public List<TeamListItemVO> my(Long userId) {
        List<TeamMember> memberships = teamMemberMapper.selectList(new LambdaQueryWrapper<TeamMember>()
                .eq(TeamMember::getUserId, userId)
                .eq(TeamMember::getStatus, 1));
        if (memberships.isEmpty()) {
            return new ArrayList<>();
        }
        Map<Long, String> myRoles = new HashMap<>();
        List<Long> teamIds = new ArrayList<>(memberships.size());
        for (TeamMember member : memberships) {
            teamIds.add(member.getTeamId());
            myRoles.put(member.getTeamId(), member.getRole());
        }
        List<Team> teams = teamMapper.selectBatchIds(teamIds);
        List<Team> active = new ArrayList<>();
        for (Team team : teams) {
            if (team.getStatus() == null || team.getStatus() != 4) {
                active.add(team);
            }
        }
        active.sort((a, b) -> {
            int byStatus = Integer.compare(
                    a.getStatus() == null ? 0 : a.getStatus(),
                    b.getStatus() == null ? 0 : b.getStatus());
            return byStatus != 0 ? byStatus : Long.compare(b.getId(), a.getId());
        });
        return buildItems(active, myRoles);
    }

    private List<TeamListItemVO> buildItems(List<Team> records, Map<Long, String> myRoles) {
        List<Long> teamIds = new ArrayList<>(records.size());
        Set<Long> competitionIds = new LinkedHashSet<>();
        Set<Long> leaderIds = new LinkedHashSet<>();
        for (Team team : records) {
            teamIds.add(team.getId());
            competitionIds.add(team.getCompetitionId());
            leaderIds.add(team.getLeaderId());
        }

        Map<Long, String> competitionNames = new HashMap<>();
        if (!competitionIds.isEmpty()) {
            for (Competition competition : competitionMapper.selectBatchIds(competitionIds)) {
                competitionNames.put(competition.getId(), competition.getName());
            }
        }
        Map<Long, User> userMap = loadUsers(leaderIds);
        Map<Long, List<TeamRoleNeed>> needsByTeam = new HashMap<>();
        Set<Long> roleTagIds = new LinkedHashSet<>();
        if (!teamIds.isEmpty()) {
            for (TeamRoleNeed need : teamRoleNeedMapper.selectList(new LambdaQueryWrapper<TeamRoleNeed>()
                    .in(TeamRoleNeed::getTeamId, teamIds))) {
                needsByTeam.computeIfAbsent(need.getTeamId(), key -> new ArrayList<>()).add(need);
                roleTagIds.add(need.getRoleTagId());
            }
        }
        Map<Long, Tag> tagMap = loadTags(roleTagIds);

        List<TeamListItemVO> items = new ArrayList<>(records.size());
        for (Team team : records) {
            TeamListItemVO vo = new TeamListItemVO();
            vo.setId(team.getId());
            vo.setName(team.getName());
            vo.setIntro(team.getIntro());
            vo.setCompetitionId(team.getCompetitionId());
            vo.setCompetitionName(competitionNames.get(team.getCompetitionId()));
            vo.setLeaderId(team.getLeaderId());
            User leader = userMap.get(team.getLeaderId());
            vo.setLeaderName(leader == null ? null : displayName(leader));
            vo.setMemberLimit(team.getMemberLimit());
            vo.setMemberCount(team.getMemberCount());
            vo.setRecruitDeadline(team.getRecruitDeadline());
            vo.setStatus(team.getStatus());
            vo.setStatusLabel(statusLabel(team.getStatus()));
            vo.setCreatedAt(team.getCreatedAt());
            if (myRoles != null) {
                vo.setMyRole(myRoles.get(team.getId()));
            }

            List<TeamListItemVO.RoleNeedVO> roleNeeds = new ArrayList<>();
            for (TeamRoleNeed need : needsByTeam.getOrDefault(team.getId(), new ArrayList<>())) {
                TeamListItemVO.RoleNeedVO roleNeed = new TeamListItemVO.RoleNeedVO();
                roleNeed.setRoleTagId(need.getRoleTagId());
                Tag tag = tagMap.get(need.getRoleTagId());
                roleNeed.setRoleName(tag == null ? null : tag.getName());
                roleNeed.setNeedCount(need.getNeedCount());
                roleNeeds.add(roleNeed);
            }
            vo.setRoleNeeds(roleNeeds);
            items.add(vo);
        }
        return items;
    }

    @Override
    public TeamDetailVO detail(Long id) {
        Team team = id == null ? null : teamMapper.selectById(id);
        if (team == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "队伍不存在");
        }

        Competition competition = team.getCompetitionId() == null
                ? null : competitionMapper.selectById(team.getCompetitionId());

        List<TeamRoleNeed> needs = teamRoleNeedMapper.selectList(
                new LambdaQueryWrapper<TeamRoleNeed>().eq(TeamRoleNeed::getTeamId, id));
        List<TeamMember> members = teamMemberMapper.selectList(
                new LambdaQueryWrapper<TeamMember>()
                        .eq(TeamMember::getTeamId, id)
                        .eq(TeamMember::getStatus, 1)
                        .orderByAsc(TeamMember::getId));

        Set<Long> tagIds = new LinkedHashSet<>();
        Set<Long> userIds = new LinkedHashSet<>();
        for (TeamRoleNeed need : needs) {
            tagIds.add(need.getRoleTagId());
        }
        for (TeamMember member : members) {
            userIds.add(member.getUserId());
            if (member.getRoleTagId() != null) {
                tagIds.add(member.getRoleTagId());
            }
        }
        Map<Long, Tag> tagMap = loadTags(tagIds);
        Map<Long, User> userMap = loadUsers(userIds);

        TeamDetailVO vo = new TeamDetailVO();
        vo.setId(team.getId());
        vo.setCompetitionId(team.getCompetitionId());
        vo.setCompetitionName(competition == null ? null : competition.getName());
        vo.setName(team.getName());
        vo.setIntro(team.getIntro());
        vo.setMemberLimit(team.getMemberLimit());
        vo.setMemberCount(team.getMemberCount());
        vo.setRecruitDeadline(team.getRecruitDeadline());
        vo.setStatus(team.getStatus());
        vo.setStatusLabel(statusLabel(team.getStatus()));
        vo.setLeaderId(team.getLeaderId());
        User leader = team.getLeaderId() == null ? null : userMap.get(team.getLeaderId());
        vo.setLeaderName(leader == null ? null : displayName(leader));

        List<TeamDetailVO.RoleNeedVO> roleNeeds = new ArrayList<>(needs.size());
        for (TeamRoleNeed need : needs) {
            TeamDetailVO.RoleNeedVO roleNeed = new TeamDetailVO.RoleNeedVO();
            roleNeed.setRoleTagId(need.getRoleTagId());
            Tag tag = tagMap.get(need.getRoleTagId());
            roleNeed.setRoleName(tag == null ? null : tag.getName());
            roleNeed.setNeedCount(need.getNeedCount());
            roleNeeds.add(roleNeed);
        }
        vo.setRoleNeeds(roleNeeds);

        List<Tag> skillTags = tagMapper.selectList(new LambdaQueryWrapper<Tag>()
                .eq(Tag::getType, TagType.SKILL.name())
                .eq(Tag::getStatus, 1)
                .orderByAsc(Tag::getSort)
                .orderByAsc(Tag::getId));
        Map<Long, Map<Long, Integer>> userSkillMap = new HashMap<>();
        if (!skillTags.isEmpty() && !userIds.isEmpty()) {
            Set<Long> skillTagIds = new LinkedHashSet<>();
            for (Tag skillTag : skillTags) {
                skillTagIds.add(skillTag.getId());
            }
            for (UserTag userTag : userTagMapper.selectList(new LambdaQueryWrapper<UserTag>()
                    .in(UserTag::getUserId, userIds)
                    .in(UserTag::getTagId, skillTagIds))) {
                userSkillMap.computeIfAbsent(userTag.getUserId(), key -> new HashMap<>())
                        .put(userTag.getTagId(),
                                userTag.getProficiency() == null ? 0 : userTag.getProficiency());
            }
        }

        List<TeamDetailVO.MemberVO> memberVOs = new ArrayList<>(members.size());
        for (TeamMember member : members) {
            TeamDetailVO.MemberVO memberVO = new TeamDetailVO.MemberVO();
            memberVO.setUserId(member.getUserId());
            User user = userMap.get(member.getUserId());
            memberVO.setRealName(user == null ? null : displayName(user));
            memberVO.setRole(member.getRole());
            memberVO.setRoleTagId(member.getRoleTagId());
            Tag roleTag = member.getRoleTagId() == null ? null : tagMap.get(member.getRoleTagId());
            memberVO.setRoleTagName(roleTag == null ? null : roleTag.getName());

            Map<Long, Integer> scores = userSkillMap.getOrDefault(member.getUserId(), new HashMap<>());
            List<TeamDetailVO.SkillVO> skills = new ArrayList<>(skillTags.size());
            for (Tag skillTag : skillTags) {
                TeamDetailVO.SkillVO skill = new TeamDetailVO.SkillVO();
                skill.setSkillTagId(skillTag.getId());
                skill.setName(skillTag.getName());
                skill.setProficiency(scores.getOrDefault(skillTag.getId(), 0));
                skills.add(skill);
            }
            memberVO.setSkills(skills);
            memberVOs.add(memberVO);
        }
        vo.setMembers(memberVOs);
        return vo;
    }

    private void ensureNotInTeam(Long userId, Long competitionId) {
        List<TeamMember> memberships = teamMemberMapper.selectList(
                new LambdaQueryWrapper<TeamMember>()
                        .eq(TeamMember::getUserId, userId)
                        .eq(TeamMember::getStatus, 1));
        if (memberships.isEmpty()) {
            return;
        }
        List<Long> teamIds = new ArrayList<>(memberships.size());
        for (TeamMember member : memberships) {
            teamIds.add(member.getTeamId());
        }
        Long count = teamMapper.selectCount(new LambdaQueryWrapper<Team>()
                .in(Team::getId, teamIds)
                .eq(Team::getCompetitionId, competitionId)
                .in(Team::getStatus, ACTIVE_STATUS));
        if (count != null && count > 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "你已在该竞赛的队伍中，不能重复组队");
        }
    }

    private Map<Long, Integer> validateRoleNeeds(List<TeamCreateRequest.RoleNeedItem> items) {
        Map<Long, Integer> result = new LinkedHashMap<>();
        if (items == null || items.isEmpty()) {
            return result;
        }
        Set<Long> tagIds = new LinkedHashSet<>();
        for (TeamCreateRequest.RoleNeedItem item : items) {
            if (result.containsKey(item.getRoleTagId())) {
                throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "需求角色不能重复");
            }
            result.put(item.getRoleTagId(), item.getNeedCount());
            tagIds.add(item.getRoleTagId());
        }
        List<Tag> tags = tagMapper.selectBatchIds(tagIds);
        if (tags.size() != tagIds.size()) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "需求角色不存在");
        }
        for (Tag tag : tags) {
            if (!TagType.ROLE.name().equals(tag.getType())
                    || tag.getStatus() == null || tag.getStatus() != 1) {
                throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "需求角色不正确");
            }
        }
        return result;
    }

    private void ensureRolesAllowed(Long competitionId, Collection<Long> roleTagIds) {
        if (roleTagIds == null || roleTagIds.isEmpty()) {
            return;
        }
        List<CompetitionRole> relations = competitionRoleMapper.selectList(
                new LambdaQueryWrapper<CompetitionRole>()
                        .eq(CompetitionRole::getCompetitionId, competitionId));
        if (relations.isEmpty()) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "该竞赛暂未配置队内角色");
        }
        Set<Long> allowed = new LinkedHashSet<>();
        for (CompetitionRole relation : relations) {
            allowed.add(relation.getRoleTagId());
        }
        for (Long roleTagId : roleTagIds) {
            if (!allowed.contains(roleTagId)) {
                throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "该竞赛不支持所选需求角色");
            }
        }
    }

    private Map<Long, Tag> loadTags(Collection<Long> tagIds) {
        Map<Long, Tag> result = new HashMap<>();
        if (tagIds == null || tagIds.isEmpty()) {
            return result;
        }
        for (Tag tag : tagMapper.selectBatchIds(tagIds)) {
            result.put(tag.getId(), tag);
        }
        return result;
    }

    private Map<Long, User> loadUsers(Collection<Long> userIds) {
        Map<Long, User> result = new HashMap<>();
        if (userIds == null || userIds.isEmpty()) {
            return result;
        }
        for (User user : userMapper.selectBatchIds(userIds)) {
            result.put(user.getId(), user);
        }
        return result;
    }

    private String displayName(User user) {
        return StringUtils.hasText(user.getRealName()) ? user.getRealName() : user.getUsername();
    }

    private String statusLabel(Integer status) {
        if (status == null) {
            return null;
        }
        switch (status) {
            case 1:
                return "招募中";
            case 2:
                return "已满员";
            case 3:
                return "已关闭";
            case 4:
                return "已解散";
            case 5:
                return "已结束";
            default:
                return null;
        }
    }

    private String trimToNull(String value) {
        if (!StringUtils.hasText(value)) {
            return null;
        }
        return value.trim();
    }
}
