# DSTabBar 标签栏

### 介绍

标签栏用于标签导航。

### 引入

```dart
import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示
### 基础用法 线条

初始化子集 _tab 和控制器 _tabController 后使用。

```dart
late TabController _tabController; 
 final  _tabs = const [
    DSTabBarItem(
      icon: DSIcons.search,
      text: 'Tab0',
    ),
    DSTabBarItem(
      icon: DSIcons.managerO,
      text: 'Tab1',
      dot: true,
    ),
    DSTabBarItem(
      icon: DSIcons.managerO,
      text: 'Tab2',
      badge: "99+",
    ),
  ];
 
  @override
  void initState() { //初始化
    _tabController = TabController(length: _tabs.length, vsync: this);
    super.initState();
  }
  @override
  void dispose() {   //销毁
    _tabController.dispose();
    super.dispose();
  }
  
final children = <Widget>[
  DSTabBar(
    controller: _tabController,
    scrollspy: false,
    children: _tabs,
  ),
  DSTabBar(
    controller: _tabController,
    indicatorSize: TabBarIndicatorSize.tab,
    scrollspy: false,
    children: _tabs,
  ),
];
```
### 颜色设置

以下省略初始化步骤， backgroundColor设置背景颜色，activeColor、inactiveColor  
分别设置标签选中和未选中时的颜色

```dart
final children = <Widget>[
  DSTabBar(
    controller: _tabController,
    scrollspy: false,
    bubble: true,
    children: _tabs,
  ),
  DSTabBar(
    controller: _tabController,
    indicatorSize: TabBarIndicatorSize.label,
    scrollspy: false,
    bubble: true,
    children: _tabs,
  ),
];
```
### 气泡

此处省略初始化步骤 bubble 值可设置气泡 indicatorSize值设置指示器大小

```dart
final children = <Widget>[
  DSTabBar(
    controller: _tabController,
    scrollspy: false,
    bubble: true,
    children: _tabs,
  ),
  DSTabBar(
    controller: _tabController,
    indicatorSize: TabBarIndicatorSize.label,
    scrollspy: false,
    bubble: true,
    children: _tabs,
  ),
];
```

### 线条、气泡滚动

此处省略初始化步骤 bubble 值可设置气泡

```dart
final children = <Widget>[
  DSTabBar(
    controller: _scrollTabController,
    children: _scrollTabs,
  ),
  DSTabBar(
    controller: _scrollTabController,
    bubble: true,
    children: _scrollTabs,
  ),
];
```


### 自定义指示器

通过设置indicatorWidth、indicatorHeight设置指示器的宽高，indicatorBubbleRadius设置气泡圆角。

```dart
final children = <Widget>[
  DSTabBar(
    controller: _scrollTabController,
    indicatorWidth: 23,
    indicatorHeight: 23,
    children: _scrollTabs,
  ),
  DSTabBar(
    controller: _scrollTabController,
    indicatorWidth: 30,
    indicatorHeight: 50,
    indicatorBubbleRadius: 15,
    bubble: true,
    children: _scrollTabs,
  ),
];
```

## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| controller | 控制器（必传） | _TabController_ | - |
| children | 子集 | _List<DSTabBarItem>_ | - |
| indicatorColor | 指示器颜色 | _Color_ | `_styles.activeTheme.tabBarIndicatorColor` |
| indicatorWidth | 指示器宽度 | _double_ | `bubble ? 0 : _lineIndicatorHeight` |
| indicatorHeight | 指示器高度 | _double_ | `_styles.activeTheme.tabBarIndicatorHeight` |
| indicatorBubbleRadius | 气泡圆角 | _double_ | `styles.height / 2` |
| indicatorSize | 指示器布局 可选属性tab、label | _TabBarIndicatorSize_ | `label` |
| backgroundColor | 标签栏背景色 | _Color_ |  |
| scrollspy | 是否允许滚动 | _bool_ | `ture` |
| bubble | 是否显示为气泡 | _bool_ | `false` |
| border | 是否显示外边框 | _bool_ | `true` |
| activeColor | 选中标签的颜色 | _Color_ | - |
| inactiveColor | 未选中标签的颜色 | _Color_ | - |
| safeAreaInsetBottom | 是否开启底部安全区适配 | _bool_ | `false` |

#### item属性
| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| _text | 文字 | _String_ | - |
| textWidget | 文字组件 | _Widget_ | - |
| _icon | 图标 | _IconData_ | - |
| iconWidget | 图标组件 | _Widget_ | - |
| badge | 徽标内容 | _String_ | - |
| dot | 徽标红点 | _bool_ | `false` |
| _child | 自定义 | _Widget_ | - |

### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| onPress      | 点击触发 | `int` tab坐标 |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| tabBarHeight | 50.0.sw.min42.max58 | 高度 |
| tabBarIndicatorColor |  _themeColors.primary | 底部栏颜色 |
| tabBarIndicatorHeight | 2.0.sw.min1.max3 | 底部栏高度 |
| tabBarBackgroundColor | _themeColors.white | 背景颜色 |
| tabBarItemFontSize | _themeBase.fontSizeSm | 字体大小 |
| tabBarItemTextColor | _themeColors.gray_6 | 字体颜色 |
| tabBarItemActiveColor | _themeColors.primary | 活动字体大小 |
| tabBarBubbleItemActiveColor | _themeColors.white | 气泡活动字体大小 |
| tabBarItemIconSize | 22.0.sw.min18.max26 | 图标大小 |
| tabBarItemMarginBottom |  4.0.sw.min2.max6 | 底部外边距 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| containerStyles | _DSTextViewStyles_ | 外层样式 |


子集tabBarItem提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| containerStyles | _DSViewStyles_ | 分组外层样式 |
| iconContainerStyles | _DSViewStyles_ | 分组内层样式 |
| textStyles | _DSTextViewStyles_ | 文字样式 |
