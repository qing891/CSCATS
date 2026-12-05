package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cscats.entity.Competition;
import com.cscats.entity.CompetitionTag;
import com.cscats.entity.Tag;
import com.cscats.entity.Team;
import com.cscats.entity.TeamMember;
import com.cscats.entity.TeamRequest;
import com.cscats.entity.TeamRoleNeed;
import com.cscats.entity.User;
import com.cscats.entity.UserTag;
import com.cscats.enums.TagType;
import com.cscats.mapper.CompetitionMapper;
import com.cscats.mapper.CompetitionTagMapper;
import com.cscats.mapper.TagMapper;
import com.cscats.mapper.TeamMapper;
import com.cscats.mapper.TeamMemberMapper;
import com.cscats.mapper.TeamRequestMapper;
import com.cscats.mapper.TeamRoleNeedMapper;
import com.cscats.mapper.UserMapper;
import com.cscats.mapper.UserTagMapper;
import com.cscats.service.AiProfileService;
import com.cscats.service.MatchService;
import com.cscats.vo.MatchCaptainTeamVO;
import com.cscats.vo.MatchCompetitionVO;
import com.cscats.vo.MatchMemberVO;
import com.cscats.vo.MatchOverviewVO;
import com.cscats.vo.MatchTeamVO;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 智能匹配实现：角色需求 → 技能权重 → 与技能画像的加权覆盖度
 */
@Service
public class MatchServiceImpl implements MatchService {

    private static final int MAX_RESULT = 12;
    private static final int MAX_COMPETITIONS = 5;
    private static final int MAX_TEAMS_PER_COMPETITION = 3;
    private static final int MAX_MEMBERS_PER_TEAM = 5;
    private static final double SKILL_MAX = 95.0;

    /** 角色 → 技能权重 */
    private static final Map<String, Map<String, Double>> ROLE_SKILLS = new HashMap<>();

    /** 角色核心技能：必须达到门槛才算真正匹配，避免用次要技能硬凑 */
    private static final Map<String, String> ROLE_CORE_SKILL = new HashMap<>();
    private static final Map<String, Double> ROLE_CORE_MIN = new HashMap<>();

    /** 竞赛学科方向 → 相关技能权重 */
    private static final Map<String, Map<String, Double>> CATEGORY_SKILLS = new HashMap<>();

