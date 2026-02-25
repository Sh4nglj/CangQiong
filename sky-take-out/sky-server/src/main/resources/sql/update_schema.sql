-- 数据库表结构修改脚本
-- 用于支持购物车备注功能、历史备注功能和订单明细备注

-- 1. 为购物车表添加remark字段
ALTER TABLE shopping_cart
ADD COLUMN remark VARCHAR(255) NULL COMMENT '菜品备注' AFTER dish_flavor;

-- 2. 为订单明细表添加remark字段
ALTER TABLE order_detail
ADD COLUMN remark VARCHAR(255) NULL COMMENT '菜品备注' AFTER dish_flavor;

-- 3. 创建用户历史备注表
CREATE TABLE IF NOT EXISTS user_remark (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
    user_id BIGINT NOT NULL COMMENT '用户id',
    remark VARCHAR(255) NOT NULL COMMENT '备注内容',
    count INT DEFAULT 1 COMMENT '使用次数',
    create_time DATETIME NOT NULL COMMENT '创建时间',
    update_time DATETIME NOT NULL COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_user_count (user_id, count)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户历史备注表';

-- 4. 插入示例数据
INSERT INTO user_remark (user_id, remark, count, create_time, update_time) VALUES
(1, '少辣', 5, NOW(), NOW()),
(1, '不要葱姜蒜', 3, NOW(), NOW()),
(1, '多放醋', 2, NOW(), NOW()),
(1, '少放糖', 4, NOW(), NOW()),
(1, '打包带走', 8, NOW(), NOW());
