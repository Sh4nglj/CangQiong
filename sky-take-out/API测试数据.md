# 购物车功能增强 - 接口测试数据

## 数据库修改SQL

请先执行以下SQL脚本修改数据库：

```sql
-- 位置：/sky-server/src/main/resources/sql/update_schema.sql

-- 1. 为购物车表添加remark字段
ALTER TABLE shopping_cart ADD COLUMN remark VARCHAR(255) NULL COMMENT '备注' AFTER dish_flavor;

-- 2. 为订单明细表添加remark字段
ALTER TABLE order_detail ADD COLUMN remark VARCHAR(255) NULL COMMENT '备注' AFTER dish_flavor;

-- 3. 创建用户备注历史表
CREATE TABLE IF NOT EXISTS user_remark (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
    user_id BIGINT NOT NULL COMMENT '用户id',
    remark VARCHAR(255) NOT NULL COMMENT '备注内容',
    count INT DEFAULT 1 COMMENT '使用次数',
    create_time DATETIME NOT NULL COMMENT '创建时间',
    update_time DATETIME NOT NULL COMMENT '更新时间',
    INDEX idx_user_id (user_id),
    INDEX idx_remark (remark(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户备注历史表';

-- 示例数据（测试用）
INSERT INTO user_remark (user_id, remark, count, create_time, update_time) VALUES
(1, '少放辣', 5, NOW(), NOW()),
(1, '不要葱', 3, NOW(), NOW()),
(1, '多放醋', 2, NOW(), NOW());
```

---

## 接口测试

### 1. 添加商品到购物车

**接口：** `POST /user/shoppingCart/add`

**Request Headers：**
```
Authorization: {{token}}
```

**测试用例1：添加菜品，指定口味、数量和备注**
```json
{
  "dishId": 1,
  "dishFlavor": "中辣",
  "number": 2,
  "remark": "少放辣，不要葱"
}
```

**测试用例2：添加套餐，带备注**
```json
{
  "setmealId": 1,
  "number": 1,
  "remark": "套餐多配一双筷子"
}
```

**测试用例3：只添加菜品（不传数量和备注，使用默认值）**
```json
{
  "dishId": 2,
  "dishFlavor": "少糖"
}
```

**预期返回：**
```json
{
  "code": 1,
  "msg": null,
  "data": null
}
```

---

### 2. 查看购物车

**接口：** `GET /user/shoppingCart/list`

**Request Headers：**
```
Authorization: {{token}}
```

**预期返回示例：**
```json
{
  "code": 1,
  "msg": null,
  "data": [
    {
      "id": 1,
      "name": "香辣炸鸡",
      "image": "/images/dish/1.png",
      "userId": 1,
      "dishId": 1,
      "setmealId": null,
      "dishFlavor": "中辣",
      "number": 2,
      "amount": 28.00,
      "remark": "少放辣，不要葱",
      "createTime": "2024-01-01T12:00:00"
    },
    {
      "id": 2,
      "name": "全家桶套餐",
      "image": "/images/setmeal/1.png",
      "userId": 1,
      "dishId": null,
      "setmealId": 1,
      "dishFlavor": null,
      "number": 1,
      "amount": 59.00,
      "remark": "套餐多配一双筷子",
      "createTime": "2024-01-01T12:01:00"
    }
  ]
}
```

**验证点：** 返回的购物车数据包含remark字段

---

### 3. 获取历史备注列表

**接口：** `GET /user/remark/history`

**Request Headers：**
```
Authorization: {{token}}
```

**预期返回：**
```json
{
  "code": 1,
  "msg": null,
  "data": [
    {
      "id": 1,
      "userId": 1,
      "remark": "少放辣",
      "count": 5,
      "createTime": "2024-01-01T10:00:00",
      "updateTime": "2024-01-02T12:00:00"
    },
    {
      "id": 2,
      "userId": 1,
      "remark": "不要葱",
      "count": 4,
      "createTime": "2024-01-01T11:00:00",
      "updateTime": "2024-01-02T12:05:00"
    },
    {
      "id": 3,
      "userId": 1,
      "remark": "套餐多配一双筷子",
      "count": 2,
      "createTime": "2024-01-01T12:00:00",
      "updateTime": "2024-01-02T13:00:00"
    }
  ]
}
```

**验证点：**
- 按使用次数降序排列
- 新添加的备注会自动保存到历史记录

---

### 4. 用户下单

**接口：** `POST /user/order/submit`

**Request Headers：**
```
Authorization: {{token}}
Content-Type: application/json
```

**请求体：**
```json
{
  "addressBookId": 1,
  "payMethod": 1,
  "remark": "订单级别的备注",
  "amount": 115.00
}
```

**预期返回：**
```json
{
  "code": 1,
  "msg": null,
  "data": {
    "id": 1,
    "orderNumber": "1704123456789",
    "orderAmount": 115.00,
    "orderTime": "2024-01-01T12:10:00"
  }
}
```

---

### 5. 查看订单详情（用户端）

**接口：** `GET /user/order/orderDetail/{id}`

**示例：** `GET /user/order/orderDetail/1`