    static {
        Map<String, Double> model = new HashMap<>();
        model.put("数理建模", 1.0);
        model.put("数据分析", 0.5);
        model.put("编程开发", 0.25);
        ROLE_SKILLS.put("建模手", model);

        Map<String, Double> coder = new HashMap<>();
        coder.put("编程开发", 1.0);
        coder.put("数据分析", 0.35);
        coder.put("数理建模", 0.2);
        ROLE_SKILLS.put("编程手", coder);

        Map<String, Double> writer = new HashMap<>();
        writer.put("文案撰写", 1.0);
        writer.put("经管商业", 0.3);
        writer.put("演讲路演", 0.3);
        ROLE_SKILLS.put("文案手", writer);

        Map<String, Double> speaker = new HashMap<>();
        speaker.put("演讲路演", 1.0);
        speaker.put("外文语言", 0.4);
        speaker.put("文案撰写", 0.3);
        ROLE_SKILLS.put("答辩手", speaker);

        Map<String, Double> designer = new HashMap<>();
        designer.put("UI视觉设计", 1.0);
        designer.put("视频多媒体", 0.5);
        designer.put("文案撰写", 0.2);
        ROLE_SKILLS.put("设计手", designer);

        Map<String, Double> analyst = new HashMap<>();
        analyst.put("数据分析", 1.0);
        analyst.put("数理建模", 0.4);
        analyst.put("编程开发", 0.3);
        analyst.put("经管商业", 0.2);
        ROLE_SKILLS.put("数据分析", analyst);

        Map<String, Double> hardware = new HashMap<>();
        hardware.put("工程硬件", 1.0);
        hardware.put("实验科研", 0.6);
        hardware.put("编程开发", 0.3);
        hardware.put("数理建模", 0.2);
        ROLE_SKILLS.put("硬件手", hardware);

        Map<String, Double> thesis = new HashMap<>();
        thesis.put("文案撰写", 1.0);
        thesis.put("实验科研", 0.5);
        thesis.put("数理建模", 0.3);
        ROLE_SKILLS.put("论文写作", thesis);

        ROLE_CORE_SKILL.put("建模手", "数理建模");
        ROLE_CORE_MIN.put("建模手", 0.55);
        ROLE_CORE_SKILL.put("编程手", "编程开发");
        ROLE_CORE_MIN.put("编程手", 0.6);
        ROLE_CORE_SKILL.put("文案手", "文案撰写");
        ROLE_CORE_MIN.put("文案手", 0.5);
        ROLE_CORE_SKILL.put("答辩手", "演讲路演");
        ROLE_CORE_MIN.put("答辩手", 0.5);
        ROLE_CORE_SKILL.put("设计手", "UI视觉设计");
        ROLE_CORE_MIN.put("设计手", 0.5);
        ROLE_CORE_SKILL.put("数据分析", "数据分析");
        ROLE_CORE_MIN.put("数据分析", 0.5);
        ROLE_CORE_SKILL.put("硬件手", "工程硬件");
        ROLE_CORE_MIN.put("硬件手", 0.5);
        ROLE_CORE_SKILL.put("论文写作", "文案撰写");
        ROLE_CORE_MIN.put("论文写作", 0.5);

        Map<String, Double> innovation = new HashMap<>();
        innovation.put("文案撰写", 0.6);
        innovation.put("演讲路演", 0.6);
        innovation.put("经管商业", 0.6);
        innovation.put("数据分析", 0.3);
        CATEGORY_SKILLS.put("创新创业", innovation);

        Map<String, Double> it = new HashMap<>();
        it.put("编程开发", 1.0);
        it.put("数据分析", 0.4);
        it.put("数理建模", 0.2);
        CATEGORY_SKILLS.put("信息技术", it);

        Map<String, Double> mechanical = new HashMap<>();
        mechanical.put("工程硬件", 1.0);
        mechanical.put("实验科研", 0.5);
        mechanical.put("数理建模", 0.2);
        CATEGORY_SKILLS.put("机械工程", mechanical);

        Map<String, Double> business = new HashMap<>();
        business.put("经管商业", 1.0);
        business.put("数据分析", 0.5);
        business.put("文案撰写", 0.5);
        business.put("演讲路演", 0.3);
        CATEGORY_SKILLS.put("经管商科", business);

        Map<String, Double> design = new HashMap<>();
        design.put("UI视觉设计", 1.0);
        design.put("视频多媒体", 0.6);
        design.put("文案撰写", 0.3);
        CATEGORY_SKILLS.put("设计艺术", design);

        Map<String, Double> civil = new HashMap<>();
        civil.put("工程硬件", 0.4);
        civil.put("数理建模", 0.4);
        civil.put("UI视觉设计", 0.3);
        civil.put("实验科研", 0.3);
        CATEGORY_SKILLS.put("建筑土木", civil);

        Map<String, Double> electrical = new HashMap<>();
        electrical.put("工程硬件", 1.0);
        electrical.put("编程开发", 0.5);
        electrical.put("实验科研", 0.4);
        CATEGORY_SKILLS.put("电子电气", electrical);

        Map<String, Double> vocational = new HashMap<>();
        vocational.put("工程硬件", 0.6);
        vocational.put("编程开发", 0.4);
        vocational.put("实验科研", 0.4);
        vocational.put("文案撰写", 0.2);
        CATEGORY_SKILLS.put("高职技能", vocational);

        Map<String, Double> energy = new HashMap<>();
        energy.put("实验科研", 1.0);
        energy.put("数理建模", 0.4);
        CATEGORY_SKILLS.put("能源化工", energy);

        Map<String, Double> science = new HashMap<>();
        science.put("数理建模", 1.0);
        science.put("数据分析", 0.6);
        science.put("编程开发", 0.3);
        CATEGORY_SKILLS.put("数理基础", science);

        Map<String, Double> language = new HashMap<>();
        language.put("外文语言", 1.0);
        language.put("演讲路演", 0.5);
        language.put("文案撰写", 0.4);
        CATEGORY_SKILLS.put("外语人文", language);

        Map<String, Double> medical = new HashMap<>();
        medical.put("实验科研", 1.0);
        medical.put("文案撰写", 0.3);
        CATEGORY_SKILLS.put("医学健康", medical);
    }

    private final TeamMapper teamMapper;
    private final TeamRoleNeedMapper teamRoleNeedMapper;
    private final TeamMemberMapper teamMemberMapper;
    private final TeamRequestMapper teamRequestMapper;
    private final CompetitionMapper competitionMapper;
    private final CompetitionTagMapper competitionTagMapper;
    private final TagMapper tagMapper;
    private final UserTagMapper userTagMapper;
    private final UserMapper userMapper;
    private final AiProfileService aiProfileService;

    public MatchServiceImpl(TeamMapper teamMapper,
                            TeamRoleNeedMapper teamRoleNeedMapper,
                            TeamMemberMapper teamMemberMapper,
                            TeamRequestMapper teamRequestMapper,
                            CompetitionMapper competitionMapper,
                            CompetitionTagMapper competitionTagMapper,
                            TagMapper tagMapper,
                            UserTagMapper userTagMapper,
                            UserMapper userMapper,
                            AiProfileService aiProfileService) {
        this.teamMapper = teamMapper;
        this.teamRoleNeedMapper = teamRoleNeedMapper;
        this.teamMemberMapper = teamMemberMapper;
        this.teamRequestMapper = teamRequestMapper;
        this.competitionMapper = competitionMapper;
        this.competitionTagMapper = competitionTagMapper;
        this.tagMapper = tagMapper;
        this.userTagMapper = userTagMapper;
        this.userMapper = userMapper;
        this.aiProfileService = aiProfileService;
    }

