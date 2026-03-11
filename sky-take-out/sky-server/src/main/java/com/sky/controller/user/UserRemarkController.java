package com.sky.controller.user;

import com.sky.result.Result;
import com.sky.service.UserRemarkService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/user/remark")
@Slf4j
@Api(tags = "用户备注相关接口")
public class UserRemarkController {

    @Autowired
    private UserRemarkService userRemarkService;

    @GetMapping("/list")
    @ApiOperation("获取用户历史备注列表")
    public Result<List<String>> list() {
        log.info("获取用户历史备注列表");
        List<String> remarkList = userRemarkService.getMyRemarkList();
        return Result.success(remarkList);
    }
}
