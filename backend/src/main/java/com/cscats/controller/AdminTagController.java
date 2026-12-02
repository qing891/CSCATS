package com.cscats.controller;

import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.dto.TagSaveRequest;
import com.cscats.service.TagService;
import com.cscats.vo.AdminTagVO;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 管理端标签管理接口
 */
@RestController
@RequestMapping("/api/admin/tags")
@RequireRole("ADMIN")
public class AdminTagController {

    private final TagService tagService;

    public AdminTagController(TagService tagService) {
        this.tagService = tagService;
    }

    @GetMapping
    public Result<List<AdminTagVO>> list(@RequestParam(required = false) String type,
                                         @RequestParam(required = false) String keyword) {
        return Result.success(tagService.listAll(type, keyword));
    }

    @PostMapping
    @com.cscats.aspect.OpLog(module = "标签", action = "新增")
    public Result<Long> create(@Validated @RequestBody TagSaveRequest request) {
        return Result.success(tagService.create(request));
    }

    @PutMapping("/{id}")
    @com.cscats.aspect.OpLog(module = "标签", action = "修改")
    public Result<Void> update(@PathVariable Long id, @Validated @RequestBody TagSaveRequest request) {
        tagService.update(id, request);
        return Result.success();
    }

    @PutMapping("/{id}/status")
    @com.cscats.aspect.OpLog(module = "标签", action = "启停")
    public Result<Void> updateStatus(@PathVariable Long id, @RequestParam Integer status) {
        tagService.updateStatus(id, status);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    @com.cscats.aspect.OpLog(module = "标签", action = "删除")
    public Result<Void> delete(@PathVariable Long id) {
        tagService.delete(id);
        return Result.success();
    }
}
