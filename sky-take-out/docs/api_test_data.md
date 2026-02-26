# 购物车功能增强 - 接口测试数据

## 一、添加菜品到购物车（带口味、数量和备注）

### 请求
```
POST /user/shoppingCart/add
Content-Type: application/json
```

### 请求体示例

#### 1. 添加菜品（带口味、数量和备注）
```json
{
    "dishId": 1,
    "dishFlavor": "中辣",
    "number": 2,
    "remark": "少放盐，多放葱花"
}
```

#### 2. 添加菜品（仅带数量，无备注）
```json
{
    "dishId": 2,
    "dishFlavor": "不辣",
    "number": 3
}
```

#### 3. 添加套餐（带数量和备注）
```json
{
    "setmealId": 1,
    "number": 1,
    "remark": "不要香菜"
}
```

#### 4. 添加菜品（使用历史备注）
```json
{
    "dishId": 3,
    "dishFlavor": "微辣",
    "number": 1,
    "remark": "打包带走"
}
```

---

## 二、查看购物车

### 请求
```
GET /user/shoppingCart/list
```

### 响应示例
```json
{
    "code": 1,
    "msg": null,
    "data": [
        {
            "id": 1,
            "name": "水煮鱼",
            "userId": 1,
            "dishId": 1,
            "setmealId": null,
            "dishFlavor": "中辣",
            "number": 2,
            "amount": 68.00,
            "image": "https://example.com/fish.jpg",
            "remark": "少放盐，多放葱花",
            "createTime": "2024-01-15T10:30:00"
        },
        {
            "id": 2,
            "name": "宫保鸡丁",
            "userId": 1,
            "dishId": 2,
            "setmealId": null,
            "dishFlavor": "不辣",
            "number": 3,
            "amount": 38.00,
            "image": "https://example.com/chicken.jpg",
            "remark": null,
            "createTime": "2024-01-15T10:31:00"
        }
    ]
}
```

---

## 三、历史备注相关接口

### 1. 获取历史备注列表

#### 请求
```
GET /user/remarkHistory/list
```

#### 响应示例
```json
{
    "code": 1,
    "msg": null,
    "data": [
        {
            "id": 1,
            "userId": 1,
            "remark": "少放盐，多放葱花",
            "useCount": 5,
            "createTime": "2024-01-01T10:00:00",
            "updateTime": "2024-01-15T10:30:00"
        },
        {
            "id": 2,
            "userId": 1,
            "remark": "打包带走",
            "useCount": 3,
            "createTime": "2024-01-02T11:00:00",
            "updateTime": "2024-01-14T12:00:00"
        },
        {
            "id": 3,
            "userId": 1,
            "remark": "不要香菜",
            "useCount": 2,
            "createTime": "2024-01-03T09:00:00",
            "updateTime": "2024-01-13T15:00:00"
        }
    ]
}
```

### 2. 保存备注到历史记录

#### 请求
```
POST /user/remarkHistory/save
Content-Type: application/json
```

#### 请求体
```json
"这是新的备注内容"
```

#### 响应
```json
{
    "code": 1,
    "msg": null,
    "data": null
}
```

### 3. 删除历史备注

#### 请求
```
DELETE /user/remarkHistory/{id}
```

#### 响应
```json
{
    "code": 1,
    "msg": null,
    "data": null
}
```

---

## 四、管理端查看订单详情

### 请求
```
GET /admin/order/details/{id}
```

### 响应示例
```json
{
    "code": 1,
    "msg": null,
    "data": {
        "id": 1,
        "number": "1705301400000",
        "status": 2,
        "userId": 1,
        "addressBookId": 1,
        "orderTime": "2024-01-15T12:00:00",
        "checkoutTime": null,
        "payMethod": 1,
        "payStatus": 1,
        "amount": 144.00,
        "remark": null,
        "userName": "张三",
        "phone": "13800138000",
        "address": "北京市朝阳区xxx街道xxx小区",
        "consignee": "李四",
        "orderDetailList": [
            {
                "id": 1,
                "name": "水煮鱼",
                "orderId": 1,
                "dishId": 1,
                "setmealId": null,
                "dishFlavor": "中辣",
                "number": 2,
                "amount": 68.00,
                "image": "https://example.com/fish.jpg",
                "remark": "少放盐，多放葱花"
            },
            {
                "id": 2,
                "name": "宫保鸡丁",
                "orderId": 1,
                "dishId": 2,
                "setmealId": null,
                "dishFlavor": "不辣",
                "number": 3,
                "amount": 38.00,
                "image": "https://example.com/chicken.jpg",
                "remark": null
            }
        ]
    }
}
```

---

## 五、完整业务流程测试

### 步骤1: 用户添加菜品到购物车（带备注）
```json
POST /user/shoppingCart/add
{
    "dishId": 1,
    "dishFlavor": "中辣",
    "number": 2,
    "remark": "少放盐，多放葱花"
}
```

### 步骤2: 用户查看购物车
```
GET /user/shoppingCart/list
```

### 步骤3: 用户获取历史备注（可选择使用）
```
GET /user/remarkHistory/list
```

### 步骤4: 用户下单
```json
POST /user/order/submit
{
    "addressBookId": 1,
    "payMethod": 1,
    "remark": "尽快送达"
}
```

### 步骤5: 管理端查看订单详情
```
GET /admin/order/details/1
```
管理端可以看到用户下单的菜品信息，包括：
- 菜品名称
- 口味（dishFlavor）
- 数量
- 备注

---

## 六、测试场景说明

### 场景1: 相同菜品不同备注
用户可以添加同一菜品多次，每次使用不同的备注，系统会将它们作为不同的购物车项处理。

```json
// 第一次添加
{
    "dishId": 1,
    "dishFlavor": "中辣",
    "number": 1,
    "remark": "少放盐"
}

// 第二次添加（同一菜品，不同备注）
{
    "dishId": 1,
    "dishFlavor": "中辣",
    "number": 1,
    "remark": "多放辣椒"
}
```
结果：购物车中会有两条记录

### 场景2: 相同菜品相同口味无备注
```json
// 第一次添加
{
    "dishId": 1,
    "dishFlavor": "中辣",
    "number": 2
}

// 第二次添加
{
    "dishId": 1,
    "dishFlavor": "中辣",
    "number": 3
}
```
结果：购物车中只有一条记录，数量累加为5

### 场景3: 历史备注自动更新
当用户下单时，系统会自动将备注保存到历史备注表中：
- 如果备注已存在，则增加使用次数
- 如果备注不存在，则新增记录
