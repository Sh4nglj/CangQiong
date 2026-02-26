-- =============================================
-- 购物车功能增强 - 数据库变更脚本
-- =============================================

-- 1. 为购物车表添加备注字段
ALTER TABLE shopping_cart ADD COLUMN remark VARCHAR(255) DEFAULT NULL COMMENT '备注' AFTER image;

-- 2. 为订单明细表添加备注字段
ALTER TABLE order_detail ADD COLUMN remark VARCHAR(255) DEFAULT NULL COMMENT '备注' AFTER image;

-- 3. 创建历史备注表
CREATE TABLE IF NOT EXISTS `remark_history` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    `user_id` BIGINT NOT NULL COMMENT '用户id',
    `remark` VARCHAR(255) NOT NULL COMMENT '备注内容',
    `use_count` INT DEFAULT 1 COMMENT '使用次数',
    `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
    `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_use_count` (`use_count`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='历史备注表';
