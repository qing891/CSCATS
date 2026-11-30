package com.cscats.enums;

/**
 * 标签类型
 */
public enum TagType {

    /** 学科类别 */
    CATEGORY,
    /** 竞赛级别 */
    LEVEL,
    /** 适合专业 */
    SUIT_MAJOR,
    /** 技能 */
    SKILL,
    /** 队伍角色 / 档案定位 */
    ROLE;

    public static boolean isValid(String value) {
        for (TagType type : values()) {
            if (type.name().equals(value)) {
                return true;
            }
        }
        return false;
    }
}
