-- 数据库修改脚本
-- 1. 修改购物车表，添加备注字段
ALTER TABLE shopping_cart ADD COLUMN remark VARCHAR(255) NULL COMMENT '备注' AFTER image;

-- 2. 修改订单明细表，添加备注字段
ALTER TABLE order_detail ADD COLUMN remark VARCHAR(255) NULL COMMENT '备注' AFTER image;

-- 3. 创建历史备注表
CREATE TABLE IF NOT EXISTS remark_history (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键id',
    user_id BIGINT NOT NULL COMMENT '用户id',
    remark VARCHAR(255) NOT NULL COMMENT '备注内容',
    create_time DATETIME NOT NULL COMMENT '创建时间',
    update_time DATETIME NOT NULL COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_user_remark (user_id, remark)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='历史备注表';
