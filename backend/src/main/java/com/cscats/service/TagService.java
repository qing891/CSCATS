package com.cscats.service;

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
}
