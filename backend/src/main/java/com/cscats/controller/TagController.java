package com.cscats.controller;

import com.cscats.common.Result;
import com.cscats.service.TagService;
import com.cscats.vo.TagVO;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 标签字典接口
 */
@RestController
@RequestMapping("/api/tags")
public class TagController {

    private final TagService tagService;

    public TagController(TagService tagService) {
        this.tagService = tagService;
    }

    /**
     * 查询启用标签，type 可选：CATEGORY / LEVEL / SUIT_MAJOR / SKILL / ROLE
     */
    @GetMapping
    public Result<List<TagVO>> list(@RequestParam(required = false) String type) {
        return Result.success(tagService.listEnabled(type));
    }
}
