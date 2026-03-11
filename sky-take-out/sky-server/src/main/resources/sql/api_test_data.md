# 外卖系统接口测试数据

## 前置条件
1. 数据库已执行 `sky_take_out_init.sql` 初始化脚本
2. 已启动后端服务，端口默认为 8080
3. 用户已登录，获取到 JWT Token（需要在请求头中携带 `token: 用户token`）

---

## 1. 添加购物车接口

**接口地址**: `POST /user/shoppingCart/add`

**请求头**:
```
Content-Type: application/json
token: 用户登录后获取的token
```

### 测试用例1：添加菜品（带口味、数量和备注）

**请求体**:
```json
{
    "dishId": 1,
    "dishFlavor": "微辣",
    "number": 2,
    "remark": "不要放花生"
}
```

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": null
}
```

---

### 测试用例2：添加同菜品不同备注（视为不同商品）

**请求体**:
```json
{
    "dishId": 1,
    "dishFlavor": "微辣",
    "number": 1,
    "remark": "多放辣椒"
}
```

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": null
}
```

---

### 测试用例3：添加菜品无备注

**请求体**:
```json
{
    "dishId": 2,
    "dishFlavor": "不辣",
    "number": 1
}
```

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": null
}
```

---

### 测试用例4：添加套餐

**请求体**:
```json
{
    "setmealId": 1,
    "number": 1,
    "remark": "饭少一点"
}
```

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": null
}
```

---

## 2. 查看购物车接口

**接口地址**: `GET /user/shoppingCart/list`

**请求头**:
```
token: 用户登录后获取的token
```

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": [
        {
            "id": 1,
            "name": "宫保鸡丁",
            "image": "https://example.com/gongbaojiding.jpg",
            "userId": 1,
            "dishId": 1,
            "setmealId": null,
            "dishFlavor": "微辣",
            "number": 2,
            "amount": 28.00,
            "createTime": "2024-01-15T12:00:00",
            "remark": "不要放花生"
        },
        {
            "id": 2,
            "name": "宫保鸡丁",
            "image": "https://example.com/gongbaojiding.jpg",
            "userId": 1,
            "dishId": 1,
            "setmealId": null,
            "dishFlavor": "微辣",
            "number": 1,
            "amount": 28.00,
            "createTime": "2024-01-15T12:01:00",
            "remark": "多放辣椒"
        },
        {
            "id": 3,
            "name": "鱼香肉丝",
            "image": "https://example.com/yuxiangrousi.jpg",
            "userId": 1,
            "dishId": 2,
            "setmealId": null,
            "dishFlavor": "不辣",
            "number": 1,
            "amount": 26.00,
            "createTime": "2024-01-15T12:02:00",
            "remark": null
        },
        {
            "id": 4,
            "name": "单人工作餐A",
            "image": "https://example.com/setmeal_a.jpg",
            "userId": 1,
            "dishId": null,
            "setmealId": 1,
            "dishFlavor": null,
            "number": 1,
            "amount": 35.00,
            "createTime": "2024-01-15T12:03:00",
            "remark": "饭少一点"
        }
    ]
}
```

---

## 3. 减少购物车商品接口

**接口地址**: `POST /user/shoppingCart/sub`

**请求头**:
```
Content-Type: application/json
token: 用户登录后获取的token
```

**请求体**（需要匹配remark才能正确减少）:
```json
{
    "dishId": 1,
    "dishFlavor": "微辣",
    "remark": "不要放花生"
}
```

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": null
}
```

---

## 4. 获取用户历史备注列表接口

**接口地址**: `GET /user/remark/list`

**请求头**:
```
token: 用户登录后获取的token
```

**预期响应**（下单后才会有数据）:
```json
{
    "code": 1,
    "msg": null,
    "data": [
        "不要放花生",
        "多放辣椒",
        "饭少一点"
    ]
}
```

---

## 5. 用户下单接口

