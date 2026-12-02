package com.cscats.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 用户
 */
@Data
@TableName("user")
public class User {

    @TableId(type = IdType.AUTO)
    private Long id;

    /** 登录账号 */
    private String username;

    /** BCrypt 密文 */
    private String password;

    private String realName;

    /** 手机号，仅本人与队友可见 */
    private String phone;

    private String email;

    /** 学号，仅档案展示 */
    private String studentNo;

    private String major;

    private String grade;

    /** 个人能力与组队诉求描述 */
    private String bio;

    /** 档案角色定位 */
    private Long roleTagId;

    private String avatar;

    /** ADMIN / STUDENT */
    private String role;

    /** 1正常 0禁用 */
    private Integer status;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;

    @TableLogic
    private Integer deleted;
}
