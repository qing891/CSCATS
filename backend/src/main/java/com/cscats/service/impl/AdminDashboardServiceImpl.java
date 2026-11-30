package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cscats.entity.Competition;
import com.cscats.entity.CompetitionTag;
import com.cscats.entity.Tag;
import com.cscats.entity.Team;
import com.cscats.entity.TeamRequest;
import com.cscats.entity.User;
import com.cscats.enums.TagType;
import com.cscats.mapper.CompetitionMapper;
import com.cscats.mapper.CompetitionTagMapper;
import com.cscats.mapper.TagMapper;
import com.cscats.mapper.TeamMapper;
import com.cscats.mapper.TeamRequestMapper;
import com.cscats.mapper.UserMapper;
import com.cscats.service.AdminDashboardService;
import com.cscats.vo.AdminDashboardVO;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 管理端仪表盘统计服务实现
 */
@Service
public class AdminDashboardServiceImpl implements AdminDashboardService {

    private static final int TREND_DAYS = 7;
    private static final int CATEGORY_LIMIT = 6;

    private final UserMapper userMapper;
    private final CompetitionMapper competitionMapper;
    private final CompetitionTagMapper competitionTagMapper;
    private final TagMapper tagMapper;
    private final TeamMapper teamMapper;
    private final TeamRequestMapper teamRequestMapper;

    public AdminDashboardServiceImpl(UserMapper userMapper,
                                     CompetitionMapper competitionMapper,
                                     CompetitionTagMapper competitionTagMapper,
                                     TagMapper tagMapper,
                                     TeamMapper teamMapper,
                                     TeamRequestMapper teamRequestMapper) {
        this.userMapper = userMapper;
        this.competitionMapper = competitionMapper;
        this.competitionTagMapper = competitionTagMapper;
        this.tagMapper = tagMapper;
        this.teamMapper = teamMapper;
        this.teamRequestMapper = teamRequestMapper;
    }

    @Override
    public AdminDashboardVO overview() {
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime weekAgo = now.minusDays(7);
        LocalDate trendStart = LocalDate.now().minusDays(TREND_DAYS - 1);

        AdminDashboardVO vo = new AdminDashboardVO();
        vo.setUserCount(userMapper.selectCount(null));
        vo.setCompetitionCount(competitionMapper.selectCount(null));
        vo.setOnShelfCount(competitionMapper.selectCount(new LambdaQueryWrapper<Competition>()
                .eq(Competition::getStatus, 1)));
        vo.setTeamCount(teamMapper.selectCount(null));
        vo.setRecruitingTeamCount(teamMapper.selectCount(new LambdaQueryWrapper<Team>()
                .eq(Team::getStatus, 1)));
        vo.setRequestCount(teamRequestMapper.selectCount(null));
        vo.setPendingRequestCount(teamRequestMapper.selectCount(new LambdaQueryWrapper<TeamRequest>()
                .eq(TeamRequest::getStatus, 0)));

        vo.setWeeklyNewUsers(userMapper.selectCount(new LambdaQueryWrapper<User>()
                .ge(User::getCreatedAt, weekAgo)));
        vo.setWeeklyNewCompetitions(competitionMapper.selectCount(new LambdaQueryWrapper<Competition>()
                .ge(Competition::getCreatedAt, weekAgo)));
        vo.setWeeklyNewTeams(teamMapper.selectCount(new LambdaQueryWrapper<Team>()
                .ge(Team::getCreatedAt, weekAgo)));
        vo.setWeeklyNewRequests(teamRequestMapper.selectCount(new LambdaQueryWrapper<TeamRequest>()
                .ge(TeamRequest::getCreatedAt, weekAgo)));

        vo.setUserTrend(buildTrend(loadUserTimes(trendStart), trendStart));
        vo.setCompetitionTrend(buildTrend(loadCompetitionTimes(trendStart), trendStart));
        vo.setTeamTrend(buildTrend(loadTeamTimes(trendStart), trendStart));
        vo.setRequestTrend(buildTrend(loadRequestTimes(trendStart), trendStart));

        vo.setMissingSignupCount(competitionMapper.selectCount(new LambdaQueryWrapper<Competition>()
                .eq(Competition::getStatus, 1)
                .isNull(Competition::getSignupEnd)));

        LambdaQueryWrapper<Competition> warningWrapper = new LambdaQueryWrapper<Competition>()
                .eq(Competition::getStatus, 1)
                .isNotNull(Competition::getSignupEnd)
                .gt(Competition::getSignupEnd, now)
                .le(Competition::getSignupEnd, now.plusDays(3));
        vo.setWarningCount(competitionMapper.selectCount(warningWrapper));

        List<Competition> warnings = competitionMapper.selectList(new LambdaQueryWrapper<Competition>()
                .eq(Competition::getStatus, 1)
                .isNotNull(Competition::getSignupEnd)
                .gt(Competition::getSignupEnd, now)
                .le(Competition::getSignupEnd, now.plusDays(3))
                .orderByAsc(Competition::getSignupEnd)
                .last("LIMIT 4"));
        vo.setWarnings(toWarningItems(warnings, now.toLocalDate()));

        vo.setCategories(loadCategories());
        return vo;
    }