**接口地址**: `POST /user/order/submit`

**请求头**:
```
Content-Type: application/json
token: 用户登录后获取的token
```

**请求体**:
```json
{
    "addressBookId": 1,
    "payMethod": 1,
    "remark": "订单整体备注：请尽快送达",
    "estimatedDeliveryTime": "2024-01-15 13:00:00",
    "deliveryStatus": 1,
    "tablewareNumber": 2,
    "tablewareStatus": 0,
    "packAmount": 2,
    "amount": 117.00
}
```

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": {
        "id": 1,
        "orderNumber": "1705291200000",
        "orderAmount": 117.00,
        "orderTime": "2024-01-15T12:30:00"
    }
}
```

---

## 6. 订单支付接口

**接口地址**: `PUT /user/order/payment`

**请求头**:
```
Content-Type: application/json
token: 用户登录后获取的token
```

**请求体**:
```json
{
    "orderNumber": "1705291200000",
    "payMethod": 1
}
```

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": {
        "nonceStr": "xxx",
        "packageStr": "xxx",
        "paySign": "xxx",
        "signType": "RSA",
        "timeStamp": "xxx"
    }
}
```

---

## 7. 管理端查询订单详情接口

**接口地址**: `GET /admin/order/details/{id}`

**请求头**:
```
token: 管理员登录后获取的token
```

