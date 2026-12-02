package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cscats.common.BusinessException;
import com.cscats.common.PageResult;
import com.cscats.common.ResultCode;
import com.cscats.dto.AdminTeamQuery;
import com.cscats.entity.Competition;
import com.cscats.entity.Tag;
import com.cscats.entity.Team;
import com.cscats.entity.TeamMember;
import com.cscats.entity.TeamRequest;
import com.cscats.entity.TeamRoleNeed;
import com.cscats.entity.User;
import com.cscats.mapper.CompetitionMapper;
import com.cscats.mapper.TagMapper;
import com.cscats.mapper.TeamMapper;
import com.cscats.mapper.TeamMemberMapper;
import com.cscats.mapper.TeamRequestMapper;
import com.cscats.mapper.TeamRoleNeedMapper;
import com.cscats.mapper.UserMapper;
import com.cscats.service.AdminTeamService;
import com.cscats.service.NotificationService;
import com.cscats.vo.AdminTeamVO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 管理端队伍实现
 */
@Service
public class AdminTeamServiceImpl implements AdminTeamService {

    private final TeamMapper teamMapper;
    private final TeamMemberMapper teamMemberMapper;
    private final TeamRoleNeedMapper teamRoleNeedMapper;
    private final TeamRequestMapper teamRequestMapper;
    private final CompetitionMapper competitionMapper;
    private final TagMapper tagMapper;
    private final UserMapper userMapper;
    private final NotificationService notificationService;

    public AdminTeamServiceImpl(TeamMapper teamMapper,
                                TeamMemberMapper teamMemberMapper,
                                TeamRoleNeedMapper teamRoleNeedMapper,
                                TeamRequestMapper teamRequestMapper,
                                CompetitionMapper competitionMapper,
                                TagMapper tagMapper,
                                UserMapper userMapper,
                                NotificationService notificationService) {
        this.teamMapper = teamMapper;
        this.teamMemberMapper = teamMemberMapper;
        this.teamRoleNeedMapper = teamRoleNeedMapper;
        this.teamRequestMapper = teamRequestMapper;
        this.competitionMapper = competitionMapper;
        this.tagMapper = tagMapper;
        this.userMapper = userMapper;
        this.notificationService = notificationService;
    }

    @Override
    public PageResult<AdminTeamVO> page(AdminTeamQuery query) {
        long pageNo = query.getPage() < 1 ? 1 : query.getPage();
        long pageSize = query.getSize() < 1 ? 10 : Math.min(query.getSize(), 100);

        LambdaQueryWrapper<Team> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(query.getKeyword())) {
            String keyword = query.getKeyword().trim();
            wrapper.and(w -> w.like(Team::getName, keyword).or().like(Team::getIntro, keyword));
        }
        if (query.getStatus() != null) {
            wrapper.eq(Team::getStatus, query.getStatus());
        }
        wrapper.orderByDesc(Team::getId);

        Page<Team> page = teamMapper.selectPage(new Page<>(pageNo, pageSize), wrapper);
        List<Team> records = page.getRecords();

        PageResult<AdminTeamVO> result = new PageResult<>();
        result.setTotal(page.getTotal());
        result.setPage(page.getCurrent());
        result.setSize(page.getSize());

        List<AdminTeamVO> items = new ArrayList<>(records.size());
        if (records.isEmpty()) {
            result.setRecords(items);
            return result;
        }

        Set<Long> competitionIds = new LinkedHashSet<>();
        Set<Long> leaderIds = new LinkedHashSet<>();
        Set<Long> teamIds = new LinkedHashSet<>();
        for (Team team : records) {
            teamIds.add(team.getId());
            if (team.getCompetitionId() != null) {
                competitionIds.add(team.getCompetitionId());
            }
            if (team.getLeaderId() != null) {
                leaderIds.add(team.getLeaderId());
            }
        }

