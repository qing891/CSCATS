package com.cscats.task;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cscats.entity.Competition;
import com.cscats.entity.Favorite;
import com.cscats.entity.Notification;
import com.cscats.mapper.CompetitionMapper;
import com.cscats.mapper.FavoriteMapper;
import com.cscats.mapper.NotificationMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * 收藏竞赛的报名节点提醒：报名截止前 7/3/1 天及当天生成站内提醒
 */
@Component
public class CompetitionReminderTask {

    private static final Logger log = LoggerFactory.getLogger(CompetitionReminderTask.class);
    private static final ZoneId ZONE = ZoneId.of("Asia/Shanghai");
    private static final List<Long> MILESTONES = Arrays.asList(7L, 3L, 1L, 0L);
    private static final DateTimeFormatter DATE_TIME = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private final FavoriteMapper favoriteMapper;
    private final CompetitionMapper competitionMapper;
    private final NotificationMapper notificationMapper;

    public CompetitionReminderTask(FavoriteMapper favoriteMapper,
                                   CompetitionMapper competitionMapper,
                                   NotificationMapper notificationMapper) {
        this.favoriteMapper = favoriteMapper;
        this.competitionMapper = competitionMapper;
        this.notificationMapper = notificationMapper;
    }

    @Scheduled(cron = "0 0 9 * * ?", zone = "Asia/Shanghai")
    public void scheduled() {
        run();
    }

    /**
     * 启动时补跑一次，避免服务在 9 点停机导致漏发
     */
    @EventListener(ApplicationReadyEvent.class)
    public void onReady() {
        run();
    }

    public void run() {
        List<Favorite> favorites = favoriteMapper.selectList(null);
        if (favorites.isEmpty()) {
            return;
        }
        Set<Long> competitionIds = favorites.stream()
                .map(Favorite::getCompetitionId)
                .filter(Objects::nonNull)
                .collect(Collectors.toSet());
        if (competitionIds.isEmpty()) {
            return;
        }
        Map<Long, Competition> competitionMap = new HashMap<>();
        for (Competition competition : competitionMapper.selectBatchIds(competitionIds)) {
            competitionMap.put(competition.getId(), competition);
        }

        LocalDate today = LocalDate.now(ZONE);
        List<Notification> pending = new ArrayList<>();
        for (Favorite favorite : favorites) {
            Competition competition = competitionMap.get(favorite.getCompetitionId());
            if (competition == null || competition.getSignupEnd() == null) {
                continue;
            }
            if (competition.getStatus() == null || competition.getStatus() != 1) {
                continue;
            }
            long days = ChronoUnit.DAYS.between(today, competition.getSignupEnd().toLocalDate());
            if (!MILESTONES.contains(days)) {
                continue;
            }
            long bizId = competition.getId() * 100 + days;
            Long exists = notificationMapper.selectCount(new LambdaQueryWrapper<Notification>()
                    .eq(Notification::getUserId, favorite.getUserId())
                    .eq(Notification::getType, "REMINDER")
                    .eq(Notification::getBizId, bizId));
            if (exists != null && exists > 0) {
                continue;
            }
            Notification notification = new Notification();
            notification.setUserId(favorite.getUserId());
            notification.setType("REMINDER");
            notification.setTitle(days == 0 ? "报名今天截止" : "报名截止提醒");
            notification.setContent(String.format(
                    "你收藏的《%s》将于 %s（%s）截止报名，请及时提交。时间以赛事官网通知为准。",
                    competition.getName(), dayLabel(days), competition.getSignupEnd().format(DATE_TIME)));
            notification.setLink("/competitions/" + competition.getId());
            notification.setBizId(bizId);
            notification.setIsRead(0);
            pending.add(notification);
        }

        for (Notification notification : pending) {
            notificationMapper.insert(notification);
        }
        if (!pending.isEmpty()) {
            log.info("生成赛事报名提醒 {} 条", pending.size());
        }
    }

    private String dayLabel(long days) {
        if (days == 0) {
            return "今天";
        }
        if (days == 1) {
            return "明天";
        }
        return days + " 天后";
    }
}