    // ==================== 队员视角：推荐队伍 ====================

    @Override
    public List<MatchTeamVO> matchTeams(Long userId) {
        Map<String, Double> mySkills = mySkillRatios(userId, skillTagNames());
        List<MatchTeamVO> result = scoreTeams(userId, mySkills, null);
        return result.size() > MAX_RESULT ? new ArrayList<>(result.subList(0, MAX_RESULT)) : result;
    }

    // ==================== 队员视角：意向学科 → 竞赛 → 队伍 ====================

    @Override
    public MatchOverviewVO matchCompetitions(Long userId) {
        MatchOverviewVO overview = new MatchOverviewVO();
        Map<Long, Tag> categories = categoryTags();
        Map<String, Double> ruleSkills = mySkillRatios(userId, skillTagNames());
        Set<Long> myIntentions = myIntentionIds(userId, categories.keySet());
        List<String> intentionNames = new ArrayList<>();
        for (Long tagId : myIntentions) {
            Tag tag = categories.get(tagId);
            if (tag != null) {
                intentionNames.add(tag.getName());
            }
        }
        AiProfileService.Profile profile = aiProfileService.analyze(userId, ruleSkills, intentionNames);
        overview.setProfileSource(profile.getSource());
        overview.setProfileSummary(profile.getSummary());
        Map<String, Double> mySkills = profile.getSkillRatios();
        if (mySkills.isEmpty() || myIntentions.isEmpty()) {
            return overview;
        }

        // 意向学科命中的竞赛
        Map<Long, Set<Long>> tagIdsByCompetition = new HashMap<>();
        for (CompetitionTag relation : competitionTagMapper.selectList(new LambdaQueryWrapper<CompetitionTag>()
                .in(CompetitionTag::getTagId, myIntentions))) {
            if (!myIntentions.contains(relation.getTagId())) {
                continue;
            }
            tagIdsByCompetition.computeIfAbsent(relation.getCompetitionId(), key -> new LinkedHashSet<>())
                    .add(relation.getTagId());
        }
        if (tagIdsByCompetition.isEmpty()) {
            return overview;
        }

        Map<Long, Competition> competitions = new HashMap<>();
        for (Competition competition : competitionMapper.selectBatchIds(tagIdsByCompetition.keySet())) {
            if (competition.getStatus() != null && competition.getStatus() == 1) {
                competitions.put(competition.getId(), competition);
            }
        }
        if (competitions.isEmpty()) {
            return overview;
        }

        List<MatchTeamVO> scoredTeams = scoreTeams(userId, mySkills, competitions.keySet());
        Map<Long, List<MatchTeamVO>> teamsByCompetition = new HashMap<>();
        for (MatchTeamVO team : scoredTeams) {
            teamsByCompetition.computeIfAbsent(team.getCompetitionId(), key -> new ArrayList<>()).add(team);
        }

        List<MatchCompetitionVO> result = new ArrayList<>();
        for (Map.Entry<Long, Competition> entry : competitions.entrySet()) {
            List<MatchTeamVO> teams = teamsByCompetition.get(entry.getKey());
            if (teams == null || teams.isEmpty()) {
                continue;
            }
            MatchCompetitionVO vo = new MatchCompetitionVO();
            vo.setCompetitionId(entry.getKey());
            vo.setCompetitionName(entry.getValue().getName());
            List<String> categoryNames = new ArrayList<>();
            for (Long tagId : tagIdsByCompetition.get(entry.getKey())) {
                Tag tag = categories.get(tagId);
                if (tag != null) {
                    categoryNames.add(tag.getName());
                }
            }
            Collections.sort(categoryNames);
            vo.setCategoryNames(categoryNames);
            vo.setTeams(teams.size() > MAX_TEAMS_PER_COMPETITION
                    ? new ArrayList<>(teams.subList(0, MAX_TEAMS_PER_COMPETITION)) : teams);
            result.add(vo);
        }

        result.sort((a, b) -> {
            int byCategory = Integer.compare(
                    b.getCategoryNames() == null ? 0 : b.getCategoryNames().size(),
                    a.getCategoryNames() == null ? 0 : a.getCategoryNames().size());
            if (byCategory != 0) {
                return byCategory;
            }
            int left = a.getTeams().isEmpty() ? 0 : a.getTeams().get(0).getScore();
            int right = b.getTeams().isEmpty() ? 0 : b.getTeams().get(0).getScore();
            int byScore = Integer.compare(right, left);
            if (byScore != 0) {
                return byScore;
            }
            return Long.compare(b.getCompetitionId(), a.getCompetitionId());
        });

        overview.setCompetitions(result.size() > MAX_COMPETITIONS
                ? new ArrayList<>(result.subList(0, MAX_COMPETITIONS)) : result);
        return overview;
    }

