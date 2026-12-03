package com.cscats.enums;

import java.time.LocalDateTime;

/**
 * 报名状态：由报名时间推导，不落库
 */
public enum SignupStatus {

    /** 时间未公布 */
    PENDING("待公布"),
    /** 未开始 */
    NOT_STARTED("未开始"),
    /** 报名中 */
    OPEN("报名中"),
    /** 即将截止（距截止不超过 3 天） */
    CLOSING_SOON("即将截止"),
    /** 已截止 */
    CLOSED("已截止");

    private final String label;

    SignupStatus(String label) {
        this.label = label;
    }

    public String getLabel() {
        return label;
    }

    public static SignupStatus of(LocalDateTime signupStart, LocalDateTime signupEnd,
                                  LocalDateTime contestEnd, LocalDateTime now) {
        // 上一届赛事已结束、下一届时间未公布时，统一按“待公布”展示
        if (contestEnd != null && !contestEnd.isAfter(now)) {
            return PENDING;
        }
        if (signupEnd == null) {
            return PENDING;
        }
        if (!signupEnd.isAfter(now)) {
            return CLOSED;
        }
        if (signupStart != null && signupStart.isAfter(now)) {
            return NOT_STARTED;
        }
        if (!signupEnd.isAfter(now.plusDays(3))) {
            return CLOSING_SOON;
        }
        return OPEN;
    }

    public static SignupStatus parse(String value) {
        for (SignupStatus status : values()) {
            if (status.name().equals(value)) {
                return status;
            }
        }
        return null;
    }
}
