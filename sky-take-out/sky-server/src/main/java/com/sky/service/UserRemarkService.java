package com.sky.service;

import java.util.List;

public interface UserRemarkService {

    /**
     * 获取当前用户的历史备注列表
     * @return
     */
    List<String> getMyRemarkList();
}
