# Rate评分

## 代码演示

### 基础用法
```dart
DSRate(
  rate: 3.0,
),
```
![img.png](img.png)

### 自定义图标
```dart
DSRate(
  rate: 3.9,
  selectedImage: const DSIcon(
    DSIcons.share,
    size: 25,
  ),
  unSelectedImage: const DSIcon(
    DSIcons.shareO,
    size: 25,
  ),
),
```

![img_1.png](img_1.png)

### 自定义样式
```dart
DSRate(
  rate: 3.2,
  styles: DSRateStyles(
      theme: DSRateTheme(
    size: 30,
    selectedColor: Colors.blue,
    unSelectedColor: Colors.green,
    spacing: 15,
  )),
),
```
![img_2.png](img_2.png)

### 半星
```dart
DSRate(
  rate: 3.2,
  /// 设置allowHalf属性为true
  allowHalf: true,
),
```
![img_3.png](img_3.png)

### 自定义数量
```dart
DSRate(
  rate: 3.2,
  /// 设置max的属性为7
  max: 7,
  /// 允许半星
  allowHalf: true,
),
```
![img_4.png](img_4.png)

### 禁用状态
```dart
DSRate(
  rate: 3.2,
  /// 设置disable属性为false
  disable: false,
),
```
![img_5.png](img_5.png)

### 只读状态
```dart
DSRate(
  rate: 3.2,
  /// 设置readOnly的属性为true
  readOnly: true,
),
```
![img_6.png](img_6.png)

### 监听change事件
```dart
DSRate(
  rate: 3.2,
  onChange: (rate) {
    DSToast.showmessage(rate.toString());
  },
),
```

## API

### rate基本属性
| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| max | 最大数量 | int | `5` |
| rate | 分数 | double | `0` |
| selectedImage | 选中图标 | Widget | - |
| unSelectedImage | 未选中图标 | Widget | - |
| disable | 禁用 | bool | `true` |
| readOnly | 只读 | bool | `false` |
| allowHalf | 是否半星 | bool | `false` |

### rate主题样式
| 参数 | 说明 | 类型 | 
| --- | --- | --- |
| styles | 自定义主题 | DSRateStyles |

### rate事件
| 事件名 | 说明 | 类型 | 回调函数 |
| --- | --- | --- | --- |
| onChange | 监听分数改变 | Function(double?) | - | 