    // ==================== 队长视角：为我的队伍推荐队员 ====================

    @Override
    public List<MatchCaptainTeamVO> matchMembers(Long userId) {
        List<Team> myTeams = teamMapper.selectList(new LambdaQueryWrapper<Team>()
                .eq(Team::getLeaderId, userId)
                .eq(Team::getStatus, 1)
                .orderByDesc(Team::getId));
        if (myTeams.isEmpty()) {
            return new ArrayList<>();
        }

        Set<Long> teamIds = new LinkedHashSet<>();
        Set<Long> competitionIds = new LinkedHashSet<>();
        for (Team team : myTeams) {
            teamIds.add(team.getId());
            competitionIds.add(team.getCompetitionId());
        }

        // 已加入成员与待处理申请/邀请
        Map<Long, Set<Long>> memberIdsByTeam = new HashMap<>();
        for (TeamMember member : teamMemberMapper.selectList(new LambdaQueryWrapper<TeamMember>()
                .in(TeamMember::getTeamId, teamIds))) {
            if (member.getStatus() != null && member.getStatus() == 1) {
                memberIdsByTeam.computeIfAbsent(member.getTeamId(), key -> new HashSet<>())
                        .add(member.getUserId());
            }
        }
        Map<Long, Set<Long>> pendingIdsByTeam = new HashMap<>();
        for (TeamRequest request : teamRequestMapper.selectList(new LambdaQueryWrapper<TeamRequest>()
                .in(TeamRequest::getTeamId, teamIds)
                .eq(TeamRequest::getStatus, 0))) {
            Set<Long> pending = pendingIdsByTeam.computeIfAbsent(request.getTeamId(), key -> new HashSet<>());
            if (request.getFromUserId() != null) {
                pending.add(request.getFromUserId());
            }
            if (request.getToUserId() != null) {
                pending.add(request.getToUserId());
            }
        }

        // 招新角色
        Map<Long, List<String>> needRolesByTeam = new HashMap<>();
        Set<Long> roleTagIds = new LinkedHashSet<>();
        for (TeamRoleNeed need : teamRoleNeedMapper.selectList(new LambdaQueryWrapper<TeamRoleNeed>()
                .in(TeamRoleNeed::getTeamId, teamIds))) {
            if (need.getRoleTagId() != null) {
                roleTagIds.add(need.getRoleTagId());
            }
        }
        Map<Long, String> roleNames = new HashMap<>();
        if (!roleTagIds.isEmpty()) {
            for (Tag tag : tagMapper.selectBatchIds(roleTagIds)) {
                roleNames.put(tag.getId(), tag.getName());
            }
        }
        for (TeamRoleNeed need : teamRoleNeedMapper.selectList(new LambdaQueryWrapper<TeamRoleNeed>()
                .in(TeamRoleNeed::getTeamId, teamIds))) {
            String name = roleNames.get(need.getRoleTagId());
            if (name == null) {
                continue;
            }
            List<String> names = needRolesByTeam.computeIfAbsent(need.getTeamId(), key -> new ArrayList<>());
            if (!names.contains(name)) {
                names.add(name);
            }
        }

        // 竞赛与竞赛分类
        Map<Long, Competition> competitions = new HashMap<>();
        if (!competitionIds.isEmpty()) {
            for (Competition competition : competitionMapper.selectBatchIds(competitionIds)) {
                competitions.put(competition.getId(), competition);
            }
        }
        Map<Long, Tag> categories = categoryTags();
        Map<Long, Set<Long>> competitionCategoryIds = new HashMap<>();
        if (!competitionIds.isEmpty() && !categories.isEmpty()) {
            for (CompetitionTag relation : competitionTagMapper.selectList(new LambdaQueryWrapper<CompetitionTag>()
                    .in(CompetitionTag::getCompetitionId, competitionIds))) {
                if (categories.containsKey(relation.getTagId())) {
                    competitionCategoryIds.computeIfAbsent(relation.getCompetitionId(), key -> new HashSet<>())
                            .add(relation.getTagId());
                }
            }
        }

        // 候选人：正常状态的学生，排除自己
        List<User> users = userMapper.selectList(new LambdaQueryWrapper<User>()
                .eq(User::getRole, "STUDENT")
                .eq(User::getStatus, 1)
                .ne(User::getId, userId));
        Map<Long, User> userById = new HashMap<>();
        for (User user : users) {
            userById.put(user.getId(), user);
        }
        Map<Long, Map<String, Double>> skillsByUser = new HashMap<>();
        Map<Long, Set<Long>> intentionsByUser = new HashMap<>();
        if (!users.isEmpty()) {
            Map<Long, String> skillNames = skillTagNames();
            Set<Long> categoryIds = categories.keySet();
            List<Long> userIds = new ArrayList<>(userById.keySet());
            for (UserTag userTag : userTagMapper.selectList(new LambdaQueryWrapper<UserTag>()
                    .in(UserTag::getUserId, userIds))) {
                String skillName = skillNames.get(userTag.getTagId());
                if (skillName != null) {
                    int score = userTag.getProficiency() == null ? 0 : userTag.getProficiency();
                    skillsByUser.computeIfAbsent(userTag.getUserId(), key -> new HashMap<>())
                            .put(skillName, score / SKILL_MAX);
                } else if (categoryIds.contains(userTag.getTagId())) {
                    intentionsByUser.computeIfAbsent(userTag.getUserId(), key -> new HashSet<>())
                            .add(userTag.getTagId());
                }
            }
        }

        List<MatchCaptainTeamVO> result = new ArrayList<>();
        for (Team team : myTeams) {
            List<String> needRoles = needRolesByTeam.getOrDefault(team.getId(), new ArrayList<>());
            Map<String, Double> needVector = buildNeedVector(needRoles);
            Set<Long> members = memberIdsByTeam.getOrDefault(team.getId(), Collections.emptySet());
            Set<Long> pending = pendingIdsByTeam.getOrDefault(team.getId(), Collections.emptySet());
            Set<Long> teamCategoryIds = competitionCategoryIds.getOrDefault(
                    team.getCompetitionId(), Collections.emptySet());

            List<MatchMemberVO> candidates = new ArrayList<>();
            if (!needVector.isEmpty()) {
                for (User candidate : userById.values()) {
                    if (members.contains(candidate.getId()) || pending.contains(candidate.getId())) {
                        continue;
                    }
                    Map<String, Double> skills = skillsByUser.get(candidate.getId());
                    if (skills == null || skills.isEmpty()) {
                        continue;
                    }
                    MatchMemberVO vo = scoreMember(candidate, needRoles, needVector, skills,
                            intentionsByUser.get(candidate.getId()), teamCategoryIds);
                    if (vo != null) {
                        candidates.add(vo);
                    }
                }
            }
            candidates.sort(Comparator.comparing(
                    (MatchMemberVO vo) -> vo.getScore() == null ? 0 : vo.getScore()).reversed());
            if (candidates.size() > MAX_MEMBERS_PER_TEAM) {
                candidates = new ArrayList<>(candidates.subList(0, MAX_MEMBERS_PER_TEAM));
            }

            MatchCaptainTeamVO vo = new MatchCaptainTeamVO();
            vo.setTeamId(team.getId());
            vo.setTeamName(team.getName());
            vo.setCompetitionId(team.getCompetitionId());
            Competition competition = competitions.get(team.getCompetitionId());
            vo.setCompetitionName(competition == null ? null : competition.getName());
            vo.setMemberCount(team.getMemberCount());
            vo.setMemberLimit(team.getMemberLimit());
            vo.setNeedRoles(needRoles);
            vo.setCandidates(candidates);
            result.add(vo);
        }
        return result;
    }

