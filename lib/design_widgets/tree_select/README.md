# DSTreeSelect 分类选择

### 介绍

分类选择用于分类选择

### 引入

```dart

import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 单选模式

```dart
final child = DSTreeSelect(
  items: [
    DSTreeSelectItem(title: "浙江浙江浙江浙江浙江浙江浙江浙江",items: [DSTreeSelectItem(title: "杭州",),DSTreeSelectItem(title: "温州",),DSTreeSelectItem(title: "宁波",),DSTreeSelectItem(title: "义务",disable: false)]),
    DSTreeSelectItem(title: "江苏",items: [DSTreeSelectItem(title: "南京",),DSTreeSelectItem(title: "无锡",),DSTreeSelectItem(title: "徐州",),DSTreeSelectItem(title: "苏州",)]),
    DSTreeSelectItem(title: "福建",items: [],disable: false),
    ],
);
```
### 多选模式
通过 multiple 属性将分类选择器设置为多选模式。多选模式可以选择多个属性。
```dart
final child = DSTreeSelect(
  multiple: true,
  items: [
    DSTreeSelectItem(title: "浙江浙江浙江浙江浙江浙江浙江浙江",items: [DSTreeSelectItem(title: "杭州",),DSTreeSelectItem(title: "温州",),DSTreeSelectItem(title: "宁波",),DSTreeSelectItem(title: "义务",disable: false)]),
    DSTreeSelectItem(title: "江苏",items: [DSTreeSelectItem(title: "南京",),DSTreeSelectItem(title: "无锡",),DSTreeSelectItem(title: "徐州",),DSTreeSelectItem(title: "苏州",)]),
    DSTreeSelectItem(title: "福建",items: [],disable: false),
    ],
);
```
### 自定义内容
通过 view 属性可自定义内容展示（使用view需要导入view相关库）
```dart
import 'package:weclubbing/design_widgets/view/view.dart';
import 'package:weclubbing/design_widgets/view/view_styles.dart';
import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
final child = DSTreeSelect(
  multiple: true,
  items: [
     DSTreeSelectItem(title: "分组1",view: Image.network("https://images.tmtpost.com/uploads/images/2019/05/20190515105802283.jpg")),
     DSTreeSelectItem(title: "分组2",view: Image.network("https://s.glen.cn/Upload/r1/054101015C8C827D8B6C068C230A8725.jpg")),
    ],
);
```
### 徽标提示
通过 dot 属性可设置徽标点提示，badge 属性可设置徽标数字提示。
```dart
final child = DSTreeSelect(
  multiple: true,
  items: [
      DSTreeSelectItem(title: "浙江",dot: true,items: [DSTreeSelectItem(title: "杭州",),DSTreeSelectItem(title: "温州",),DSTreeSelectItem(title: "宁波",),DSTreeSelectItem(title: "义务")]),
      DSTreeSelectItem(title: "江苏",badge: 3,items: [DSTreeSelectItem(title: "南京",),DSTreeSelectItem(title: "无锡",),DSTreeSelectItem(title: "徐州",),DSTreeSelectItem(title: "苏州",)]),
      ],
);
```

## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| items | 分类选项 | _List<DSTreeSelectItem>_ | - |
| multiple | 是否可以多选 | _bool_ | `false` |
| active | 初始显示 | _int_ | `0` |
| max | 右侧最大选中个数 ,为0 时不限制 | _int_ |`0` |
| styles | 样式 | _DSTreeSelectStyles_ | - |

### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| clickNav | 点击左侧导航触发 | - |
| clickItem | 点击右侧选择项触发 | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。
| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| leftLabelSize | 16.0 | 左选项字体大小 |
| leftLabelColor | _themeColors.black | 左选项字体颜色 |
| rightLabelSize | 16.0 | 右选项字体大小 |
| rightLabelColor | _themeColors.black | 右选项字体颜色 |
| activeBackgroundColor | _themeColors.white | 左选项激活颜色 |
| backgroundColor |  _themeColors.gray_2 | 左选项背景颜色 |
| activeColor | _themeColors.red | 选中颜色 |
| disableColor |  _themeColors.gray_4 | 禁用颜色 |
| iconSize | 20.0 | 图标大小 |
| indicatorWidth | 5.0 | 指示器宽 |
| indicatorHeight | 25.0 | 指示器高 |
| leftItemHeight | 60.0 | 左选项高 |
| rightItemHeight | 60.0 | 右选项高 |
| paddingHorizontal | 15.0 | 右选项水平padding |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| containerStyles | _DSViewStyles_ | 外层样式 |
| leftContainerStyles | _DSViewStyles_ | 左选项样式 |
| leftItemContainerStyles | _DSViewStyles_ | 左选项Item样式 |
| leftItemStyles | _DSTextViewStyles_ | 左选项文字样式 |
| indicatorStyles | _DSViewStyles_ | 指示器样式 |
| rightContainerStyles | _DSViewStyles_ | 右选项样式 |
| rightItemContainerStyles | _DSViewStyles_ | 右选项Item样式 |
| rightItemStyles | _DSTextViewStyles_ | 右选项文字样式 |
