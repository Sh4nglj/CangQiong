-- 购物车表添加remark字段
ALTER TABLE shopping_cart ADD COLUMN remark VARCHAR(255) COMMENT '备注';

-- 订单明细表添加remark字段
ALTER TABLE order_detail ADD COLUMN remark VARCHAR(255) COMMENT '备注';
