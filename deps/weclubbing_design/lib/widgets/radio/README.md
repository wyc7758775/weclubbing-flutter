# Radio单选框

## 代码演示

### 基础用法
```dart
DSRadioGroup(
  optionList: ["单选框1", "单选框2"],
),
```
![img.png](img.png)


### 水平排列
```dart
DSRadioGroup(
  ///设置direction属性
  direction: DSRadioGroupDirection.horizontal,
  optionList: ["单选框1", "单选框2"],
),
```
![img_1.png](img_1.png)

### 禁用状态
```dart
DSRadioGroup(
  direction: DSRadioGroupDirection.horizontal,
  ///设置disabled为false
  disabled: false,
  optionList: ["单选框1", "单选框2"],
),
```
![img_2.png](img_2.png)

### 自定义形状
```dart
DSRadioGroup(
  /// 设置shape属性
  shape: DSRadioShape.square,
  optionList: ["单选框1", "单选框2"],
),
```
![img_3.png](img_3.png)

### 自定义颜色
```dart
DSRadioGroup(
  styles: DSRadioGroupStyles(),
  optionList: ["单选框1", "单选框2"],
),
```


### 自定义大小
```dart
DSRadioGroup(
  styles: DSRadioGroupStyles(),
  optionList: ["单选框1", "单选框2"],
),
```

### 自定义图标
```dart
DSRadioGroup(
  checkedIcon: const DSIcon(
    DSIcons.smileComment,
    size: 20,
  ),
  normalIcon: const DSIcon(
    DSIcons.medalO,
    size: 20,
  ),
  optionList: ["单选框1", "单选框2"],
),
```
![img_4.png](img_4.png)

### 禁用文本点击
```dart
DSRadioGroup(
  /// 设置labelDisabled为false
  labelDisabled: false,
  optionList: ["单选框1", "单选框2"],
),
```
![img_5.png](img_5.png)

### 横向固定数量
```dart
DSRadioGroup(
  ///设置colNum属性
  colNum: 3,
  optionList: ["单选框1", "单选框2", "单选框3", "单选框4", "单选框5", "单选框6"],
),
```
![img_6.png](img_6.png)

## API

| 参数 | 说明 | 类型 | 默认值 | 
| --- | --- | --- |--- |
| text | 单选框文字 | String | - |
| disable | 是否可用 | bool | `true` | 
| labelDisable | 文字是否可点击 | bool | - |
| checked | 是否选中 | bool | - |
| checkedIcon | 选中图标 | DSIcon | - | 
| normalIcon | 未选中图标 | DSIcon | - | 
| shape | 图标形状 ，圆形，方形 | DSRadioShape | - |
| radioDirection | 文字方向, 可选值有 `left`(文字在左), `right`(文字在右) | DSRadioDirection | `DSRadioDirection.left` |

### Radio主题
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| styles | 自定义样式 | DSRadioStyles |

### Radio事件
| 事件名 | 说明 | 类型 | 回调函数 |
| --- | --- | --- | --- |
| onPress | 点击后回调 | VoidCallback | - |
| onChange | 选中回调 | Function(bool?) | - |
