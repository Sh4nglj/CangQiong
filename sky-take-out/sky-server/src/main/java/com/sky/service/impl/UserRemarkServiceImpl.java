package com.sky.service.impl;

import com.sky.context.BaseContext;
import com.sky.entity.UserRemark;
import com.sky.mapper.UserRemarkMapper;
import com.sky.service.UserRemarkService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
@Slf4j
public class UserRemarkServiceImpl implements UserRemarkService {

    @Autowired
    private UserRemarkMapper userRemarkMapper;

    @Override
    public List<UserRemark> getRemarkHistory() {
        Long userId = BaseContext.getCurrentId();
        return userRemarkMapper.listByUserId(userId);
    }

    @Override
    public void saveOrUpdateRemark(String remark) {
        if (remark == null || remark.trim().isEmpty()) {
            return;
        }

        Long userId = BaseContext.getCurrentId();
        LocalDateTime now = LocalDateTime.now();

        UserRemark existingRemark = userRemarkMapper.getByUserIdAndRemark(userId, remark);

        if (existingRemark != null) {
            // 已存在，更新使用次数
            existingRemark.setCount(existingRemark.getCount() + 1);
            existingRemark.setUpdateTime(now);
            userRemarkMapper.updateCount(existingRemark.getId(), existingRemark.getCount(), now);
        } else {
            // 不存在，插入新记录
            UserRemark userRemark = UserRemark.builder()
                    .userId(userId)
                    .remark(remark)
                    .count(1)
                    .createTime(now)
                    .updateTime(now)
                    .build();
            userRemarkMapper.insert(userRemark);
        }
    }
}