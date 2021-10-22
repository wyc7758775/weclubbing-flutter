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