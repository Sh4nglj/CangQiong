# 购物车和订单功能接口测试数据

## 1. 添加购物车接口

**接口：** `POST /user/shoppingCart/add`

**Content-Type:** `application/json`

**Request Headers:**
```
token: 用户登录后的JWT token
```

### 测试用例 1.1：添加菜品到购物车（带口味、数量和备注）
```json
{
  "dishId": 1,
  "dishFlavor": "微辣",
  "number": 2,
  "remark": "少放盐不要辣"
}
```

### 测试用例 1.2：添加菜品到购物车（只有数量）
```json
{
  "dishId": 2,
  "number": 1
}
```

### 测试用例 1.3：添加套餐到购物车（带备注）
```json
{
  "setmealId": 1,
  "number": 1,
  "remark": "打包带走"
}
```

### 测试用例 1.4：添加相同菜品但不同备注（应创建新购物车记录）
```json
{
  "dishId": 1,
  "dishFlavor": "微辣",
  "number": 1,
  "remark": "多放辣要加香菜"
}
```

---

## 2. 查看购物车接口

**接口：** `GET /user/shoppingCart/list`

**Request Headers:**
```
token: 用户登录后的JWT token
```

### 响应示例：
```json
{
  "code": 1,
  "msg": null,
  "data": [
    {
      "id": 1,
      "name": "宫保鸡丁",
      "userId": 1,
      "dishId": 1,
      "setmealId": null,
      "dishFlavor": "微辣",
      "number": 2,
      "amount": 38.00,
      "image": "/images/dish/gongbaojiding.jpg",
      "remark": "少放盐不要辣",
      "createTime": "2026-02-26T12:00:00"
    },
    {
      "id": 2,
      "name": "鱼香肉丝",
      "userId": 1,
      "dishId": 2,
      "setmealId": null,
      "dishFlavor": null,
      "number": 1,
      "amount": 32.00,
      "image": "/images/dish/yuxiangrousi.jpg",
      "remark": null,
      "createTime": "2026-02-26T12:01:00"
    }
  ]
}
```

---

## 3. 删除购物车中的一个商品

**接口：** `POST /user/shoppingCart/sub`

**Content-Type:** `application/json`

**Request Headers:**
```
token: 用户登录后的JWT token
```

### 测试用例 3.1：减少菜品数量
```json
{
  "dishId": 1,
  "dishFlavor": "微辣",
  "remark": "少放盐不要辣"
}
```

### 测试用例 3.2：减少套餐数量
```json
{
  "setmealId": 1,
  "remark": "打包带走"
}
```

---

## 4. 清空购物车接口

**接口：** `DELETE /user/shoppingCart/clean`

**Request Headers:**
```
token: 用户登录后的JWT token
```

### 响应示例：
```json
{
  "code": 1,
  "msg": null,
  "data": null
}
```

---

## 5. 获取历史备注接口

**接口：** `GET /user/remark/history`

**Request Headers:**
```
token: 用户登录后的JWT token
```

### 响应示例：
```json
{
  "code": 1,
  "msg": null,
  "data": [
    "少放盐不要辣",
    "多放辣要加香菜",
    "打包带走",
    "不要葱蒜",
    "米饭多一点"
  ]
}
```

---

## 6. 用户下单接口

**接口：** `POST /user/order/submit`

**Content-Type:** `application/json`

**Request Headers:**
```
token: 用户登录后的JWT token
```

### 测试用例 6.1：提交订单
```json
{
  "addressBookId": 1,
  "payMethod": 1,
  "amount": 100.00,
  "remark": "请尽快送达"
}
```

---

## 7. 查看订单详情接口（C端）

**接口：** `GET /user/order/detail/{id}`

**Request Headers:**
```
token: 用户登录后的JWT token
```

### 响应示例：
```json
{
  "code": 1,
  "msg": null,
  "data": {
    "id": 1,
    "number": "1234567890123",
    "status": 2,
    "userId": 1,
    "addressBookId": 1,
    "orderTime": "2026-02-26T12:05:00",
    "checkoutTime": "2026-02-26T12:05:30",
    "payMethod": 1,
    "payStatus": 1,
    "amount": 100.00,
    "remark": "请尽快送达",
    "phone": "13800138000",
    "address": "XX街道XX号",
    "consignee": "张三",
    "cancelReason": null,
    "rejectionReason": null,
    "cancelTime": null,
    "estimatedDeliveryTime": "2026-02-26T12:35:00",
    "deliveryStatus": 1,
    "deliveryTime": null,
    "packAmount": 2,
    "tablewareNumber": 1,
    "tablewareStatus": 1,
    "orderDetailList": [
      {
        "id": 1,
        "name": "宫保鸡丁",
        "orderId": 1,
        "dishId": 1,
        "setmealId": null,
        "dishFlavor": "微辣",
        "number": 2,
        "amount": 38.00,
        "image": "/images/dish/gongbaojiding.jpg",
        "remark": "少放盐不要辣"
      },
      {
        "id": 2,
        "name": "鱼香肉丝",
        "orderId": 1,
        "dishId": 2,
        "setmealId": null,
        "dishFlavor": null,
        "number": 1,
        "amount": 32.00,
        "image": "/images/dish/yuxiangrousi.jpg",
        "remark": null
      }
    ]
  }
}
```

