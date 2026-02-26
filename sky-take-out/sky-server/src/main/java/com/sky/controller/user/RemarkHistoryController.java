package com.sky.controller.user;

import com.sky.entity.RemarkHistory;
import com.sky.result.Result;
import com.sky.service.RemarkHistoryService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/user/remarkHistory")
@Slf4j
@Api(tags = "C端历史备注相关接口")
public class RemarkHistoryController {

    @Autowired
    private RemarkHistoryService remarkHistoryService;

    @GetMapping("/list")
    @ApiOperation("获取历史备注列表")
    public Result<List<RemarkHistory>> list() {
        List<RemarkHistory> list = remarkHistoryService.list();
        return Result.success(list);
    }

    @PostMapping("/save")
    @ApiOperation("保存备注到历史记录")
    public Result save(@RequestBody String remark) {
        log.info("保存备注到历史记录：{}", remark);
        remarkHistoryService.save(remark);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    @ApiOperation("删除历史备注")
    public Result delete(@PathVariable Long id) {
        log.info("删除历史备注：{}", id);
        remarkHistoryService.delete(id);
        return Result.success();
    }
}
