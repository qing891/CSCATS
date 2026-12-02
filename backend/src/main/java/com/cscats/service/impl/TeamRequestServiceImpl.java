package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.cscats.common.BusinessException;
import com.cscats.common.ResultCode;
import com.cscats.dto.TeamApplyRequest;
import com.cscats.dto.TeamRequestHandleRequest;
import com.cscats.entity.Competition;
import com.cscats.entity.Team;
import com.cscats.entity.TeamMember;
import com.cscats.entity.TeamRequest;
import com.cscats.entity.User;
import com.cscats.mapper.CompetitionMapper;
import com.cscats.mapper.TeamMapper;
import com.cscats.mapper.TeamMemberMapper;
import com.cscats.mapper.TeamRequestMapper;
import com.cscats.mapper.UserMapper;
import com.cscats.service.NotificationService;
import com.cscats.service.TeamRequestService;
import com.cscats.vo.TeamRequestVO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 组队申请与审批实现
 */
@Service
public class TeamRequestServiceImpl implements TeamRequestService {

    private static final String TYPE_APPLY = "APPLY";
    private static final List<Integer> ACTIVE_TEAM_STATUS = Arrays.asList(1, 2, 3);

    private final TeamRequestMapper teamRequestMapper;
    private final TeamMapper teamMapper;
    private final TeamMemberMapper teamMemberMapper;
    private final CompetitionMapper competitionMapper;
    private final UserMapper userMapper;
    private final NotificationService notificationService;

    public TeamRequestServiceImpl(TeamRequestMapper teamRequestMapper,
                                  TeamMapper teamMapper,
                                  TeamMemberMapper teamMemberMapper,
                                  CompetitionMapper competitionMapper,
                                  UserMapper userMapper,
                                  NotificationService notificationService) {
        this.teamRequestMapper = teamRequestMapper;
        this.teamMapper = teamMapper;
        this.teamMemberMapper = teamMemberMapper;
        this.competitionMapper = competitionMapper;
        this.userMapper = userMapper;
        this.notificationService = notificationService;
    }