---

## 8. 管理端查询订单详情接口

**接口：** `GET /admin/order/details/{id}`

**Request Headers:**
```
token: 管理员登录后的JWT token
```

### 响应示例：
```json
{
  "code": 1,
  "msg": null,
  "data": {
    "id": 1,
    "number": "1234567890123",
    "status": 3,
    "userId": 1,
    "addressBookId": 1,
    "orderTime": "2026-02-26T12:05:00",
    "checkoutTime": "2026-02-26T12:05:30",
    "payMethod": 1,
    "payStatus": 1,
    "amount": 100.00,
    "remark": "请尽快送达",
    "phone": "13800138000",
    "address": "XX街道XX号",
    "consignee": "张三",
    "cancelReason": null,
    "rejectionReason": null,
    "cancelTime": null,
    "estimatedDeliveryTime": "2026-02-26T12:35:00",
    "deliveryStatus": 1,
    "deliveryTime": null,
    "packAmount": 2,
    "tablewareNumber": 1,
    "tablewareStatus": 1,
    "orderDetailList": [
      {
        "id": 1,
        "name": "宫保鸡丁",
        "orderId": 1,
        "dishId": 1,
        "setmealId": null,
        "dishFlavor": "微辣",
        "number": 2,
        "amount": 38.00,
        "image": "/images/dish/gongbaojiding.jpg",
        "remark": "少放盐不要辣"
      },
      {
        "id": 2,
        "name": "鱼香肉丝",
        "orderId": 1,
        "dishId": 2,
        "setmealId": null,
        "dishFlavor": null,
        "number": 1,
        "amount": 32.00,
        "image": "/images/dish/yuxiangrousi.jpg",
        "remark": null
      }
    ],
    "orderDishes": "宫保鸡丁*2;鱼香肉丝*1;"
  }
}
```

---

## 9. 管理端订单搜索接口

**接口：** `GET /admin/order/conditionSearch`

**Query Parameters:**
```
page: 1
pageSize: 10
number: (可选)
phone: (可选)
status: (可选) 1-6
beginTime: (可选)
endTime: (可选)
```

**Request Headers:**
```
token: 管理员登录后的JWT token
```

### 响应示例：
```json
{
  "code": 1,
  "msg": null,
  "data": {
    "total": 1,
    "records": [
      {
        "id": 1,
        "number": "1234567890123",
        "status": 3,
        "userId": 1,
        "addressBookId": 1,
        "orderTime": "2026-02-26T12:05:00",
        "checkoutTime": "2026-02-26T12:05:30",
        "payMethod": 1,
        "payStatus": 1,
        "amount": 100.00,
        "remark": "请尽快送达",
        "phone": "13800138000",
        "address": "XX街道XX号",
        "consignee": "张三",
        "cancelReason": null,
        "rejectionReason": null,
        "cancelTime": null,
        "estimatedDeliveryTime": "2026-02-26T12:35:00",
        "deliveryStatus": 1,
        "deliveryTime": null,
        "packAmount": 2,
        "tablewareNumber": 1,
        "tablewareStatus": 1,
        "orderDishes": "宫保鸡丁*2(备注:少放盐不要辣);鱼香肉丝*1;"
      }
    ]
  }
}
```

---

## 10. 再来一单接口

**接口：** `POST /user/order/repetition/{id}`

**Request Headers:**
```
token: 用户登录后的JWT token
```

### 响应示例：
```json
{
  "code": 1,
  "msg": null,
  "data": null
}
```

> 调用后，之前的订单详情（包括每个菜品的备注）会被重新添加到购物车中。

---

## 测试场景总结

### 场景1：完整购物流程
1. 调用 `/user/remark/history` 获取历史备注（首次使用可能为空）
2. 调用 `/user/shoppingCart/add` 添加菜品到购物车，包含：
   - 口味选择
   - 数量指定
   - 备注信息（可从历史记录选择或输入新备注）
3. 调用 `/user/shoppingCart/list` 查看购物车，确认商品和备注
4. 调用 `/user/order/submit` 提交订单
5. 调用 `/user/order/detail/{id}` 查看订单详情，确认每个菜品的备注信息

### 场景2：管理端查看订单
1. 调用 `/admin/order/conditionSearch` 搜索订单
2. 调用 `/admin/order/details/{id}` 查看订单详情
3. 在 `orderDetailList` 中可以看到每个菜品的备注信息