        Map<Long, String> competitionNames = new HashMap<>();
        if (!competitionIds.isEmpty()) {
            for (Competition competition : competitionMapper.selectBatchIds(competitionIds)) {
                competitionNames.put(competition.getId(), competition.getName());
            }
        }
        Map<Long, String> leaderNames = new HashMap<>();
        if (!leaderIds.isEmpty()) {
            for (User leader : userMapper.selectBatchIds(leaderIds)) {
                leaderNames.put(leader.getId(), displayName(leader));
            }
        }

        Map<Long, List<String>> roleNames = new HashMap<>();
        if (!teamIds.isEmpty()) {
            Set<Long> roleTagIds = new HashSet<>();
            List<TeamRoleNeed> needs = teamRoleNeedMapper.selectList(
                    new LambdaQueryWrapper<TeamRoleNeed>().in(TeamRoleNeed::getTeamId, teamIds));
            for (TeamRoleNeed need : needs) {
                if (need.getRoleTagId() != null) {
                    roleTagIds.add(need.getRoleTagId());
                }
            }
            Map<Long, String> tagNames = new HashMap<>();
            if (!roleTagIds.isEmpty()) {
                for (Tag tag : tagMapper.selectBatchIds(roleTagIds)) {
                    tagNames.put(tag.getId(), tag.getName());
                }
            }
            for (TeamRoleNeed need : needs) {
                String name = tagNames.get(need.getRoleTagId());
                if (name != null) {
                    roleNames.computeIfAbsent(need.getTeamId(), key -> new ArrayList<>()).add(name);
                }
            }
        }

        for (Team team : records) {
            AdminTeamVO vo = new AdminTeamVO();
            vo.setId(team.getId());
            vo.setName(team.getName());
            vo.setCompetitionId(team.getCompetitionId());
            vo.setCompetitionName(competitionNames.get(team.getCompetitionId()));
            vo.setLeaderName(leaderNames.get(team.getLeaderId()));
            vo.setMemberCount(team.getMemberCount());
            vo.setMemberLimit(team.getMemberLimit());
            vo.setStatus(team.getStatus());
            vo.setStatusLabel(statusLabel(team.getStatus()));
            vo.setRecruitDeadline(team.getRecruitDeadline());
            vo.setCreatedAt(team.getCreatedAt());
            List<String> names = roleNames.get(team.getId());
            vo.setRoleNames(names == null ? null : String.join("、", names));
            items.add(vo);
        }
        result.setRecords(items);
        return result;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void dissolve(Long id) {
        Team team = id == null ? null : teamMapper.selectById(id);
        if (team == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "队伍不存在");
        }
        if (team.getStatus() != null && (team.getStatus() == 4 || team.getStatus() == 5)) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该队伍已解散或已结束");
        }

        LocalDateTime now = LocalDateTime.now();
        UpdateWrapper<Team> update = new UpdateWrapper<>();
        update.eq("id", id).set("status", 4).set("updated_at", now);
        teamMapper.update(null, update);

        for (TeamRequest pending : teamRequestMapper.selectList(new LambdaQueryWrapper<TeamRequest>()
                .eq(TeamRequest::getTeamId, id)
                .eq(TeamRequest::getStatus, 0))) {
            UpdateWrapper<TeamRequest> requestUpdate = new UpdateWrapper<>();
            requestUpdate.eq("id", pending.getId())
                    .set("status", 4)
                    .set("handle_remark", "队伍已被管理员解散")
                    .set("handled_at", now)
                    .set("updated_at", now);
            teamRequestMapper.update(null, requestUpdate);
        }

        Set<Long> memberIds = new LinkedHashSet<>();
        if (team.getLeaderId() != null) {
            memberIds.add(team.getLeaderId());
        }
        for (TeamMember member : teamMemberMapper.selectList(new LambdaQueryWrapper<TeamMember>()
                .eq(TeamMember::getTeamId, id)
                .eq(TeamMember::getStatus, 1))) {
            memberIds.add(member.getUserId());
        }
        for (Long userId : memberIds) {
            notificationService.push(userId, "SYSTEM", "队伍已被解散",
                    "你所在的队伍「" + team.getName() + "」已被管理员解散，可重新组队或申请其他队伍。",
                    "/teams", id);
        }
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
}
