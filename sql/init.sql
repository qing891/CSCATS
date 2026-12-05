-- ============================================================
-- CSCATS 数据库初始化脚本
-- 数据库：MySQL 8.0
-- 说明：本脚本会删除并重建全部业务表，仅用于初始化/演示环境
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE DATABASE IF NOT EXISTS `cscats`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE `cscats`;

DROP TABLE IF EXISTS `ai_match_result`;
DROP TABLE IF EXISTS `chat_message`;
DROP TABLE IF EXISTS `friendship`;
DROP TABLE IF EXISTS `friend_request`;
DROP TABLE IF EXISTS `operation_log`;
DROP TABLE IF EXISTS `announcement_read`;
DROP TABLE IF EXISTS `announcement`;
DROP TABLE IF EXISTS `notification`;
DROP TABLE IF EXISTS `team_message`;
DROP TABLE IF EXISTS `team_request`;
DROP TABLE IF EXISTS `team_member`;
DROP TABLE IF EXISTS `team_role_need`;
DROP TABLE IF EXISTS `team`;
DROP TABLE IF EXISTS `favorite`;
DROP TABLE IF EXISTS `competition_role`;
DROP TABLE IF EXISTS `competition_format`;
DROP TABLE IF EXISTS `competition_tag`;
DROP TABLE IF EXISTS `competition`;
DROP TABLE IF EXISTS `user_tag`;
DROP TABLE IF EXISTS `tag`;
DROP TABLE IF EXISTS `user`;

-- ------------------------------------------------------------
-- 1. 用户
-- ------------------------------------------------------------
CREATE TABLE `user` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username`    VARCHAR(32)  NOT NULL COMMENT '登录账号',
  `password`    VARCHAR(100) NOT NULL COMMENT 'BCrypt 密文',
  `real_name`   VARCHAR(32)  DEFAULT NULL COMMENT '姓名',
  `phone`       VARCHAR(20)  NOT NULL COMMENT '手机号，仅本人与队友可见',
  `email`       VARCHAR(64)  DEFAULT NULL COMMENT '邮箱，可选',
  `student_no`  VARCHAR(32)  DEFAULT NULL COMMENT '学号，仅档案展示，不参与登录',
  `major`       VARCHAR(64)  DEFAULT NULL COMMENT '专业',
  `grade`       VARCHAR(16)  DEFAULT NULL COMMENT '年级',
  `bio`         VARCHAR(500) DEFAULT NULL COMMENT '个人能力与组队诉求描述',
  `role_tag_id` BIGINT       DEFAULT NULL COMMENT '档案角色定位，tag.id',
  `avatar`      VARCHAR(255) DEFAULT NULL COMMENT '头像路径',
  `role`        VARCHAR(16)  NOT NULL DEFAULT 'STUDENT' COMMENT '系统角色 ADMIN/STUDENT',
  `status`      TINYINT      NOT NULL DEFAULT 1 COMMENT '1正常 0禁用',
  `created_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`     TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除 0否 1是',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  UNIQUE KEY `uk_phone` (`phone`),
  KEY `idx_role` (`role`),
  KEY `idx_major` (`major`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户';

-- ------------------------------------------------------------
-- 2. 标签字典
-- ------------------------------------------------------------
CREATE TABLE `tag` (
  `id`         BIGINT      NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type`       VARCHAR(24) NOT NULL COMMENT 'CATEGORY/LEVEL/SUIT_MAJOR/SKILL/ROLE',
  `name`       VARCHAR(32) NOT NULL COMMENT '标签名',
  `sort`       INT         NOT NULL DEFAULT 0 COMMENT '排序',
  `status`     TINYINT     NOT NULL DEFAULT 1 COMMENT '1启用 0停用',
  `created_at` DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_type_name` (`type`, `name`),
  KEY `idx_type_status` (`type`, `status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='标签字典';

