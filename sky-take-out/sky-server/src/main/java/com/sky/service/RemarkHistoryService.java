package com.sky.service;

import com.sky.entity.RemarkHistory;

import java.util.List;

public interface RemarkHistoryService {

    List<RemarkHistory> list();

    void save(String remark);

    void delete(Long id);
}
