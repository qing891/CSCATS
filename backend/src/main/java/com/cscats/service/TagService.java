package com.cscats.service;

import com.cscats.dto.TagSaveRequest;
import com.cscats.vo.AdminTagVO;
import com.cscats.vo.TagVO;

import java.util.List;

/**
 * 标签字典服务
 */
public interface TagService {

    /**
     * 查询启用的标签，type 为空时返回全部
     */
    List<TagVO> listEnabled(String type);

    List<AdminTagVO> listAll(String type, String keyword);

    Long create(TagSaveRequest request);

    void update(Long id, TagSaveRequest request);

    void updateStatus(Long id, Integer status);

    void delete(Long id);
}
