package com.sky.service.impl;

import com.sky.context.BaseContext;
import com.sky.entity.RemarkHistory;
import com.sky.mapper.RemarkHistoryMapper;
import com.sky.service.RemarkHistoryService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
@Slf4j
public class RemarkHistoryServiceImpl implements RemarkHistoryService {

    @Autowired
    private RemarkHistoryMapper remarkHistoryMapper;

    @Override
    public List<RemarkHistory> list() {
        Long userId = BaseContext.getCurrentId();
        return remarkHistoryMapper.list(userId);
    }

    @Override
    public void save(String remark) {
        Long userId = BaseContext.getCurrentId();
        RemarkHistory existing = remarkHistoryMapper.getByUserIdAndRemark(userId, remark);
        LocalDateTime now = LocalDateTime.now();
        
        if (existing != null) {
            existing.setUseCount(existing.getUseCount() + 1);
            existing.setUpdateTime(now);
            remarkHistoryMapper.updateUseCount(existing);
        } else {
            RemarkHistory remarkHistory = RemarkHistory.builder()
                    .userId(userId)
                    .remark(remark)
                    .useCount(1)
                    .createTime(now)
                    .updateTime(now)
                    .build();
            remarkHistoryMapper.insert(remarkHistory);
        }
    }

    @Override
    public void delete(Long id) {
        remarkHistoryMapper.deleteById(id);
    }
}
