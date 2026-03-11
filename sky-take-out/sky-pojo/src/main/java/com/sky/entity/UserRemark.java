package com.sky.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 用户备注历史
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserRemark implements Serializable {

    private static final long serialVersionUID = 1L;

    private Long id;

    //用户id
    private Long userId;

    //备注内容
    private String remark;

    //使用次数
    private Integer useCount;

    //创建时间
    private LocalDateTime createTime;

    //最后使用时间
    private LocalDateTime updateTime;
}
