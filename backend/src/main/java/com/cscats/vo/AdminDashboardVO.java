package com.cscats.vo;

import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 管理端仪表盘统计
 */
@Data
public class AdminDashboardVO {

    private long userCount;
    private long competitionCount;
    private long onShelfCount;
    private long teamCount;
    private long recruitingTeamCount;
    private long requestCount;
    private long pendingRequestCount;
    private long warningCount;
    private long missingSignupCount;

    private long weeklyNewUsers;
    private long weeklyNewCompetitions;
    private long weeklyNewTeams;
    private long weeklyNewRequests;

    /** 近 7 天每日新增，顺序为 6 天前到当天 */
    private List<Long> userTrend;
    private List<Long> competitionTrend;
    private List<Long> teamTrend;
    private List<Long> requestTrend;

    private List<CategoryStat> categories;
    private List<WarningItem> warnings;

    @Data
    public static class CategoryStat {
        private String name;
        private long count;
    }

    @Data
    public static class WarningItem {
        private Long id;
        private String name;
        private LocalDateTime signupEnd;
        private long daysLeft;
    }
}