    // ==================== 队伍评分 ====================

    private List<MatchTeamVO> scoreTeams(Long userId, Map<String, Double> mySkills,
                                         Set<Long> restrictCompetitionIds) {
        List<MatchTeamVO> empty = new ArrayList<>();
        if (mySkills.isEmpty()) {
            return empty;
        }

        // 已加入 / 已申请的队伍不推荐
        Set<Long> excluded = new HashSet<>();
        for (TeamMember member : teamMemberMapper.selectList(new LambdaQueryWrapper<TeamMember>()
                .eq(TeamMember::getUserId, userId)
                .eq(TeamMember::getStatus, 1))) {
            excluded.add(member.getTeamId());
        }
        for (TeamRequest request : teamRequestMapper.selectList(new LambdaQueryWrapper<TeamRequest>()
                .eq(TeamRequest::getFromUserId, userId)
                .eq(TeamRequest::getType, "APPLY")
                .eq(TeamRequest::getStatus, 0))) {
            excluded.add(request.getTeamId());
        }

        List<Team> teams = teamMapper.selectList(new LambdaQueryWrapper<Team>()
                .eq(Team::getStatus, 1)
                .orderByDesc(Team::getId));
        List<Team> candidates = new ArrayList<>();
        for (Team team : teams) {
            if (excluded.contains(team.getId()) || userId.equals(team.getLeaderId())) {
                continue;
            }
            if (restrictCompetitionIds != null && !restrictCompetitionIds.contains(team.getCompetitionId())) {
                continue;
            }
            candidates.add(team);
        }
        if (candidates.isEmpty()) {
            return empty;
        }

        Set<Long> teamIds = new LinkedHashSet<>();
        Set<Long> competitionIds = new LinkedHashSet<>();
        Set<Long> leaderIds = new LinkedHashSet<>();
        for (Team team : candidates) {
            teamIds.add(team.getId());
            competitionIds.add(team.getCompetitionId());
            leaderIds.add(team.getLeaderId());
        }

        Map<Long, List<Long>> needsByTeam = new HashMap<>();
        Map<Long, Tag> roleTags = new HashMap<>();
        for (TeamRoleNeed need : teamRoleNeedMapper.selectList(new LambdaQueryWrapper<TeamRoleNeed>()
                .in(TeamRoleNeed::getTeamId, teamIds))) {
            if (need.getRoleTagId() != null) {
                needsByTeam.computeIfAbsent(need.getTeamId(), key -> new ArrayList<>()).add(need.getRoleTagId());
                roleTags.computeIfAbsent(need.getRoleTagId(), id -> tagMapper.selectById(id));
            }
        }
        Map<Long, String> roleNames = new HashMap<>();
        for (Tag tag : roleTags.values()) {
            if (tag != null) {
                roleNames.put(tag.getId(), tag.getName());
            }
        }

        Map<Long, Competition> competitions = new HashMap<>();
        for (Competition competition : competitionMapper.selectBatchIds(competitionIds)) {
            competitions.put(competition.getId(), competition);
        }
        Map<Long, User> leaders = new HashMap<>();
        for (User leader : userMapper.selectBatchIds(leaderIds)) {
            leaders.put(leader.getId(), leader);
        }

        Map<Long, Tag> categories = categoryTags();
        Map<Long, List<String>> categoryNamesByCompetition = new HashMap<>();
        for (CompetitionTag relation : competitionTagMapper.selectList(new LambdaQueryWrapper<CompetitionTag>()
                .in(CompetitionTag::getCompetitionId, competitionIds))) {
            Tag tag = categories.get(relation.getTagId());
            if (tag != null) {
                categoryNamesByCompetition
                        .computeIfAbsent(relation.getCompetitionId(), key -> new ArrayList<>())
                        .add(tag.getName());
            }
        }

        Set<Long> myIntentions = myIntentionIds(userId, categories.keySet());
        Set<Long> myCategoryCompetitions = new HashSet<>();
        if (!myIntentions.isEmpty()) {
            for (CompetitionTag relation : competitionTagMapper.selectList(new LambdaQueryWrapper<CompetitionTag>()
                    .in(CompetitionTag::getTagId, myIntentions))) {
                if (myIntentions.contains(relation.getTagId())) {
                    myCategoryCompetitions.add(relation.getCompetitionId());
                }
            }
        }

        LocalDateTime now = LocalDateTime.now();
        List<MatchTeamVO> result = new ArrayList<>();
        for (Team team : candidates) {
            if (team.getRecruitDeadline() != null && team.getRecruitDeadline().isBefore(now)) {
                continue;
            }
            List<String> needRoleNames = new ArrayList<>();
            for (Long roleId : needsByTeam.getOrDefault(team.getId(), new ArrayList<>())) {
                String name = roleNames.get(roleId);
                if (name != null && !needRoleNames.contains(name)) {
                    needRoleNames.add(name);
                }
            }
            if (needRoleNames.isEmpty()) {
                continue;
            }

            Map<String, Double> needVector = buildNeedVector(needRoleNames);
            if (needVector.isEmpty()) {
                continue;
            }

            List<String> qualifiedRoles = new ArrayList<>();
            for (String roleName : needRoleNames) {
                if (roleQualified(roleName, mySkills)) {
                    qualifiedRoles.add(roleName);
                }
            }

            double numerator = 0;
            double denominator = 0;
            for (Map.Entry<String, Double> entry : needVector.entrySet()) {
                denominator += entry.getValue();
                Double mine = mySkills.get(entry.getKey());
                if (mine != null) {
                    numerator += entry.getValue() * mine;
                }
            }
            double roleFit = denominator == 0 ? 0 : numerator / denominator;

            List<String> matchedRoles = new ArrayList<>();
            double bestRoleFit = 0;
            for (String roleName : needRoleNames) {
                Map<String, Double> affinities = ROLE_SKILLS.get(roleName);
                if (affinities == null) {
                    continue;
                }
                double roleScore = fitScore(affinities, mySkills);
                if (roleScore > bestRoleFit) {
                    bestRoleFit = roleScore;
                }
                if (qualifiedRoles.contains(roleName) && roleScore >= 0.5) {
                    matchedRoles.add(roleName);
                }
            }

            double categoryFit = categoryFit(
                    categoryNamesByCompetition.get(team.getCompetitionId()), mySkills);
            // 核心角色不匹配时，只要竞赛方向与技能相关仍可作为补充成员
            if (qualifiedRoles.isEmpty() && categoryFit < 0.5) {
                continue;
            }
            boolean intentionHit = myCategoryCompetitions.contains(team.getCompetitionId());
            if (!myIntentions.isEmpty() && !intentionHit && categoryFit < 0.6) {
                continue;
            }
            int score = (int) Math.round(
                    bestRoleFit * 60 + categoryFit * 25 + roleFit * 10 + (intentionHit ? 5 : 0));
            score = Math.min(99, score);
            if (score < 40) {
                continue;
            }

            Competition competition = competitions.get(team.getCompetitionId());
            User leader = leaders.get(team.getLeaderId());

            MatchTeamVO vo = new MatchTeamVO();
            vo.setTeamId(team.getId());
            vo.setTeamName(team.getName());
            vo.setCompetitionId(team.getCompetitionId());
            vo.setCompetitionName(competition == null ? null : competition.getName());
            vo.setLeaderId(team.getLeaderId());
            vo.setLeaderName(leader == null ? null
                    : (leader.getRealName() == null || leader.getRealName().isEmpty()
                    ? leader.getUsername() : leader.getRealName()));
            vo.setMemberCount(team.getMemberCount());
            vo.setMemberLimit(team.getMemberLimit());
            vo.setRecruitDeadline(team.getRecruitDeadline());
            vo.setNeedRoles(needRoleNames);
            vo.setMatchedRoles(matchedRoles);
            vo.setMatchedSkills(topMatchedSkills(needVector, mySkills));
            vo.setScore(score);
            vo.setReason(matchedRoles.isEmpty() && categoryFit >= 0.5
                    ? "竞赛方向与你的技能较匹配，可作为补充成员"
                    : reasonOf(matchedRoles, bestRoleFit));
            result.add(vo);
        }

        result.sort((a, b) -> {
            int byScore = Integer.compare(
                    b.getScore() == null ? 0 : b.getScore(),
                    a.getScore() == null ? 0 : a.getScore());
            if (byScore != 0) {
                return byScore;
            }
            LocalDateTime left = a.getRecruitDeadline();
            LocalDateTime right = b.getRecruitDeadline();
            if (left == null && right == null) {
                return 0;
            }
            if (left == null) {
                return 1;
            }
            if (right == null) {
                return -1;
            }
            return left.compareTo(right);
        });
        return result;
    }