    @Override
    public Long apply(Long userId, TeamApplyRequest request) {
        Team team = requireTeam(request.getTeamId());
        if (team.getStatus() == null || team.getStatus() != 1) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该队伍当前不在招募中");
        }
        if (team.getLeaderId() != null && team.getLeaderId().equals(userId)) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "你是队长，无需申请加入");
        }
        if (inTeam(userId, team.getCompetitionId())) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "你已在同一竞赛的队伍中");
        }
        Long pending = teamRequestMapper.selectCount(new LambdaQueryWrapper<TeamRequest>()
                .eq(TeamRequest::getTeamId, team.getId())
                .eq(TeamRequest::getFromUserId, userId)
                .eq(TeamRequest::getType, TYPE_APPLY)
                .in(TeamRequest::getStatus, Arrays.asList(0, 1)));
        if (pending != null && pending > 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "你已提交过申请，请等待处理");
        }

        TeamRequest entity = new TeamRequest();
        entity.setTeamId(team.getId());
        entity.setType(TYPE_APPLY);
        entity.setFromUserId(userId);
        entity.setToUserId(team.getLeaderId());
        entity.setReason(trimToNull(request.getReason()));
        entity.setStatus(0);
        teamRequestMapper.insert(entity);

        User applicant = userMapper.selectById(userId);
        String applicantName = applicant == null ? "一位同学" : displayName(applicant);
        notificationService.push(team.getLeaderId(), "APPLY", "收到新的入队申请",
                applicantName + " 申请加入「" + team.getName() + "」，请及时处理。",
                "/applications", entity.getId());
        return entity.getId();
    }

    @Override
    public List<TeamRequestVO> mine(Long userId) {
        List<TeamRequest> requests = teamRequestMapper.selectList(new LambdaQueryWrapper<TeamRequest>()
                .eq(TeamRequest::getFromUserId, userId)
                .eq(TeamRequest::getType, TYPE_APPLY)
                .orderByDesc(TeamRequest::getId));
        return toVOs(requests);
    }

    @Override
    public List<TeamRequestVO> inbox(Long userId) {
        List<TeamRequest> requests = teamRequestMapper.selectList(new LambdaQueryWrapper<TeamRequest>()
                .eq(TeamRequest::getToUserId, userId)
                .eq(TeamRequest::getType, TYPE_APPLY)
                .orderByAsc(TeamRequest::getStatus)
                .orderByDesc(TeamRequest::getId));
        return toVOs(requests);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void handle(Long userId, Long requestId, TeamRequestHandleRequest request) {
        TeamRequest entity = requestId == null ? null : teamRequestMapper.selectById(requestId);
        if (entity == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "申请不存在");
        }
        Team team = requireTeam(entity.getTeamId());
        if (team.getLeaderId() == null || !team.getLeaderId().equals(userId)) {
            throw new BusinessException(ResultCode.FORBIDDEN.getCode(), "只有队长可以处理申请");
        }
        if (entity.getStatus() == null || entity.getStatus() != 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该申请已处理");
        }
        LocalDateTime now = LocalDateTime.now();

        if (Boolean.TRUE.equals(request.getApprove())) {
            if (team.getStatus() != 1) {
                throw new BusinessException(ResultCode.CONFLICT.getCode(), "队伍已不在招募中");
            }
            if (inTeam(entity.getFromUserId(), team.getCompetitionId())) {
                markStatus(entity.getId(), 4, "申请人已在其他队伍中", now);
                throw new BusinessException(ResultCode.CONFLICT.getCode(), "申请人已在其他队伍中，申请已失效");
            }
            TeamMember member = new TeamMember();
            member.setTeamId(team.getId());
            member.setUserId(entity.getFromUserId());
            member.setRole("MEMBER");
            member.setStatus(1);
            teamMemberMapper.insert(member);

            long memberCount = teamMemberMapper.selectCount(new LambdaQueryWrapper<TeamMember>()
                    .eq(TeamMember::getTeamId, team.getId())
                    .eq(TeamMember::getStatus, 1));
            boolean full = team.getMemberLimit() != null && memberCount >= team.getMemberLimit();
            UpdateWrapper<Team> update = new UpdateWrapper<>();
            update.eq("id", team.getId())
                    .set("member_count", memberCount)
                    .set("status", full ? 2 : 1);
            teamMapper.update(null, update);

            markStatus(entity.getId(), 1, trimToNull(request.getRemark()), now);
            Competition competition = competitionMapper.selectById(team.getCompetitionId());
            String competitionName = competition == null ? "" : "（" + competition.getName() + "）";
            notificationService.push(entity.getFromUserId(), "AUDIT", "入队申请已通过",
                    "你已成功加入「" + team.getName() + "」" + competitionName + "，快去和队友一起备赛吧。",
                    "/teams", entity.getId());
            if (full) {
                invalidatePending(team.getId(), now);
            }
        } else {
            markStatus(entity.getId(), 2, trimToNull(request.getRemark()), now);
            String remark = trimToNull(request.getRemark());
            notificationService.push(entity.getFromUserId(), "AUDIT", "入队申请未通过",
                    "你申请加入「" + team.getName() + "」未通过。"
                            + (remark == null ? "" : "队长备注：" + remark),
                    "/applications", entity.getId());
        }
    }

    @Override
    public void withdraw(Long userId, Long requestId) {
        TeamRequest entity = requestId == null ? null : teamRequestMapper.selectById(requestId);
        if (entity == null || !userId.equals(entity.getFromUserId())) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "申请不存在");
        }
        if (entity.getStatus() == null || entity.getStatus() != 0) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "该申请已处理，无法撤回");
        }
        markStatus(entity.getId(), 3, null, LocalDateTime.now());
    }

    private void invalidatePending(Long teamId, LocalDateTime now) {
        Team team = teamMapper.selectById(teamId);
        String teamName = team == null ? "该队伍" : "「" + team.getName() + "」";
        for (TeamRequest pending : teamRequestMapper.selectList(new LambdaQueryWrapper<TeamRequest>()
                .eq(TeamRequest::getTeamId, teamId)
                .eq(TeamRequest::getType, TYPE_APPLY)
                .eq(TeamRequest::getStatus, 0))) {
            markStatus(pending.getId(), 4, "队伍已满员", now);
            notificationService.push(pending.getFromUserId(), "AUDIT", "入队申请已失效",
                    teamName + "已满员，你的申请已自动失效，可以看看其他正在招募的队伍。",
                    "/recruitments", pending.getId());
        }
    }

    private void markStatus(Long requestId, int status, String remark, LocalDateTime handledAt) {
        UpdateWrapper<TeamRequest> update = new UpdateWrapper<>();
        update.eq("id", requestId)
                .set("status", status)
                .set("handle_remark", remark)
                .set("handled_at", handledAt)
                .set("updated_at", handledAt);
        teamRequestMapper.update(null, update);
    }

    private boolean inTeam(Long userId, Long competitionId) {
        List<TeamMember> memberships = teamMemberMapper.selectList(new LambdaQueryWrapper<TeamMember>()
                .eq(TeamMember::getUserId, userId)
                .eq(TeamMember::getStatus, 1));
        if (memberships.isEmpty()) {
            return false;
        }
        List<Long> teamIds = new ArrayList<>(memberships.size());
        for (TeamMember member : memberships) {
            teamIds.add(member.getTeamId());
        }
        Long count = teamMapper.selectCount(new LambdaQueryWrapper<Team>()
                .in(Team::getId, teamIds)
                .eq(Team::getCompetitionId, competitionId)
                .in(Team::getStatus, ACTIVE_TEAM_STATUS));
        return count != null && count > 0;
    }

    private Team requireTeam(Long teamId) {
        Team team = teamId == null ? null : teamMapper.selectById(teamId);
        if (team == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "队伍不存在");
        }
        return team;
    }

    private List<TeamRequestVO> toVOs(List<TeamRequest> requests) {
        List<TeamRequestVO> result = new ArrayList<>(requests.size());
        if (requests.isEmpty()) {
            return result;
        }
        Set<Long> teamIds = new LinkedHashSet<>();
        Set<Long> userIds = new LinkedHashSet<>();
        for (TeamRequest request : requests) {
            teamIds.add(request.getTeamId());
            userIds.add(request.getFromUserId());
        }
        Map<Long, Team> teamMap = new HashMap<>();
        Set<Long> competitionIds = new LinkedHashSet<>();
        for (Team team : teamMapper.selectBatchIds(teamIds)) {
            teamMap.put(team.getId(), team);
            competitionIds.add(team.getCompetitionId());
        }
        Map<Long, String> competitionNames = new HashMap<>();
        if (!competitionIds.isEmpty()) {
            for (Competition competition : competitionMapper.selectBatchIds(competitionIds)) {
                competitionNames.put(competition.getId(), competition.getName());
            }
        }
        Map<Long, User> userMap = new HashMap<>();
        for (User user : userMapper.selectBatchIds(userIds)) {
            userMap.put(user.getId(), user);
        }

        for (TeamRequest request : requests) {
            TeamRequestVO vo = new TeamRequestVO();
            vo.setId(request.getId());
            vo.setTeamId(request.getTeamId());
            Team team = teamMap.get(request.getTeamId());
            if (team != null) {
                vo.setTeamName(team.getName());
                vo.setCompetitionId(team.getCompetitionId());
                vo.setCompetitionName(competitionNames.get(team.getCompetitionId()));
            }
            vo.setFromUserId(request.getFromUserId());
            User applicant = userMap.get(request.getFromUserId());
            if (applicant != null) {
                vo.setFromUserName(displayName(applicant));
                vo.setFromMajor(applicant.getMajor());
                vo.setFromGrade(applicant.getGrade());
            }
            vo.setReason(request.getReason());
            vo.setStatus(request.getStatus());
            vo.setStatusLabel(statusLabel(request.getStatus()));
            vo.setHandleRemark(request.getHandleRemark());
            vo.setCreatedAt(request.getCreatedAt());
            vo.setHandledAt(request.getHandledAt());
            result.add(vo);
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
            case 0:
                return "待处理";
            case 1:
                return "已通过";
            case 2:
                return "已拒绝";
            case 3:
                return "已撤回";
            case 4:
                return "已失效";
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
