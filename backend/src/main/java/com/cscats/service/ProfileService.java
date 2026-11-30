package com.cscats.service;

import com.cscats.dto.PasswordChangeRequest;
import com.cscats.dto.ProfileUpdateRequest;
import com.cscats.vo.ProfileVO;

/**
 * 个人档案服务
 */
public interface ProfileService {

    /**
     * 查询当前用户档案
     */
    ProfileVO get(Long userId);

    /**
     * 更新基本信息、角色定位、技能与竞赛意向
     */
    ProfileVO update(Long userId, ProfileUpdateRequest request);

    /**
     * 修改密码
     */
    void changePassword(Long userId, PasswordChangeRequest request);
}