    // ==================== 队员评分 ====================

    private MatchMemberVO scoreMember(User candidate,
                                      List<String> needRoles,
                                      Map<String, Double> needVector,
                                      Map<String, Double> skills,
                                      Set<Long> candidateIntentions,
                                      Set<Long> competitionCategoryIds) {
        double numerator = 0;
        double denominator = 0;
        for (Map.Entry<String, Double> entry : needVector.entrySet()) {
            denominator += entry.getValue();
            Double mine = skills.get(entry.getKey());
            if (mine != null) {
                numerator += entry.getValue() * mine;
            }
        }
        double roleFit = denominator == 0 ? 0 : numerator / denominator;

        List<String> qualifiedRoles = new ArrayList<>();
        for (String roleName : needRoles) {
            if (roleQualified(roleName, skills)) {
                qualifiedRoles.add(roleName);
            }
        }
        if (qualifiedRoles.isEmpty()) {
            return null;
        }

        List<String> matchedRoles = new ArrayList<>();
        double bestRoleFit = 0;
        for (String roleName : qualifiedRoles) {
            Map<String, Double> affinities = ROLE_SKILLS.get(roleName);
            if (affinities == null) {
                continue;
            }
            double roleScore = fitScore(affinities, skills);
            if (roleScore > bestRoleFit) {
                bestRoleFit = roleScore;
            }
            if (roleScore >= 0.5) {
                matchedRoles.add(roleName);
            }
        }

        boolean intentionHit = candidateIntentions != null && !competitionCategoryIds.isEmpty()
                && !Collections.disjoint(candidateIntentions, competitionCategoryIds);
        int score = (int) Math.round(bestRoleFit * 90 + roleFit * 10 + (intentionHit ? 5 : 0));
        score = Math.min(99, score);
        if (score < 50) {
            return null;
        }

        MatchMemberVO vo = new MatchMemberVO();
        vo.setUserId(candidate.getId());
        vo.setName(candidate.getRealName() == null || candidate.getRealName().isEmpty()
                ? candidate.getUsername() : candidate.getRealName());
        vo.setMajor(candidate.getMajor());
        vo.setGrade(candidate.getGrade());
        vo.setScore(score);
        vo.setMatchedRoles(matchedRoles);
        vo.setMatchedSkills(topMatchedSkills(needVector, skills));
        vo.setReason(reasonOf(matchedRoles, bestRoleFit));
        return vo;
    }

