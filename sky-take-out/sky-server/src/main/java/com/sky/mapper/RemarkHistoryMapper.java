package com.sky.mapper;

import com.sky.entity.RemarkHistory;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface RemarkHistoryMapper {

    List<RemarkHistory> list(Long userId);

    void insert(RemarkHistory remarkHistory);

    void updateUseCount(RemarkHistory remarkHistory);

    @Select("select * from remark_history where user_id = #{userId} and remark = #{remark}")
    RemarkHistory getByUserIdAndRemark(Long userId, String remark);

    @Delete("delete from remark_history where id = #{id}")
    void deleteById(Long id);

    @Select("select * from remark_history where id = #{id}")
    RemarkHistory getById(Long id);
}
