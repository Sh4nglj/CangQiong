package com.sky.controller.user;

import com.sky.result.Result;
import com.sky.service.RemarkHistoryService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/user/remark")
@Slf4j
@Api(tags = "C端历史备注相关接口")
public class RemarkHistoryController {

    @Autowired
    private RemarkHistoryService remarkHistoryService;

    @GetMapping("/history")
    @ApiOperation("获取历史备注")
    public Result<List<String>> getHistory() {
        log.info("获取历史备注");
        List<String> remarks = remarkHistoryService.getRecentRemarks();
        return Result.success(remarks);
    }
}