    // ==================== 公共工具 ====================

    private Map<Long, String> skillTagNames() {
        Map<Long, String> names = new HashMap<>();
        for (Tag tag : tagMapper.selectList(new LambdaQueryWrapper<Tag>()
                .eq(Tag::getType, TagType.SKILL.name())
                .eq(Tag::getStatus, 1))) {
            names.put(tag.getId(), tag.getName());
        }
        return names;
    }

    private Map<Long, Tag> categoryTags() {
        Map<Long, Tag> tags = new HashMap<>();
        for (Tag tag : tagMapper.selectList(new LambdaQueryWrapper<Tag>()
                .eq(Tag::getType, TagType.CATEGORY.name())
                .eq(Tag::getStatus, 1))) {
            tags.put(tag.getId(), tag);
        }
        return tags;
    }

    private Map<String, Double> mySkillRatios(Long userId, Map<Long, String> skillNames) {
        Map<String, Double> mySkills = new HashMap<>();
        for (UserTag userTag : userTagMapper.selectList(new LambdaQueryWrapper<UserTag>()
                .eq(UserTag::getUserId, userId))) {
            String name = skillNames.get(userTag.getTagId());
            if (name != null) {
                int score = userTag.getProficiency() == null ? 0 : userTag.getProficiency();
                mySkills.put(name, score / SKILL_MAX);
            }
        }
        return mySkills;
    }

