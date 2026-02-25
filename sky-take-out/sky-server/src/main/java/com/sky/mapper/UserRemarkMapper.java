package com.sky.mapper;

import com.sky.entity.UserRemark;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Update;

import java.util.List;

@Mapper
public interface UserRemarkMapper {

    /**
     * 根据用户id查询历史备注列表，按使用次数排序
     * @param userId
     * @return
     */
    List<UserRemark> listByUserId(@Param("userId") Long userId);

    /**
     * 根据用户id和备注内容查询
     * @param userId
     * @param remark
     * @return
     */
    UserRemark getByUserIdAndRemark(@Param("userId") Long userId, @Param("remark") String remark);

    /**
     * 插入新的备注
     * @param userRemark
     */
    @Insert("insert into user_remark (user_id, remark, count, create_time, update_time) " +
            "values (#{userId}, #{remark}, #{count}, #{createTime}, #{updateTime})")
    void insert(UserRemark userRemark);

    /**
     * 更新使用次数
     * @param id
     * @param count
     */
    @Update("update user_remark set count = #{count}, update_time = #{updateTime} where id = #{id}")
    void updateCount(@Param("id") Long id, @Param("count") Integer count, @Param("updateTime") java.time.LocalDateTime updateTime);

}