**预期返回：**
```json
{
  "code": 1,
  "msg": null,
  "data": {
    "id": 1,
    "number": "1704123456789",
    "status": 2,
    "userId": 1,
    "addressBookId": 1,
    "orderTime": "2024-01-01T12:10:00",
    "checkoutTime": null,
    "payMethod": 1,
    "payStatus": 1,
    "amount": 115.00,
    "remark": "订单级别的备注",
    "phone": "13800138000",
    "address": "xxx街道xxx号",
    "consignee": "张三",
    "cancelReason": null,
    "rejectionReason": null,
    "cancelTime": null,
    "estimatedDeliveryTime": null,
    "deliveryStatus": 0,
    "deliveryTime": null,
    "packAmount": null,
    "tablewareNumber": 1,
    "tablewareStatus": 0,
    "orderDetailList": [
      {
        "id": 1,
        "name": "香辣炸鸡",
        "image": "/images/dish/1.png",
        "orderId": 1,
        "dishId": 1,
        "setmealId": null,
        "dishFlavor": "中辣",
        "remark": "少放辣，不要葱",
        "number": 2,
        "amount": 28.00
      },
      {
        "id": 2,
        "name": "全家桶套餐",
        "image": "/images/setmeal/1.png",
        "orderId": 1,
        "dishId": null,
        "setmealId": 1,
        "dishFlavor": null,
        "remark": "套餐多配一双筷子",
        "number": 1,
        "amount": 59.00
      }
    ]
  }
}
```

**验证点：**
- `remark`字段为订单级别备注
- `orderDetailList`中每个明细都有自己的`remark`字段（菜品级备注）

---

### 6. 管理端查询订单详情

**接口：** `GET /admin/order/details/{id}`

**示例：** `GET /admin/order/details/1`

**预期返回：**
```json
{
  "code": 1,
  "msg": null,
  "data": {
    "id": 1,
    "number": "1704123456789",
    "status": 3,
    "userId": 1,
    "addressBookId": 1,
    "orderTime": "2024-01-01T12:10:00",
    "checkoutTime": "2024-01-01T12:15:00",
    "payMethod": 1,
    "payStatus": 1,
    "amount": 115.00,
    "remark": "订单级别的备注",
    "phone": "13800138000",
    "address": "xxx街道xxx号",
    "consignee": "张三",
    "cancelReason": null,
    "rejectionReason": null,
    "cancelTime": null,
    "estimatedDeliveryTime": null,
    "deliveryStatus": 0,
    "deliveryTime": null,
    "packAmount": null,
    "tablewareNumber": 1,
    "tablewareStatus": 0,
    "orderDetailList": [
      {
        "id": 1,
        "name": "香辣炸鸡",
        "image": "/images/dish/1.png",
        "orderId": 1,
        "dishId": 1,
        "setmealId": null,
        "dishFlavor": "中辣",
        "remark": "少放辣，不要葱",
        "number": 2,
        "amount": 28.00
      },
      {
        "id": 2,
        "name": "全家桶套餐",
        "image": "/images/setmeal/1.png",
        "orderId": 1,
        "dishId": null,
        "setmealId": 1,
        "dishFlavor": null,
        "remark": "套餐多配一双筷子",
        "number": 1,
        "amount": 59.00
      }
    ],
    "userName": "用户1"
  }
}
```

**验证点：** 管理端可以看到每个订单明细的`remark`字段

---

### 7. 管理端订单搜索（带分页）

**接口：** `GET /admin/order/conditionSearch`

**参数：**
```
page=1
pageSize=10
status=3
```

**预期返回示例（关键字段）：**
```json
{
  "code": 1,
  "data": {
    "total": 10,
    "records": [
      {
        "id": 1,
        "number": "1704123456789",
        "status": 3,
        "orderDishes": "香辣炸鸡*2(少放辣，不要葱);全家桶套餐*1(套餐多配一双筷子);",
        "orderDetailList": [
          {
            "name": "香辣炸鸡",
            "remark": "少放辣，不要葱",
            "number": 2
          },
          {
            "name": "全家桶套餐",
            "remark": "套餐多配一双筷子",
            "number": 1
          }
        ]
      }
    ]
  }
}
```

**验证点：**
- `orderDishes`字符串字段格式为：`菜名*数量(备注);菜名*数量(备注);`
- `orderDetailList`中每个明细都包含`remark`字段

---

## 完整测试流程

1. **步骤1：执行SQL脚本**
   - 运行 `update_schema.sql` 添加字段和创建表

2. **步骤2：添加商品到购物车**
   - 调用 `/user/shoppingCart/add` 添加多个商品，分别带上不同的备注

3. **步骤3：查看购物车**
   - 调用 `/user/shoppingCart/list` 确认商品信息和备注都正确保存

4. **步骤4：查看历史备注**
   - 调用 `/user/remark/history` 确认备注已被保存到历史记录

5. **步骤5：再次添加商品使用相同备注**
   - 再次调用 `/user/shoppingCart/add` 使用之前使用过的备注

6. **步骤6：再次查看历史备注**
   - 确认使用次数增加了

7. **步骤7：下单**
   - 调用 `/user/order/submit` 下单

8. **步骤8：查看订单详情**
   - 调用 `/user/order/detail/{id}` 或 `/admin/order/details/{id}`
   - 确认订单明细中每个商品都带有正确的备注

---

## 注意事项

1. **数据库字段已添加**：确保执行了SQL脚本
2. **用户登录态**：所有用户端接口都需要有效的token
3. **管理端权限**：管理端接口需要管理员token
4. **备注自动保存**：只要添加到购物车时带有remark字段，就会自动保存到历史记录
5. **历史记录去重**：相同的备注内容只会更新计数，不会重复添加