**请求示例**: `GET /admin/order/details/1`

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": {
        "id": 1,
        "number": "1705291200000",
        "status": 2,
        "userId": 1,
        "addressBookId": 1,
        "orderTime": "2024-01-15T12:30:00",
        "checkoutTime": "2024-01-15T12:31:00",
        "payMethod": 1,
        "payStatus": 1,
        "amount": 117.00,
        "remark": "订单整体备注：请尽快送达",
        "phone": "13812345678",
        "address": "北京市朝阳区某某街道123号",
        "consignee": "张三",
        "orderDetailList": [
            {
                "id": 1,
                "name": "宫保鸡丁",
                "image": "https://example.com/gongbaojiding.jpg",
                "orderId": 1,
                "dishId": 1,
                "setmealId": null,
                "dishFlavor": "微辣",
                "number": 1,
                "amount": 28.00,
                "remark": "不要放花生"
            },
            {
                "id": 2,
                "name": "宫保鸡丁",
                "image": "https://example.com/gongbaojiding.jpg",
                "orderId": 1,
                "dishId": 1,
                "setmealId": null,
                "dishFlavor": "微辣",
                "number": 1,
                "amount": 28.00,
                "remark": "多放辣椒"
            },
            {
                "id": 3,
                "name": "鱼香肉丝",
                "image": "https://example.com/yuxiangrousi.jpg",
                "orderId": 1,
                "dishId": 2,
                "setmealId": null,
                "dishFlavor": "不辣",
                "number": 1,
                "amount": 26.00,
                "remark": null
            },
            {
                "id": 4,
                "name": "单人工作餐A",
                "image": "https://example.com/setmeal_a.jpg",
                "orderId": 1,
                "dishId": null,
                "setmealId": 1,
                "dishFlavor": null,
                "number": 1,
                "amount": 35.00,
                "remark": "饭少一点"
            }
        ],
        "orderDishes": "宫保鸡丁*1(备注:不要放花生);宫保鸡丁*1(备注:多放辣椒);鱼香肉丝*1;单人工作餐A*1(备注:饭少一点);"
    }
}
```

---

## 8. 管理端订单搜索接口

**接口地址**: `GET /admin/order/conditionSearch`

**请求头**:
```
token: 管理员登录后获取的token
```

**请求参数**:
- page: 1
- pageSize: 10
- status: 2 （可选：1待付款 2待接单 3已接单 4派送中 5已完成 6已取消）

**预期响应**:
```json
{
    "code": 1,
    "msg": null,
    "data": {
        "total": 1,
        "records": [
            {
                "id": 1,
                "number": "1705291200000",
                "status": 2,
                "userId": 1,
                "orderTime": "2024-01-15T12:30:00",
                "amount": 117.00,
                "phone": "13812345678",
                "consignee": "张三",
                "orderDishes": "宫保鸡丁*1(备注:不要放花生);宫保鸡丁*1(备注:多放辣椒);鱼香肉丝*1;单人工作餐A*1(备注:饭少一点);"
            }
        ]
    }
}
```

---

## 9. 验证用户备注历史

下单成功后，再次调用获取用户历史备注接口，应该能看到使用过的备注：

**接口地址**: `GET /user/remark/list`

**预期响应**（按使用次数排序）:
```json
{
    "code": 1,
    "msg": null,
    "data": [
        "不要放花生",
        "多放辣椒",
        "饭少一点"
    ]
}
```

---

## 10. 再来一单接口（验证备注是否保留）

**接口地址**: `POST /user/order/repetition/{id}`

**请求头**:
```
token: 用户登录后获取的token
```

**请求示例**: `POST /user/order/repetition/1`

**然后查看购物车**: `GET /user/shoppingCart/list`

**预期响应**（验证remark字段是否从订单详情复制过来）:
```json
{
    "code": 1,
    "msg": null,
    "data": [
        {
            "id": 5,
            "name": "宫保鸡丁",
            "image": "https://example.com/gongbaojiding.jpg",
            "userId": 1,
            "dishId": 1,
            "setmealId": null,
            "dishFlavor": "微辣",
            "number": 1,
            "amount": 28.00,
            "createTime": "2024-01-15T14:00:00",
            "remark": "不要放花生"
        },
        {
            "id": 6,
            "name": "宫保鸡丁",
            "image": "https://example.com/gongbaojiding.jpg",
            "userId": 1,
            "dishId": 1,
            "setmealId": null,
            "dishFlavor": "微辣",
            "number": 1,
            "amount": 28.00,
            "createTime": "2024-01-15T14:00:00",
            "remark": "多放辣椒"
        },
        {
            "id": 7,
            "name": "鱼香肉丝",
            "image": "https://example.com/yuxiangrousi.jpg",
            "userId": 1,
            "dishId": 2,
            "setmealId": null,
            "dishFlavor": "不辣",
            "number": 1,
            "amount": 26.00,
            "createTime": "2024-01-15T14:00:00",
            "remark": null
        },
        {
            "id": 8,
            "name": "单人工作餐A",
            "image": "https://example.com/setmeal_a.jpg",
            "userId": 1,
            "dishId": null,
            "setmealId": 1,
            "dishFlavor": null,
            "number": 1,
            "amount": 35.00,
            "createTime": "2024-01-15T14:00:00",
            "remark": "饭少一点"
        }
    ]
}
```

---

## 测试场景验证要点

1. **购物车商品区分**：相同菜品+相同口味+相同备注 才会合并数量
2. **备注持久化**：购物车remark → 订单详情remark 完整传递
3. **历史备注收集**：下单时自动收集非空备注到user_remark表
4. **历史备注查询**：按使用次数排序返回用户常用备注
5. **管理端可见**：订单详情和订单列表都显示菜品级别的备注
6. **再来一单**：备注信息从订单详情完整复制到购物车

---

## 数据库表验证SQL

```sql
-- 查看购物车备注
SELECT * FROM shopping_cart WHERE user_id = 1;

-- 查看订单详情备注
SELECT * FROM order_detail WHERE order_id = 1;

-- 查看用户备注历史
SELECT * FROM user_remark WHERE user_id = 1 ORDER BY use_count DESC;

-- 查看订单及菜品备注
SELECT o.id, o.number, o.remark as order_remark, 
       od.name, od.number, od.remark as dish_remark
FROM orders o
JOIN order_detail od ON o.id = od.order_id
WHERE o.id = 1;
```
