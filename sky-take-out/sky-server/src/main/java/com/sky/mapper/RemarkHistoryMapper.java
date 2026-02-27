package com.sky.mapper;

import com.sky.entity.RemarkHistory;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface RemarkHistoryMapper {

    @Select("select distinct remark from remark_history where user_id = #{userId} order by update_time desc limit 10")
    List<String> getRecentRemarks(Long userId);

    @Insert("insert into remark_history (user_id, remark, create_time, update_time) " +
            "values (#{userId}, #{remark}, #{createTime}, #{updateTime})")
    void insert(RemarkHistory remarkHistory);

    @Select("select * from remark_history where user_id = #{userId} and remark = #{remark}")
    RemarkHistory getByUserIdAndRemark(Long userId, String remark);

    void update(RemarkHistory remarkHistory);
}