    private Set<Long> myIntentionIds(Long userId, Set<Long> categoryTagIds) {
        Set<Long> intentions = new HashSet<>();
        for (UserTag userTag : userTagMapper.selectList(new LambdaQueryWrapper<UserTag>()
                .eq(UserTag::getUserId, userId))) {
            if (categoryTagIds.contains(userTag.getTagId())) {
                intentions.add(userTag.getTagId());
            }
        }
        return intentions;
    }

    private Map<String, Double> buildNeedVector(List<String> needRoles) {
        Map<String, Double> vector = new HashMap<>();
        for (String roleName : needRoles) {
            Map<String, Double> affinities = ROLE_SKILLS.get(roleName);
            if (affinities == null) {
                continue;
            }
            for (Map.Entry<String, Double> affinity : affinities.entrySet()) {
                vector.merge(affinity.getKey(), affinity.getValue(), Math::max);
            }
        }
        return vector;
    }

    private double categoryFit(List<String> categoryNames, Map<String, Double> skills) {
        if (categoryNames == null || categoryNames.isEmpty()) {
            return 0;
        }
        double best = 0;
        for (String name : categoryNames) {
            Map<String, Double> affinities = CATEGORY_SKILLS.get(name);
            if (affinities != null) {
                best = Math.max(best, fitScore(affinities, skills));
            }
        }
        return best;
    }

    /**
     * 角色核心技能门槛：避免仅凭次要技能被推荐到不相关角色
     */
    private boolean roleQualified(String roleName, Map<String, Double> skills) {
        if ("论文写作".equals(roleName)) {
            return skillAtLeast(skills, "文案撰写", 0.5) || skillAtLeast(skills, "数理建模", 0.7);
        }
        if ("设计手".equals(roleName)) {
            return skillAtLeast(skills, "UI视觉设计", 0.5) || skillAtLeast(skills, "视频多媒体", 0.6);
        }
        String core = ROLE_CORE_SKILL.get(roleName);
        if (core == null) {
            return false;
        }
        return skillAtLeast(skills, core, ROLE_CORE_MIN.getOrDefault(roleName, 0.5));
    }

    private boolean skillAtLeast(Map<String, Double> skills, String name, double min) {
        Double value = skills.get(name);
        return value != null && value >= min;
    }

    private double fitScore(Map<String, Double> affinities, Map<String, Double> skills) {
        double sum = 0;
        double total = 0;
        for (Map.Entry<String, Double> affinity : affinities.entrySet()) {
            total += affinity.getValue();
            Double mine = skills.get(affinity.getKey());
            if (mine != null) {
                sum += affinity.getValue() * mine;
            }
        }
        return total == 0 ? 0 : sum / total;
    }

    private List<String> topMatchedSkills(Map<String, Double> needVector, Map<String, Double> skills) {
        List<String> ordered = new ArrayList<>();
        for (String name : needVector.keySet()) {
            if (skills.containsKey(name)) {
                ordered.add(name);
            }
        }
        ordered.sort(Comparator.comparingDouble(
                (String name) -> skills.getOrDefault(name, 0.0)).reversed());
        List<String> matched = new ArrayList<>();
        for (String name : ordered) {
            if (matched.size() >= 3) {
                break;
            }
            matched.add(name + " · " + levelLabel(skills.get(name)));
        }
        return matched;
    }

    private String reasonOf(List<String> matchedRoles, double bestRoleFit) {
        if (!matchedRoles.isEmpty()) {
            return "可胜任 " + String.join("、", matchedRoles);
        }
        if (bestRoleFit >= 0.35) {
            return "技能与需求部分互补";
        }
        return "可作为补充成员";
    }

    private String levelLabel(double ratio) {
        if (ratio >= 0.95) {
            return "精通";
        }
        if (ratio >= 0.7) {
            return "熟练";
        }
        if (ratio >= 0.4) {
            return "了解";
        }
        return "入门";
    }
}
