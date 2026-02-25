package com.sky.service;

import com.sky.entity.UserRemark;
import java.util.List;

public interface UserRemarkService {

    /**
     * 获取用户的历史备注列表
     * @return
     */
    List<UserRemark> getRemarkHistory();

    /**
     * 保存或更新备注记录（添加备注时调用）
     * @param remark
     */
    void saveOrUpdateRemark(String remark);
}