    private List<LocalDateTime> loadUserTimes(LocalDate start) {
        List<LocalDateTime> times = new ArrayList<>();
        for (User user : userMapper.selectList(new LambdaQueryWrapper<User>()
                .select(User::getCreatedAt)
                .ge(User::getCreatedAt, start.atStartOfDay()))) {
            times.add(user.getCreatedAt());
        }
        return times;
    }

    private List<LocalDateTime> loadCompetitionTimes(LocalDate start) {
        List<LocalDateTime> times = new ArrayList<>();
        for (Competition competition : competitionMapper.selectList(new LambdaQueryWrapper<Competition>()
                .select(Competition::getCreatedAt)
                .ge(Competition::getCreatedAt, start.atStartOfDay()))) {
            times.add(competition.getCreatedAt());
        }
        return times;
    }

    private List<LocalDateTime> loadTeamTimes(LocalDate start) {
        List<LocalDateTime> times = new ArrayList<>();
        for (Team team : teamMapper.selectList(new LambdaQueryWrapper<Team>()
                .select(Team::getCreatedAt)
                .ge(Team::getCreatedAt, start.atStartOfDay()))) {
            times.add(team.getCreatedAt());
        }
        return times;
    }

    private List<LocalDateTime> loadRequestTimes(LocalDate start) {
        List<LocalDateTime> times = new ArrayList<>();
        for (TeamRequest request : teamRequestMapper.selectList(new LambdaQueryWrapper<TeamRequest>()
                .select(TeamRequest::getCreatedAt)
                .ge(TeamRequest::getCreatedAt, start.atStartOfDay()))) {
            times.add(request.getCreatedAt());
        }
        return times;
    }

    private List<Long> buildTrend(List<LocalDateTime> times, LocalDate start) {
        List<Long> trend = new ArrayList<>(Collections.nCopies(TREND_DAYS, 0L));
        for (LocalDateTime time : times) {
            if (time == null) {
                continue;
            }
            long index = ChronoUnit.DAYS.between(start, time.toLocalDate());
            if (index >= 0 && index < TREND_DAYS) {
                trend.set((int) index, trend.get((int) index) + 1);
            }
        }
        return trend;
    }

    private List<AdminDashboardVO.WarningItem> toWarningItems(List<Competition> competitions,
                                                             LocalDate today) {
        List<AdminDashboardVO.WarningItem> items = new ArrayList<>(competitions.size());
        for (Competition competition : competitions) {
            AdminDashboardVO.WarningItem item = new AdminDashboardVO.WarningItem();
            item.setId(competition.getId());
            item.setName(competition.getName());
            item.setSignupEnd(competition.getSignupEnd());
            long daysLeft = ChronoUnit.DAYS.between(today, competition.getSignupEnd().toLocalDate());
            item.setDaysLeft(Math.max(daysLeft, 0));
            items.add(item);
        }
        return items;
    }

    private List<AdminDashboardVO.CategoryStat> loadCategories() {
        List<Competition> competitions = competitionMapper.selectList(new LambdaQueryWrapper<Competition>()
                .select(Competition::getId)
                .eq(Competition::getStatus, 1));
        if (competitions.isEmpty()) {
            return new ArrayList<>();
        }
        Set<Long> competitionIds = new HashSet<>();
        for (Competition competition : competitions) {
            competitionIds.add(competition.getId());
        }

        List<Tag> categoryTags = tagMapper.selectList(new LambdaQueryWrapper<Tag>()
                .eq(Tag::getType, TagType.CATEGORY.name())
                .eq(Tag::getStatus, 1));
        Map<Long, Tag> tagMap = new HashMap<>();
        for (Tag tag : categoryTags) {
            tagMap.put(tag.getId(), tag);
        }

        Map<Long, Long> counts = new HashMap<>();
        List<CompetitionTag> relations = competitionTagMapper.selectList(
                new LambdaQueryWrapper<CompetitionTag>()
                        .in(CompetitionTag::getCompetitionId, competitionIds));
        for (CompetitionTag relation : relations) {
            if (tagMap.containsKey(relation.getTagId())) {
                counts.merge(relation.getTagId(), 1L, Long::sum);
            }
        }

        List<AdminDashboardVO.CategoryStat> categories = new ArrayList<>();
        for (Tag tag : categoryTags) {
            long count = counts.getOrDefault(tag.getId(), 0L);
            if (count == 0) {
                continue;
            }
            AdminDashboardVO.CategoryStat stat = new AdminDashboardVO.CategoryStat();
            stat.setName(tag.getName());
            stat.setCount(count);
            categories.add(stat);
        }
        categories.sort(Comparator.comparingLong(AdminDashboardVO.CategoryStat::getCount)
                .reversed()
                .thenComparing(AdminDashboardVO.CategoryStat::getName));
        return categories.size() > CATEGORY_LIMIT
                ? new ArrayList<>(categories.subList(0, CATEGORY_LIMIT))
                : categories;
    }
}
