# CheckBox复选框

## 代码演示

### 基础用法

> 文字方向在右边
```dart
DSCheckbox(
  text: "复选框",
  checkboxDirection: DSCheckboxDirection.right,
),
```

> 文字方向在左边
```dart
DSCheckbox(
  text: "复选框",
  checkboxDirection: DSCheckboxDirection.left,
),
```

### 禁用状态
```dart
DSCheckbox(
  disable: false,
  text: "复选框",
),
DSCheckbox(
  check: true,
  disable: false,
  text: "复选框",
),
```

### 自定义形状
```dart
DSCheckbox(
  check: true,
  shape: DSCheckboxShape.square,
  text: "自定义形状",
),
```

### 自定义颜色
```dart
DSCheckbox(
  check: true,
  text: "自定义颜色",
  styles: DSCheckboxStyles(),
),
```

### 自定义大小
```dart
DSCheckbox(
  check: true,
  text: "自定义大小",
  styles: DSCheckboxStyles(),
),
```

### 自定义图标
```dart
DSCheckbox(
  check: true,
  text: "自定义图标",
  styles: DSCheckboxStyles(),
  checkedIcon: DSIcon(
    DSIcons.balancePay,
    size: 20,
  ),
  normalIcon: DSIcon(
    DSIcons.friends,
    size: 20,
  ),
),
```

### 禁用文本点击
```dart
DSCheckbox(
  check: true,
  text: "复选框",
  labelDisabled: false,
),
```

### 复选框组
```dart
DSCheckboxGroup(
  styles: DSCheckboxGroupStyles(),
  direction: DSCheckboxGroupDirection.horizontal,
  children: [
    DSCheckbox(
      check: true,
      text: "复选框",
    ),
    DSCheckbox(
      check: true,
      text: "复选框",
    ),
    DSCheckbox(
      check: true,
      text: "复选框",
    ),
    DSCheckbox(
      check: true,
      text: "复选框",
    ),
    DSCheckbox(
      check: true,
      text: "复选框",
    ),
    DSCheckbox(
      check: true,
      text: "复选框",
    ),
  ],
),
```

### 横向固定数量
```dart
DSCheckboxGroup(
  styles: DSCheckboxGroupStyles(),
  colNum: 3,
  direction: DSCheckboxGroupDirection.horizontal,
  children: [
    DSCheckbox(
      text: "复选框",
    ),
    DSCheckbox(
      text: "复选框",
    ),
    DSCheckbox(
      text: "复选框",
    ),
    DSCheckbox(
      text: "复选框",
    ),
    DSCheckbox(
      text: "复选框",
    ),
    DSCheckbox(
      text: "复选框",
    ),
  ],
),
```

## API

## DSCheckbox属性

### DSCheckbox属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| text | 复选框文字 | String | - | 
| disable | 是否可用 | bool | `true` |
| labelDisabled | 文字是否可点击 | bool | `true` |
| check | 是否选中 | bool | `false` |
| checkedIcon | 选中图标 | DSIcon | - |
| normalIcon | 未选中图标 | DSIcon | - |
| shape | 图标形状 ,圆形,方形, 可选值为 `circle`, `square` | DSCheckboxShape | `circle` |
| checkboxDirection | 文字方向, 可选值为 `left`, `right` | DSCheckboxDirection | `left` |

### DSCheckbox样式主题

| 参数 | 说明 | 类型 | 
| --- | --- | --- |
| styles | 样式 | DSCheckboxStyles |


### DSCheckbox事件

| 事件名 | 说明 | 回调函数 |
| --- | --- | --- |
| onPress | 点击后回调 | - |
| onChange | 选中回调 | - |

## DSCheckboxGroup属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| max | 最大可选, 默认为0, 不限制 | int | `0` |
| disabled | 是否可用 | bool | `true` |
| checkList | 选中状态列表 | List<bool?> | - |
| children | 子组件 | List<DSCheckbox> | - |
| direction | 复选框方向, 可选值有 `horizontal`, `vertical` | DSCheckboxGroupDirection | `vertical` |
| colNum | 每行显示数量 | int | `1` |

### DSCheckboxGroup属性样式主题
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| styles | 样式 | DSCheckboxGroupStyles |


### DSCheckboxGroup事件
| 事件名 | 说明 | 回调函数 |
| --- | --- | --- |
| onChange | 复选框选中状态改变回调 | - |

