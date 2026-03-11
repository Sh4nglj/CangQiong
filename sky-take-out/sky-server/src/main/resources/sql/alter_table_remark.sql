-- 数据库修改脚本：支持购物车备注和订单详情备注功能

-- 1. 为shopping_cart表添加remark字段
ALTER TABLE shopping_cart 
ADD COLUMN remark VARCHAR(255) COMMENT '备注' AFTER create_time;

-- 2. 为order_detail表添加remark字段
ALTER TABLE order_detail 
ADD COLUMN remark VARCHAR(255) COMMENT '备注' AFTER image;

-- 3. 创建用户备注历史表
CREATE TABLE IF NOT EXISTS user_remark (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    user_id BIGINT NOT NULL COMMENT '用户id',
    remark VARCHAR(255) NOT NULL COMMENT '备注内容',
    use_count INT DEFAULT 1 COMMENT '使用次数',
    create_time DATETIME NOT NULL COMMENT '创建时间',
    update_time DATETIME NOT NULL COMMENT '最后使用时间',
    UNIQUE KEY idx_user_remark (user_id, remark),
    KEY idx_user_id (user_id),
    KEY idx_update_time (update_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户备注历史表';

-- 4. 验证表结构
DESC shopping_cart;
DESC order_detail;
DESC user_remark;
