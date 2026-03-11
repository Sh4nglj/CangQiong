-- 苍穹外卖数据库初始化脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS sky_take_out DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE sky_take_out;

-- 1. 员工表
CREATE TABLE employee (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    name VARCHAR(32) NOT NULL COMMENT '姓名',
    username VARCHAR(32) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(64) NOT NULL COMMENT '密码',
    phone VARCHAR(11) NOT NULL COMMENT '手机号',
    sex VARCHAR(2) NOT NULL COMMENT '性别',
    id_number VARCHAR(18) NOT NULL COMMENT '身份证号',
    status INT DEFAULT 1 COMMENT '状态 0:禁用，1:启用',
    create_time DATETIME NOT NULL COMMENT '创建时间',
    update_time DATETIME NOT NULL COMMENT '更新时间',
    create_user BIGINT NOT NULL COMMENT '创建人',
    update_user BIGINT NOT NULL COMMENT '修改人'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='员工表';

-- 插入默认管理员用户
INSERT INTO employee (name, username, password, phone, sex, id_number, status, create_time, update_time, create_user, update_user)
VALUES ('管理员', 'admin', 'e10adc3949ba59abbe56e057f20f883e', '13800138000', '男', '110101199001011234', 1, NOW(), NOW(), 1, 1);

-- 2. 分类表
CREATE TABLE category (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    type INT COMMENT '类型 1 菜品分类 2 套餐分类',
    name VARCHAR(32) NOT NULL UNIQUE COMMENT '分类名称',
    sort INT DEFAULT 0 COMMENT '顺序',
    status INT DEFAULT 1 COMMENT '分类状态 0:禁用，1:启用',
    create_time DATETIME NOT NULL COMMENT '创建时间',
    update_time DATETIME NOT NULL COMMENT '更新时间',
    create_user BIGINT NOT NULL COMMENT '创建人',
    update_user BIGINT NOT NULL COMMENT '修改人'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='分类表';

-- 3. 菜品表
CREATE TABLE dish (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    name VARCHAR(32) NOT NULL UNIQUE COMMENT '菜品名称',
    category_id BIGINT NOT NULL COMMENT '菜品分类id',
    price DECIMAL(10,2) NOT NULL COMMENT '菜品价格',
    image VARCHAR(255) NOT NULL COMMENT '图片',
    description VARCHAR(255) COMMENT '描述',
    status INT DEFAULT 1 COMMENT '0 停售 1 起售',
    create_time DATETIME NOT NULL COMMENT '创建时间',
    update_time DATETIME NOT NULL COMMENT '更新时间',
    create_user BIGINT NOT NULL COMMENT '创建人',
    update_user BIGINT NOT NULL COMMENT '修改人'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='菜品表';

-- 4. 菜品口味表
CREATE TABLE dish_flavor (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    dish_id BIGINT NOT NULL COMMENT '菜品',
    name VARCHAR(32) NOT NULL COMMENT '口味名称',
    value VARCHAR(255) COMMENT '口味数据list'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='菜品口味表';

-- 5. 套餐表
CREATE TABLE setmeal (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    category_id BIGINT NOT NULL COMMENT '菜品分类id',
    name VARCHAR(32) NOT NULL UNIQUE COMMENT '套餐名称',
    price DECIMAL(10,2) NOT NULL COMMENT '套餐价格',
    status INT DEFAULT 1 COMMENT '状态 0:停用 1:启用',
    description VARCHAR(255) COMMENT '描述信息',
    image VARCHAR(255) NOT NULL COMMENT '图片',
    create_time DATETIME NOT NULL COMMENT '创建时间',
    update_time DATETIME NOT NULL COMMENT '更新时间',
    create_user BIGINT NOT NULL COMMENT '创建人',
    update_user BIGINT NOT NULL COMMENT '修改人'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='套餐表';

-- 6. 套餐菜品关系表
CREATE TABLE setmeal_dish (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    setmeal_id BIGINT NOT NULL COMMENT '套餐id',
    dish_id BIGINT NOT NULL COMMENT '菜品id',
    name VARCHAR(32) COMMENT '菜品名称 （冗余字段）',
    price DECIMAL(10,2) COMMENT '菜品单价（冗余字段）',
    copies INT DEFAULT 1 COMMENT '菜品份数'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='套餐菜品关系表';

-- 7. 用户表
CREATE TABLE user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    openid VARCHAR(45) UNIQUE COMMENT '微信用户唯一标识',
    name VARCHAR(32) COMMENT '姓名',
    phone VARCHAR(11) COMMENT '手机号',
    sex VARCHAR(2) COMMENT '性别',
    id_number VARCHAR(18) COMMENT '身份证号',
    avatar VARCHAR(500) COMMENT '头像',
    create_time DATETIME COMMENT '注册时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 8. 地址簿表
CREATE TABLE address_book (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    user_id BIGINT NOT NULL COMMENT '用户id',
    consignee VARCHAR(50) NOT NULL COMMENT '收货人',
    sex VARCHAR(2) NOT NULL COMMENT '性别',
    phone VARCHAR(11) NOT NULL COMMENT '手机号',
    province_code VARCHAR(12) COMMENT '省级区划编号',
    province_name VARCHAR(32) COMMENT '省级名称',
    city_code VARCHAR(12) COMMENT '市级区划编号',
    city_name VARCHAR(32) COMMENT '市级名称',
    district_code VARCHAR(12) COMMENT '区级区划编号',
    district_name VARCHAR(32) COMMENT '区级名称',
    detail VARCHAR(200) NOT NULL COMMENT '详细地址',
    label VARCHAR(100) COMMENT '标签',
    is_default TINYINT(1) DEFAULT 0 COMMENT '默认 0 否 1是'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='地址簿表';

-- 9. 购物车表
CREATE TABLE shopping_cart (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    name VARCHAR(32) NOT NULL COMMENT '商品名称',
    image VARCHAR(255) COMMENT '图片',
    user_id BIGINT NOT NULL COMMENT '主键',
    dish_id BIGINT COMMENT '菜品id',
    setmeal_id BIGINT COMMENT '套餐id',
    dish_flavor VARCHAR(50) COMMENT '口味',
    number INT DEFAULT 1 NOT NULL COMMENT '数量',
    amount DECIMAL(10,2) NOT NULL COMMENT '金额',
    create_time DATETIME COMMENT '创建时间',
    remark VARCHAR(255) COMMENT '备注'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='购物车表';

-- 10. 订单表
CREATE TABLE orders (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    number VARCHAR(50) UNIQUE NOT NULL COMMENT '订单号',
    status INT DEFAULT 1 NOT NULL COMMENT '订单状态 1待付款，2待接单，3已接单，4派送中，5已完成，6已取消',
    user_id BIGINT NOT NULL COMMENT '下单用户',
    address_book_id BIGINT NOT NULL COMMENT '地址id',
    order_time DATETIME NOT NULL COMMENT '下单时间',
    checkout_time DATETIME COMMENT '结账时间',
    pay_method INT DEFAULT 1 NOT NULL COMMENT '支付方式 1微信，2支付宝',
    pay_status INT DEFAULT 0 COMMENT '支付状态 0未支付 1已支付 2退款',
    amount DECIMAL(10,2) NOT NULL COMMENT '实收金额',
    remark VARCHAR(255) COMMENT '订单备注',
    phone VARCHAR(11) COMMENT '手机号',
    address VARCHAR(255) COMMENT '详细地址',
    consignee VARCHAR(32) COMMENT '收货人',
    cancel_reason VARCHAR(255) COMMENT '订单取消原因',
    rejection_reason VARCHAR(255) COMMENT '订单拒绝原因',
    cancel_time DATETIME COMMENT '取消时间',
    estimated_delivery_time DATETIME COMMENT '预计送达时间',
    delivery_status TINYINT(1) DEFAULT 1 COMMENT '配送状态  1立即送出  0选择具体时间',
    delivery_time DATETIME COMMENT '送达时间',
    pack_amount INT COMMENT '打包费',
    tableware_number INT COMMENT '餐具数量',
    tableware_status TINYINT(1) DEFAULT 1 COMMENT '餐具数量状态  1按餐量提供  0选择具体数量'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- 11. 订单明细表
CREATE TABLE order_detail (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    name VARCHAR(32) NOT NULL COMMENT '名字',
    image VARCHAR(255) COMMENT '图片',
    order_id BIGINT NOT NULL COMMENT '订单id',
    dish_id BIGINT COMMENT '菜品id',
    setmeal_id BIGINT COMMENT '套餐id',
    dish_flavor VARCHAR(50) COMMENT '口味',
    number INT DEFAULT 1 NOT NULL COMMENT '数量',
    amount DECIMAL(10,2) NOT NULL COMMENT '金额',
    remark VARCHAR(255) COMMENT '备注'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单明细表';

-- 12. 用户备注历史表
CREATE TABLE user_remark (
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

-- 插入测试数据
-- 插入分类数据
INSERT INTO category (type, name, sort, create_time, update_time, create_user, update_user) VALUES
(1, '热销菜品', 1, NOW(), NOW(), 1, 1),
(1, '川菜', 2, NOW(), NOW(), 1, 1),
(1, '湘菜', 3, NOW(), NOW(), 1, 1),
(1, '粤菜', 4, NOW(), NOW(), 1, 1),
(2, '商务套餐', 1, NOW(), NOW(), 1, 1),
(2, '单人套餐', 2, NOW(), NOW(), 1, 1);

-- 插入菜品数据
INSERT INTO dish (name, category_id, price, image, description, create_time, update_time, create_user, update_user) VALUES
('宫保鸡丁', 2, 28.00, 'https://example.com/gongbaojiding.jpg', '经典川菜，鸡丁配花生', NOW(), NOW(), 1, 1),
('鱼香肉丝', 2, 26.00, 'https://example.com/yuxiangrousi.jpg', '鱼香味型，下饭神器', NOW(), NOW(), 1, 1),
('麻婆豆腐', 2, 22.00, 'https://example.com/mapotofu.jpg', '麻辣鲜香，豆腐嫩滑', NOW(), NOW(), 1, 1),
('剁椒鱼头', 3, 58.00, 'https://example.com/duojiaoyutou.jpg', '湖南特色，辣得过瘾', NOW(), NOW(), 1, 1),
('小炒黄牛肉', 3, 48.00, 'https://example.com/xiaohuangniu.jpg', '香辣可口，牛肉鲜嫩', NOW(), NOW(), 1, 1),
('白切鸡', 4, 38.00, 'https://example.com/baiqieji.jpg', '广东经典，皮爽肉嫩', NOW(), NOW(), 1, 1),
('蒜蓉西兰花', 1, 18.00, 'https://example.com/xilanhua.jpg', '清淡健康', NOW(), NOW(), 1, 1);

-- 插入菜品口味
INSERT INTO dish_flavor (dish_id, name, value) VALUES
(1, '辣度', '["不辣","微辣","中辣","特辣"]'),
(2, '辣度', '["不辣","微辣","中辣","特辣"]'),
(3, '辣度', '["微辣","中辣","特辣"]'),
(4, '辣度', '["微辣","中辣","特辣"]'),
(5, '辣度', '["不辣","微辣","中辣","特辣"]'),
(6, '份量', '["半只","一只"]'),
(7, '要求', '["多蒜","少蒜","清淡"]');

-- 插入套餐数据
INSERT INTO setmeal (category_id, name, price, description, image, create_time, update_time, create_user, update_user) VALUES
(6, '单人工作餐A', 35.00, '宫保鸡丁+米饭+例汤', 'https://example.com/setmeal_a.jpg', NOW(), NOW(), 1, 1),
(6, '单人工作餐B', 38.00, '鱼香肉丝+米饭+例汤', 'https://example.com/setmeal_b.jpg', NOW(), NOW(), 1, 1),
(5, '双人商务餐', 88.00, '两荤一素+米饭+饮料', 'https://example.com/setmeal_c.jpg', NOW(), NOW(), 1, 1);

-- 插入套餐菜品关系
INSERT INTO setmeal_dish (setmeal_id, dish_id, name, price, copies) VALUES
(1, 1, '宫保鸡丁', 28.00, 1),
(2, 2, '鱼香肉丝', 26.00, 1),
(3, 1, '宫保鸡丁', 28.00, 1),
(3, 4, '剁椒鱼头', 58.00, 1),
(3, 7, '蒜蓉西兰花', 18.00, 1);

-- 插入测试用户
INSERT INTO user (openid, name, phone, create_time) VALUES
('oK9aT5xxxxxxxxxxxxxx', '测试用户1', '13812345678', NOW()),
('oK9aT6xxxxxxxxxxxxxx', '测试用户2', '13887654321', NOW());

-- 插入测试地址
INSERT INTO address_book (user_id, consignee, sex, phone, detail, label, is_default) VALUES
(1, '张三', '男', '13812345678', '北京市朝阳区某某街道123号', '公司', 1),
(1, '张三', '男', '13812345678', '北京市海淀区某某小区456号', '家', 0),
(2, '李四', '女', '13887654321', '上海市浦东新区某某路789号', '家', 1);

COMMIT;
