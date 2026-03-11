package com.sky.mapper;

import com.sky.entity.UserRemark;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface UserRemarkMapper {

    /**
     * 根据用户id和备注内容查询
     * @param userId
     * @param remark
     * @return
     */
    @Select("select * from user_remark where user_id = #{userId} and remark = #{remark}")
    UserRemark getByUserIdAndRemark(@Param("userId") Long userId, @Param("remark") String remark);

    /**
     * 插入用户备注
     * @param userRemark
     */
    @Insert("insert into user_remark (user_id, remark, use_count, create_time, update_time) " +
            "values (#{userId}, #{remark}, #{useCount}, #{createTime}, #{updateTime})")
    void insert(UserRemark userRemark);

    /**
     * 更新用户备注
     * @param userRemark
     */
    void update(UserRemark userRemark);

    /**
     * 根据用户id查询备注历史（按使用次数排序）
     * @param userId
     * @return
     */
    @Select("select remark from user_remark where user_id = #{userId} order by use_count desc, update_time desc limit 10")
    List<String> getRemarkListByUserId(Long userId);
}
