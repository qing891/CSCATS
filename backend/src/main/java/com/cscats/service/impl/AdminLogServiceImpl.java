package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cscats.common.PageResult;
import com.cscats.dto.AdminLogQuery;
import com.cscats.entity.OperationLog;
import com.cscats.mapper.OperationLogMapper;
import com.cscats.service.AdminLogService;
import com.cscats.vo.AdminLogVO;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.List;

/**
 * 管理端操作日志实现
 */
@Service
public class AdminLogServiceImpl implements AdminLogService {

    private final OperationLogMapper operationLogMapper;

    public AdminLogServiceImpl(OperationLogMapper operationLogMapper) {
        this.operationLogMapper = operationLogMapper;
    }

    @Override
    public PageResult<AdminLogVO> page(AdminLogQuery query) {
        long pageNo = query.getPage() < 1 ? 1 : query.getPage();
        long pageSize = query.getSize() < 1 ? 10 : Math.min(query.getSize(), 100);

        LambdaQueryWrapper<OperationLog> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(query.getKeyword())) {
            String keyword = query.getKeyword().trim();
            wrapper.and(w -> w.like(OperationLog::getUsername, keyword)
                    .or().like(OperationLog::getModule, keyword)
                    .or().like(OperationLog::getAction, keyword)
                    .or().like(OperationLog::getIp, keyword));
        }
        if (StringUtils.hasText(query.getModule())) {
            wrapper.eq(OperationLog::getModule, query.getModule().trim());
        }
        if (query.getResult() != null) {
            wrapper.eq(OperationLog::getResult, query.getResult());
        }
        wrapper.orderByDesc(OperationLog::getId);

        Page<OperationLog> page = operationLogMapper.selectPage(new Page<>(pageNo, pageSize), wrapper);

        PageResult<AdminLogVO> result = new PageResult<>();
        result.setTotal(page.getTotal());
        result.setPage(page.getCurrent());
        result.setSize(page.getSize());

        List<AdminLogVO> items = new ArrayList<>(page.getRecords().size());
        for (OperationLog log : page.getRecords()) {
            AdminLogVO vo = new AdminLogVO();
            vo.setId(log.getId());
            vo.setUserId(log.getUserId());
            vo.setUsername(log.getUsername());
            vo.setRole(log.getRole());
            vo.setRoleLabel("ADMIN".equals(log.getRole()) ? "管理员" : "学生");
            vo.setModule(log.getModule());
            vo.setAction(log.getAction());
            vo.setMethod(log.getMethod());
            vo.setParams(log.getParams());
            vo.setIp(log.getIp());
            vo.setResult(log.getResult());
            vo.setResultLabel(log.getResult() != null && log.getResult() == 1 ? "成功" : "失败");
            vo.setErrorMsg(log.getErrorMsg());
            vo.setCostMs(log.getCostMs());
            vo.setCreatedAt(log.getCreatedAt());
            items.add(vo);
        }
        result.setRecords(items);
        return result;
    }
}
