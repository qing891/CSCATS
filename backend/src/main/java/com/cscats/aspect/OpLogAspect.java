package com.cscats.aspect;

import com.cscats.common.LoginUserContext;
import com.cscats.entity.OperationLog;
import com.cscats.mapper.OperationLogMapper;
import com.cscats.vo.LoginUserVO;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import javax.servlet.http.HttpServletRequest;

/**
 * 操作日志切面：记录写操作的执行情况，落库失败不影响主流程
 */
@Slf4j
@Aspect
@Component
public class OpLogAspect {

    private final OperationLogMapper operationLogMapper;
    private final ObjectMapper objectMapper;

    public OpLogAspect(OperationLogMapper operationLogMapper, ObjectMapper objectMapper) {
        this.operationLogMapper = operationLogMapper;
        this.objectMapper = objectMapper;
    }

    @Around("@annotation(opLog)")
    public Object around(ProceedingJoinPoint joinPoint, OpLog opLog) throws Throwable {
        long start = System.currentTimeMillis();
        OperationLog record = new OperationLog();
        record.setModule(opLog.module());
        record.setAction(opLog.action());
        record.setMethod(joinPoint.getSignature().toShortString());
        fillRequestInfo(record);
        record.setParams(serializeArgs(joinPoint.getArgs()));

        try {
            Object result = joinPoint.proceed();
            record.setResult(1);
            return result;
        } catch (Throwable throwable) {
            record.setResult(0);
            record.setErrorMsg(truncate(throwable.getMessage(), 500));
            throw throwable;
        } finally {
            record.setCostMs((int) (System.currentTimeMillis() - start));
            try {
                operationLogMapper.insert(record);
            } catch (Exception e) {
                log.warn("操作日志写入失败: {}", e.getMessage());
            }
        }
    }

    private void fillRequestInfo(OperationLog record) {
        ServletRequestAttributes attributes =
                (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attributes == null) {
            return;
        }
        HttpServletRequest request = attributes.getRequest();
        record.setIp(request.getRemoteAddr());
        LoginUserVO user = LoginUserContext.get(request.getSession(false));
        if (user != null) {
            record.setUserId(user.getId());
            record.setUsername(user.getUsername());
            record.setRole(user.getRole());
        }
    }

    private String serializeArgs(Object[] args) {
        try {
            String json = objectMapper.writeValueAsString(args);
            // 简单脱敏：不记录明文密码
            json = json.replaceAll("(\"password\"\\s*:\\s*\")([^\"]*)(\")", "$1***$3");
            return truncate(json, 2000);
        } catch (Exception e) {
            return null;
        }
    }

    private String truncate(String text, int maxLength) {
        if (text == null) {
            return null;
        }
        return text.length() <= maxLength ? text : text.substring(0, maxLength);
    }
}