-- ------------------------------------------------------------
-- 3. 用户标签关联（技能 / 竞赛意向）
-- ------------------------------------------------------------
CREATE TABLE `user_tag` (
  `id`          BIGINT   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`     BIGINT   NOT NULL COMMENT '用户ID',
  `tag_id`      BIGINT   NOT NULL COMMENT '标签ID',
  `proficiency` TINYINT  DEFAULT NULL COMMENT '熟练度分值 20/40/70/95，仅技能使用',
  `created_at`  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_tag` (`user_id`, `tag_id`),
  KEY `idx_tag` (`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户标签关联';

-- ------------------------------------------------------------
-- 4. 竞赛
-- ------------------------------------------------------------
CREATE TABLE `competition` (
  `id`                BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name`              VARCHAR(128) NOT NULL COMMENT '竞赛名称',
  `short_name`        VARCHAR(64)  DEFAULT NULL COMMENT '简称',
  `organizer`         VARCHAR(128) DEFAULT NULL COMMENT '主办方',
  `official_url`      VARCHAR(500) DEFAULT NULL COMMENT '官网链接',
  `official_verified` TINYINT      NOT NULL DEFAULT 0 COMMENT '官网链接是否已核实 0否 1是',
  `signup_start`      DATETIME     DEFAULT NULL COMMENT '报名开始时间',
  `signup_end`        DATETIME     DEFAULT NULL COMMENT '报名截止时间',
  `contest_start`     DATETIME     DEFAULT NULL COMMENT '比赛开始时间',
  `contest_end`       DATETIME     DEFAULT NULL COMMENT '比赛结束时间',
  `cover`             VARCHAR(255) DEFAULT NULL COMMENT '封面图路径',
  `description`       TEXT         COMMENT '竞赛简介',
  `remark`            VARCHAR(255) DEFAULT NULL COMMENT '备注（入榜年份、高职赛等）',
  `status`            TINYINT      NOT NULL DEFAULT 1 COMMENT '1上架 0下架',
  `created_by`        BIGINT       DEFAULT NULL COMMENT '创建人',
  `created_at`        DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`        DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`           TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除 0否 1是',
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_signup_end` (`signup_end`),
  KEY `idx_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='竞赛';

-- ------------------------------------------------------------
-- 5. 竞赛标签
-- ------------------------------------------------------------
CREATE TABLE `competition_tag` (
  `id`             BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
  `competition_id` BIGINT NOT NULL COMMENT '竞赛ID',
  `tag_id`         BIGINT NOT NULL COMMENT '标签ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_competition_tag` (`competition_id`, `tag_id`),
  KEY `idx_tag` (`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='竞赛标签';

-- ------------------------------------------------------------
-- 5.1 竞赛参赛形式
-- ------------------------------------------------------------
CREATE TABLE `competition_format` (
  `id`             BIGINT      NOT NULL AUTO_INCREMENT COMMENT '主键',
  `competition_id` BIGINT      NOT NULL COMMENT '竞赛ID',
  `mode`           VARCHAR(16) NOT NULL DEFAULT 'TEAM' COMMENT 'SOLO个人/TEAM团队/MIXED均可',
  `min_size`       INT         DEFAULT NULL COMMENT '团队最少人数（含队长）',
  `max_size`       INT         DEFAULT NULL COMMENT '团队最多人数（含队长）',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_competition` (`competition_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='竞赛参赛形式';

-- ------------------------------------------------------------
-- 5.2 竞赛可选队内角色
-- ------------------------------------------------------------
CREATE TABLE `competition_role` (
  `id`             BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
  `competition_id` BIGINT NOT NULL COMMENT '竞赛ID',
  `role_tag_id`    BIGINT NOT NULL COMMENT '角色标签ID，tag.type=ROLE',
  `sort`           INT    NOT NULL DEFAULT 0 COMMENT '展示顺序',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_comp_role` (`competition_id`, `role_tag_id`),
  KEY `idx_role` (`role_tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='竞赛可选队内角色';

-- ------------------------------------------------------------
-- 6. 收藏
-- ------------------------------------------------------------
CREATE TABLE `favorite` (
  `id`             BIGINT   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`        BIGINT   NOT NULL COMMENT '用户ID',
  `competition_id` BIGINT   NOT NULL COMMENT '竞赛ID',
  `created_at`     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_competition` (`user_id`, `competition_id`),
  KEY `idx_competition` (`competition_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='竞赛收藏';

-- ------------------------------------------------------------
-- 7. 队伍（含招募信息）
-- ------------------------------------------------------------
CREATE TABLE `team` (
  `id`               BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `competition_id`   BIGINT       NOT NULL COMMENT '所属竞赛',
  `leader_id`        BIGINT       NOT NULL COMMENT '队长用户ID',
  `name`             VARCHAR(64)  NOT NULL COMMENT '队伍名称',
  `intro`            VARCHAR(500) DEFAULT NULL COMMENT '队伍简介',
  `member_limit`     INT          NOT NULL DEFAULT 4 COMMENT '队伍总人数上限（含队长）',
  `member_count`     INT          NOT NULL DEFAULT 1 COMMENT '当前成员数（含队长）',
  `recruit_deadline` DATETIME     NOT NULL COMMENT '招新截止时间',
  `status`           TINYINT      NOT NULL DEFAULT 1 COMMENT '1招募中 2已满员 3已关闭 4已解散 5已结束',
  `created_at`       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`          TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除 0否 1是',
  PRIMARY KEY (`id`),
  KEY `idx_competition_status` (`competition_id`, `status`),
  KEY `idx_recruit_deadline` (`recruit_deadline`),
  KEY `idx_leader` (`leader_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='队伍（含招募）';

-- ------------------------------------------------------------
-- 8. 队伍需求角色
-- ------------------------------------------------------------
CREATE TABLE `team_role_need` (
  `id`           BIGINT  NOT NULL AUTO_INCREMENT COMMENT '主键',
  `team_id`      BIGINT  NOT NULL COMMENT '队伍ID',
  `role_tag_id`  BIGINT  NOT NULL COMMENT '需求角色 tag.id',
  `need_count`   INT     NOT NULL DEFAULT 1 COMMENT '需要人数',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_team_role` (`team_id`, `role_tag_id`),
  KEY `idx_role` (`role_tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='队伍需求角色';

-- ------------------------------------------------------------
-- 9. 队伍成员
-- ------------------------------------------------------------
CREATE TABLE `team_member` (
  `id`          BIGINT      NOT NULL AUTO_INCREMENT COMMENT '主键',
  `team_id`     BIGINT      NOT NULL COMMENT '队伍ID',
  `user_id`     BIGINT      NOT NULL COMMENT '用户ID',
  `role`        VARCHAR(16) NOT NULL DEFAULT 'MEMBER' COMMENT 'LEADER/MEMBER',
  `role_tag_id` BIGINT      DEFAULT NULL COMMENT '队内承担角色 tag.id',
  `status`      TINYINT     NOT NULL DEFAULT 1 COMMENT '1在队 0已退出',
  `joined_at`   DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_team_user` (`team_id`, `user_id`),
  KEY `idx_user` (`user_id`),
  KEY `idx_team` (`team_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='队伍成员';

-- ------------------------------------------------------------
-- 10. 组队申请 / 邀请
-- ------------------------------------------------------------
CREATE TABLE `team_request` (
  `id`            BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `team_id`       BIGINT       NOT NULL COMMENT '队伍ID',
  `type`          VARCHAR(8)   NOT NULL COMMENT 'APPLY申请/INVITE邀请',
  `from_user_id`  BIGINT       NOT NULL COMMENT '发起人',
  `to_user_id`    BIGINT       NOT NULL COMMENT '接收人',
  `reason`        VARCHAR(500) DEFAULT NULL COMMENT '申请理由',
  `status`        TINYINT      NOT NULL DEFAULT 0 COMMENT '0待处理 1已通过 2已拒绝 3已撤回 4已失效',
  `handle_remark` VARCHAR(255) DEFAULT NULL COMMENT '处理备注/拒绝理由',
  `handled_at`    DATETIME     DEFAULT NULL COMMENT '处理时间',
  `created_at`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_team_status` (`team_id`, `status`),
  KEY `idx_to_user_status` (`to_user_id`, `status`),
  KEY `idx_from_user` (`from_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='组队申请/邀请';

-- ------------------------------------------------------------
-- 11. 队伍留言板
-- ------------------------------------------------------------
CREATE TABLE `team_message` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `team_id`    BIGINT       NOT NULL COMMENT '队伍ID',
  `user_id`    BIGINT       NOT NULL COMMENT '留言人',
  `content`    VARCHAR(500) NOT NULL COMMENT '留言内容',
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '留言时间',
  `deleted`    TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除 0否 1是',
  PRIMARY KEY (`id`),
  KEY `idx_team_created` (`team_id`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='队伍留言板';

-- ------------------------------------------------------------
-- 12. 站内通知
-- ------------------------------------------------------------
CREATE TABLE `notification` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`    BIGINT       NOT NULL COMMENT '接收人',
  `type`       VARCHAR(24)  NOT NULL COMMENT 'APPLY/AUDIT/INVITE/REMINDER/ANNOUNCEMENT/FRIEND/SYSTEM',
  `title`      VARCHAR(100) NOT NULL COMMENT '标题',
  `content`    VARCHAR(500) DEFAULT NULL COMMENT '内容',
  `link`       VARCHAR(255) DEFAULT NULL COMMENT '前端跳转地址',
  `biz_id`     BIGINT       DEFAULT NULL COMMENT '业务ID，用于去重',
  `is_read`    TINYINT      NOT NULL DEFAULT 0 COMMENT '0未读 1已读',
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_read_created` (`user_id`, `is_read`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='站内通知';

-- ------------------------------------------------------------
-- 12.1 好友申请
-- ------------------------------------------------------------
CREATE TABLE `friend_request` (
  `id`           BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `from_user_id` BIGINT       NOT NULL COMMENT '申请人',
  `to_user_id`   BIGINT       NOT NULL COMMENT '接收人',
  `message`      VARCHAR(200) DEFAULT NULL COMMENT '申请附言',
  `status`       TINYINT      NOT NULL DEFAULT 0 COMMENT '0待处理 1已通过 2已拒绝 3已撤回',
  `handled_at`   DATETIME     DEFAULT NULL COMMENT '处理时间',
  `created_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `pending_key`  VARCHAR(48)  GENERATED ALWAYS AS (
                   IF(`status` = 0, CONCAT(`from_user_id`, ':', `to_user_id`), NULL)
                 ) STORED COMMENT '待处理去重键',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_pending` (`pending_key`),
  KEY `idx_to_status_created` (`to_user_id`, `status`, `created_at`),
  KEY `idx_from_status_created` (`from_user_id`, `status`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='好友申请';

-- ------------------------------------------------------------
-- 12.2 好友关系（双向两行）
-- ------------------------------------------------------------
CREATE TABLE `friendship` (
  `id`                BIGINT   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`           BIGINT   NOT NULL COMMENT '关系拥有者',
  `friend_id`         BIGINT   NOT NULL COMMENT '好友',
  `source_request_id` BIGINT   DEFAULT NULL COMMENT '来源申请',
  `created_at`        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_friend` (`user_id`, `friend_id`),
  KEY `idx_friend` (`friend_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='好友关系';

-- ------------------------------------------------------------
-- 12.3 好友私聊消息
-- ------------------------------------------------------------
CREATE TABLE `chat_message` (
  `id`           BIGINT        NOT NULL AUTO_INCREMENT COMMENT '主键',
  `from_user_id` BIGINT        NOT NULL COMMENT '发送人',
  `to_user_id`   BIGINT        NOT NULL COMMENT '接收人',
  `pair_key`     VARCHAR(48)   GENERATED ALWAYS AS (
                   CONCAT(LEAST(`from_user_id`, `to_user_id`), ':', GREATEST(`from_user_id`, `to_user_id`))
                 ) STORED COMMENT '会话键',
  `content`      VARCHAR(1000) NOT NULL COMMENT '消息内容',
  `is_read`      TINYINT       NOT NULL DEFAULT 0 COMMENT '0未读 1已读',
  `read_at`      DATETIME      DEFAULT NULL COMMENT '已读时间',
  `created_at`   DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间',
  PRIMARY KEY (`id`),
  KEY `idx_pair_id` (`pair_key`, `id`),
  KEY `idx_to_unread` (`to_user_id`, `is_read`, `id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='好友私聊消息';

-- ------------------------------------------------------------
-- 13. 公告
-- ------------------------------------------------------------
CREATE TABLE `announcement` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title`      VARCHAR(100) NOT NULL COMMENT '标题',
  `content`    TEXT         COMMENT '正文',
  `category`   VARCHAR(32)  DEFAULT NULL COMMENT '分类',
  `is_top`     TINYINT      NOT NULL DEFAULT 0 COMMENT '是否置顶 0否 1是',
  `status`     TINYINT      NOT NULL DEFAULT 1 COMMENT '1发布 0撤回',
  `created_by` BIGINT       DEFAULT NULL COMMENT '发布人',
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted`    TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除 0否 1是',
  PRIMARY KEY (`id`),
  KEY `idx_status_top` (`status`, `is_top`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='公告';

-- ------------------------------------------------------------
-- 14. 公告已读（可选）
-- ------------------------------------------------------------
CREATE TABLE `announcement_read` (
  `id`              BIGINT   NOT NULL AUTO_INCREMENT COMMENT '主键',
  `announcement_id` BIGINT   NOT NULL COMMENT '公告ID',
  `user_id`         BIGINT   NOT NULL COMMENT '用户ID',
  `read_at`         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '阅读时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_announcement_user` (`announcement_id`, `user_id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='公告已读记录';

-- ------------------------------------------------------------
-- 15. 操作日志
-- ------------------------------------------------------------
CREATE TABLE `operation_log` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`    BIGINT       DEFAULT NULL COMMENT '操作人ID',
  `username`   VARCHAR(32)  DEFAULT NULL COMMENT '操作人账号',
  `role`       VARCHAR(16)  DEFAULT NULL COMMENT '操作人角色',
  `module`     VARCHAR(32)  DEFAULT NULL COMMENT '模块',
  `action`     VARCHAR(32)  DEFAULT NULL COMMENT '动作',
  `method`     VARCHAR(128) DEFAULT NULL COMMENT '请求方法',
  `params`     TEXT         COMMENT '请求参数（脱敏）',
  `ip`         VARCHAR(45)  DEFAULT NULL COMMENT 'IP',
  `result`     TINYINT      NOT NULL DEFAULT 1 COMMENT '1成功 0失败',
  `error_msg`  VARCHAR(500) DEFAULT NULL COMMENT '错误信息',
  `cost_ms`    INT          DEFAULT NULL COMMENT '耗时毫秒',
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_created` (`user_id`, `created_at`),
  KEY `idx_module_action` (`module`, `action`),
  KEY `idx_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='操作日志';

-- ------------------------------------------------------------
-- 16. AI 匹配结果缓存
-- ------------------------------------------------------------
CREATE TABLE `ai_match_result` (
  `id`             BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`        BIGINT       NOT NULL COMMENT '推荐结果所属用户',
  `target_type`    VARCHAR(16)  NOT NULL COMMENT 'TEAM/USER',
  `target_id`      BIGINT       NOT NULL COMMENT '推荐对象ID',
  `score`          DECIMAL(5,2) NOT NULL DEFAULT 0 COMMENT '匹配度 0-100',
  `reasons`        VARCHAR(500) DEFAULT NULL COMMENT '匹配理由',
  `missing_skills` VARCHAR(255) DEFAULT NULL COMMENT '缺失技能',
  `source`         VARCHAR(16)  NOT NULL DEFAULT 'LOCAL' COMMENT 'AI/LOCAL/CACHE',
  `status`         TINYINT      NOT NULL DEFAULT 0 COMMENT '0待处理 1已接纳 2已忽略 3已失效',
  `created_at`     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `expire_at`      DATETIME     DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_target_status` (`user_id`, `target_type`, `status`),
  KEY `idx_expire` (`expire_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI匹配结果缓存';

-- ============================================================
-- 初始字典数据
-- ============================================================

INSERT INTO `tag` (`type`, `name`, `sort`) VALUES
-- 学科类别
('CATEGORY', '创新创业', 1),
('CATEGORY', '信息技术', 2),
('CATEGORY', '机械工程', 3),
('CATEGORY', '经管商科', 4),
('CATEGORY', '设计艺术', 5),
('CATEGORY', '建筑土木', 6),
('CATEGORY', '电子电气', 7),
('CATEGORY', '高职技能', 8),
('CATEGORY', '能源化工', 9),
('CATEGORY', '数理基础', 10),
('CATEGORY', '外语人文', 11),
('CATEGORY', '医学健康', 12),
-- 竞赛级别
('LEVEL', '国家级', 1),
('LEVEL', '高职赛', 2),
-- 适合专业
('SUIT_MAJOR', '计算机类', 1),
('SUIT_MAJOR', '电子信息类', 2),
('SUIT_MAJOR', '机械类', 3),
('SUIT_MAJOR', '经济管理类', 4),
('SUIT_MAJOR', '设计学类', 5),
('SUIT_MAJOR', '土木建筑类', 6),
('SUIT_MAJOR', '数学类', 7),
('SUIT_MAJOR', '外语类', 8),
('SUIT_MAJOR', '医学类', 9),
('SUIT_MAJOR', '其他', 10),
-- 队伍角色 / 档案定位
('ROLE', '建模手', 1),
('ROLE', '编程手', 2),
('ROLE', '文案手', 3),
('ROLE', '答辩手', 4),
('ROLE', '设计手', 5),
('ROLE', '数据分析', 6),
-- 技能大类
('SKILL', '编程开发', 1),
('SKILL', '数理建模', 2),
('SKILL', '工程硬件', 3),
('SKILL', '文案撰写', 4),
('SKILL', '演讲路演', 5),
('SKILL', '数据分析', 6),
('SKILL', 'UI视觉设计', 7),
('SKILL', '视频多媒体', 8),
('SKILL', '经管商业', 9),
('SKILL', '外文语言', 10),
('SKILL', '实验科研', 11);

-- ============================================================
-- 管理员账号：admin / 123456（BCrypt）
-- 上线前必须修改密码
-- ============================================================
INSERT INTO `user` (`username`, `password`, `real_name`, `phone`, `email`, `role`)
VALUES ('admin', '$2b$10$Uu6u17ryokxjUID8V/nJu.Z/E9cDIXD8XZUINs4xM9Dh8gyUmqlqy', '系统管理员', '13800000000', 'admin@cscats.edu.cn', 'ADMIN');

SET FOREIGN_KEY_CHECKS = 1;
