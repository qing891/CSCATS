package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cscats.common.BusinessException;
import com.cscats.common.PageResult;
import com.cscats.common.ResultCode;
import com.cscats.dto.AdminUserQuery;
import com.cscats.entity.User;
import com.cscats.mapper.UserMapper;
import com.cscats.service.AdminUserService;
import com.cscats.vo.AdminUserVO;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * 管理端用户实现
 */
@Service
public class AdminUserServiceImpl implements AdminUserService {

    private static final List<String> ROLES = Arrays.asList("ADMIN", "STUDENT");

    private final UserMapper userMapper;

    public AdminUserServiceImpl(UserMapper userMapper) {
        this.userMapper = userMapper;
    }

    @Override
    public PageResult<AdminUserVO> page(AdminUserQuery query) {
        long pageNo = query.getPage() < 1 ? 1 : query.getPage();
        long pageSize = query.getSize() < 1 ? 10 : Math.min(query.getSize(), 100);

        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(query.getKeyword())) {
            String keyword = query.getKeyword().trim();
            wrapper.and(w -> w.like(User::getUsername, keyword)
                    .or().like(User::getRealName, keyword)
                    .or().like(User::getPhone, keyword)
                    .or().like(User::getMajor, keyword));
        }
        if (StringUtils.hasText(query.getRole())) {
            wrapper.eq(User::getRole, query.getRole());
        }
        if (query.getStatus() != null) {
            wrapper.eq(User::getStatus, query.getStatus());
        }
        wrapper.orderByDesc(User::getId);

        Page<User> page = userMapper.selectPage(new Page<>(pageNo, pageSize), wrapper);

        PageResult<AdminUserVO> result = new PageResult<>();
        result.setTotal(page.getTotal());
        result.setPage(page.getCurrent());
        result.setSize(page.getSize());

        List<AdminUserVO> items = new ArrayList<>(page.getRecords().size());
        for (User user : page.getRecords()) {
            AdminUserVO vo = new AdminUserVO();
            vo.setId(user.getId());
            vo.setUsername(user.getUsername());
            vo.setRealName(user.getRealName());
            vo.setPhone(user.getPhone());
            vo.setEmail(user.getEmail());
            vo.setMajor(user.getMajor());
            vo.setGrade(user.getGrade());
            vo.setRole(user.getRole());
            vo.setRoleLabel("ADMIN".equals(user.getRole()) ? "管理员" : "学生");
            vo.setStatus(user.getStatus() == null ? 1 : user.getStatus());
            vo.setStatusLabel(vo.getStatus() == 1 ? "正常" : "已禁用");
            vo.setCreatedAt(user.getCreatedAt());
            items.add(vo);
        }
        result.setRecords(items);
        return result;
    }

    @Override
    public void updateStatus(Long operatorId, Long id, Integer status) {
        if (status == null || (status != 0 && status != 1)) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "状态取值不正确");
        }
        User user = requireUser(id);
        if (user.getId().equals(operatorId)) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "不能禁用自己的账号");
        }
        UpdateWrapper<User> update = new UpdateWrapper<>();
        update.eq("id", id).set("status", status);
        userMapper.update(null, update);
    }

    @Override
    public void updateRole(Long operatorId, Long id, String role) {
        if (!StringUtils.hasText(role) || !ROLES.contains(role.trim().toUpperCase())) {
            throw new BusinessException(ResultCode.PARAM_ERROR.getCode(), "角色取值不正确");
        }
        User user = requireUser(id);
        if (user.getId().equals(operatorId)) {
            throw new BusinessException(ResultCode.CONFLICT.getCode(), "不能调整自己的角色");
        }
        UpdateWrapper<User> update = new UpdateWrapper<>();
        update.eq("id", id).set("role", role.trim().toUpperCase());
        userMapper.update(null, update);
    }

    private User requireUser(Long id) {
        User user = id == null ? null : userMapper.selectById(id);
        if (user == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "用户不存在");
        }
        return user;
    }
}
