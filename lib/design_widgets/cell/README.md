# Cell单元格

## 代码演示



## Api

---

## Cell
Cell单元格APi属性

## Cell代码演示

基础用法
```dart
final children = <Widget>[
  DSCell(
    title: '单元格',
    value: '内容'
  ),
  DSCell(
    title: '单元格',
    value: '内容',
    label: '描述信息'
  )
];
```
![img_2.png](img_2.png)

---

系统自带展示图标
```dart
final children = <Widget>[
  DSCell(
    leftIcon: Icons.ac_unit,
    title: '单元格',
    value: '内容',
    label: '描述信息',
  )
];
```
![img_9.png](img_9.png)

自己封装展示图标
```dart
final children = <Widget>[
  DSCell(
    leftIcon: DSIcons.locationO,
    title: '单元格',
    value: '内容',
    label: '描述信息',
  )
];
```
![img_3.png](img_3.png)

---

只设置 Value
```dart
final children = <Widget>[
  DSCell(
    value: '内容'
  )
];
```
![img_4.png](img_4.png)

---

展示箭头
```dart
final children = <Widget>[
  DSCell(
    title: '单元格',
    arrowDirection: CellArrowDirection.right,
    onPress: () {}
  ),
  DSCell(
    title: '单元格',
    value: '内容',
    arrowDirection: CellArrowDirection.right,
    onPress: () {}
  ),
  DSCell(
    title: '单元格',
    value: '内容',
    arrowDirection: CellArrowDirection.down,
    onPress: () {}
  ),
];
```
![img_5.png](img_5.png)

---

垂直居中
```dart
final children = <Widget>[
  DSCell(
    title: '单元格',
    value: '内容',
    label: '描述信息',
    center: true
      );
];
```
![img_6.png](img_6.png)

---

单元格大小
```dart
final children = <Widget>[
  DSCell(
    size: CellSize.large,
    title: '单元格',
    value: '内容',
    label: '描述信息'
  )
];
```
![img_7.png](img_7.png)

---

使用点击事件
```dart
final children = <Widget>[
  DSCell(
    title: '单元格',
    value: '内容',
    onPress: () {
      print('这是Cell单元格!');
    }
  )
];
```

自定义左侧标题组件
```dart

/// 自定义左侧组件
Widget titleWidgetDemo() {
  return DSTextView(
    text: '自定义左边组件',
    styles: DSTextViewStyles(
      color: Colors.red,
    ),
  );
}

final children = <Widget>[
  DSCell(
    titleWidget: titleWidgetDemo(),
    value: '内容'
  )
];
```
![img_8.png](img_8.png)

---

### Cell属性列表

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| title | 左侧标题 | String | - |
| titleWidget | 左侧标题组件 | Widget | - |
| value | 右侧内容 | String | - |
| valueWidget | 右侧内容组件 | Widget | - |
| label | 标题下方的描述信息 | String | - |
| labelWidget | 标题下方的描述组件 | Widget | - |
| size | 单元格大小, 可选值为 `normal`, `large` | CellSize | `normal` |
| leftIcon | 左侧图标 | IconData | - |
| leftIconWidget | 左侧图标组件 | Widget | - |
| rightIcon | 右侧图标 | IconData | - |
| rightIconWidget | 右侧图标组件 | Widget | - |
| border | 是否显示内边距 | bool | `true` |
| center | 是否使内容垂直居中 | bool | `center` |
| arrowDirection | 箭头方向 | CellArrowDirection |  |


### Cell事件列表

| 事件名 | 说明 | 回调参数 |
| --- | --- | --- |
| onPress | 点击事件 |  |
| onLongPress | 长按事件 |  |

### Cell主题列表

| 参数 | 说明 | 类型 |
|---|---|---|
| theme | 自定义主题 | DSCellTheme |


### Cell样式列表

| 参数 | 说明 | 类型 |
|---|---|---|
| styles | 自定义样式 | DSCellStyles |

---

## CellGroup

## CellGroup代码演示

```dart
DSCellGroup(
  title: '展示图标',
  children: [
    DSCell(
      leftIcon: DSIcons.locationO,
      title: '单元格',
      value: '内容',
      label: '描述信息',
    )
  ],
)
```

## API

CellGroup单元格组API属性

### CellGroup属性列表
| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | :---: |
| title | 分组标题 | String | - |
| titleWidget | 分组标题组件 | Widget | - |
| border | 是否显示外边框 | bool | `true` |
| children | 子集 | List<Widget> | - |

### CellGroup主题列表
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| theme | 主题 | DSCellGroupTheme |

### CellGroup样式列表
| 参数 | 说明 | 类型 |
| --- | --- | --- |
| styles | 自定义样式 | DSCellGroupStyles |
