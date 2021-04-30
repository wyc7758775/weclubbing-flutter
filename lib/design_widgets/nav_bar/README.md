# DSNavBar 导航栏

### 介绍

头部导航栏，用于导航

### 引入

```dart
import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

基础导航栏包括标题、返回按钮
```dart
final children = <Widget>[
  DSNavBar(
    title: 'NavBar 导航栏',
    leftArrow: true,
    leftText: "返回",
    rightText: "按钮",
    onPressLeft: () {},
  ),
];
```
### 自定义左侧按钮

通过 rightWidget 属性自定义右侧Icon ； onPressLeft 属性自定义左侧返回事件
```dart
final children = <Widget>[  
  DSNavBar(
    title: 'NavBar 导航栏',
    leftArrow: true,
    leftText: "返回",
    rightText: '按钮',
    leftWidget: const DSIcon(DSIcons.add,color: Colors.red,),
    onPressLeft: () {print('你点击了左侧按钮');},
  ),
];
```
### 自定义右侧按钮

通过 rightWidget 属性自定义右侧Icon ； onPressRight 属性自定义左侧返回事件
```dart
final children = <Widget>[
  DSNavBar(
    title: 'NavBar 导航栏',
    leftArrow: true,
    leftText: "返回",
    rightWidget: const DSIcon(
      DSIcons.search,
      color: Colors.blue,
    ),
    onPressRight: () {print('你点击了右侧按钮');},
  ),
];
```



## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| title | 标题 | _String_ | "" |
| titleWidget | 标题组件 | _Widget_ | - |
| leftText | 左侧文案 | _String_ | "" |
| leftWidget | 左侧组件 | _Widget_ | - |
| rightText | 右侧文案 | _String_ | "" |
| rightWidget | 右侧组件 | _Widget_ | - |
| leftArrow | 是否显示左侧箭头 | _bool_ | `false` |
| border | 是否显示下边框 | _bool_ | `true` |
| safeAreaInsetTop | 是否开启顶部安全区适配 | _bool_ | `false` |
| theme | 自定义主题 | _DSNavBarTheme_ | - |
| styles | 自定义样式 | _DSNavBarStyles_ | - |


### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| onPressLeft      | 点击左侧按钮时触发 | - |
| onPressRight | 点击左右侧按钮时触发 | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| navBarHeight | 46.0 | 高度 |
| navBarBackgroundColor |  _themeColors.white | 背景颜色 |
| navBarArrowSize | 16.0 | 箭头图标大小 |
| navBarIconColor | _themeColors.primary | 图标颜色 |
| navBarTextColor | _themeColors.primary | 字体颜色 |
| navBarTitleFontSize | _themeBase.fontSizeMd | 标题字体大小 |
| navBarTitleTextColor | _themeBase.textColor | 标题字体颜色 |
| navBarLeftWidth | 100.0 | 左侧宽度 |
| navBarRightWidth | 100.0 | 右侧宽度 |


### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| leftContainerStyles | _DSViewStyles_ | 左侧外层样式 |
| leftContentStyles | _DSViewStyles_ | 左侧内层样式 |
| arrowStyles | _DSViewStyles_ | 箭头外层样式 |
| leftTextStyles | _DSTextViewStyles_ | 左侧文本样式 |
| titleTextStyles | _DSTextViewStyles_ | 标题文本样式 |
| rightContainerStyles | _DSViewStyles_ | 右侧外层样式 |
| rightContentStyles | _DSViewStyles_ | 右侧内层样式 |
| rightTextStyles | _DSTextViewStyles_ | 右侧文本样式 |