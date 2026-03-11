package com.sky.service.impl;

import com.sky.context.BaseContext;
import com.sky.mapper.UserRemarkMapper;
import com.sky.service.UserRemarkService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserRemarkServiceImpl implements UserRemarkService {

    @Autowired
    private UserRemarkMapper userRemarkMapper;

    @Override
    public List<String> getMyRemarkList() {
        Long userId = BaseContext.getCurrentId();
        return userRemarkMapper.getRemarkListByUserId(userId);
    }
}
