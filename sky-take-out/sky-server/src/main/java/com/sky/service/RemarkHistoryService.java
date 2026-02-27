package com.sky.service;

import java.util.List;

public interface RemarkHistoryService {

    List<String> getRecentRemarks();

    void saveRemark(String remark);
}
