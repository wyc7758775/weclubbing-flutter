# Component组件使用指南

## 常用组件

### 文字
```dart
Text(
    '文字',
    style: TextStyle(
        fontSize: 16.0,
        color: Colors.black,
    ),
    // ...忽略
)
```

### 输入框
```dart
TextFeild(
    // ...忽略
)
```

### 图标
```dart
Icon(
    Icons.close,
    size: 16.0,
    color: Colors.black,
    // ...忽略
)
```

### 图片
```dart
// 网络图片
DSImage.network(
    'url',
    width: 100,
    height: 100,
    // ...忽略
)

// 静态图片
DSImage.asset(
    'name',
    width: 100,
    height: 100,
    // ...忽略
)

// 本地图片
DSImage.file(
    file,
    width: 100,
    height: 100,
    // ...忽略
)
```

### 点击长按
```dart
// 点击
DSTouchable(
    onPress: handlePress,
    child: Text(
        data: 'Touchable press',
    ),
)
GestureDetector(
    onTap: handlePress,
    child: Text(
        data: 'GestureDetector press',
    ),
)

// 长按
DSTouchable(
    onLongPress: handleLongPress,
    child: Text(
        data: 'Touchable long press',
    ),
)
GestureDetector(
    onLongPress: handleLongPress,
    child: Text(
        data: 'GestureDetector long press',
    ),
)
```

### 按钮
```dart
DSButton(
    text: "按钮",
    onPress: () {},
)
```

### 单元格
```dart
DSCellGroup(
    title: '单元格组',
    children: [
        DSCell(
            title: '单元格',
            value: '内容',
        ),
    ],
)
```

### 轻提示
```dart
DSToast.show(text: '加载中...', type: DSToastType.loading);
DSToast.show(text: '文本提示', position: DSToastPosition.center);
```

### 数据加载
```dart
// 普通加载
DSLoader(
    request: _request,
    builder: (_) => Container(
        color: Colors.blue,
        alignment: Alignment.center,
        child: Text('加载成功'),
    ),
)

// 刷新加载
DSLoader.withRefresher(
    controller: _loaderController,
    request: _request,
    builder: (_) => Column(
        children: [
            Container(
                color: Colors.green,
                child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                            DSButton(text: '重置', onPress: _reset),
                            DSButton(text: '空', onPress: _empty),
                            DSButton(text: '错误', onPress: _error),
                            DSButton(text: '自定义错误', onPress: _customError，
                        ),
                    ],
                ),
            ),
        ],
    ),
),
```

### 分页列表
```dart
// 分页数据加载函数
Future<DSListRequestNetworkResult<ListItemInfoModel>> _getData(int page) async {
    final List<ListItemInfoModel> data = [];
    List.generate(
        limit,
        (index) => data.add(ListItemInfoModel(value: index + (page - 1) * limit)),
    );
    await Future<void>.delayed(const Duration(seconds: 1));
    return DSListRequestNetworkResult<ListItemInfoModel>(
        noMore: page >= pageCount,
        data: data,
    );
}

// 列表单项
Widget _itemBuilder(ListItemInfoModel? item, int index) {
    return Container();
}

// 单列表
DSList<ListItemInfoModel>.list(
    // 必传
    requestNetworkData: _getData,
    // 必传
    itemBuilder: _itemBuilder,
    // 头部，可不传
    header: _header,
    // 尾部，可不传
    footer: _footer,
)

// 宫格列表
DSList<ListItemInfoModel>.grid(
    requestNetworkData: _getData,
    itemBuilder: _itemBuilder,
    // 列数
    gridCrossAxisCount: 2,
)

// 瀑布流列表
DSList<ListItemInfoModel>.waterfallFlow(
    requestNetworkData: _getData,
    itemBuilder: _itemBuilder,
    // 列数
    waterfallFlowCrossAxisCount: 2,
)

// 自定义列表
DSList<ListItemInfoModel>.custom(
    requestNetworkData: _getData,
    // 自定义列表实现，可任意嵌套CustomScrollView等
    customBuilder: _customBuilder,
)
```