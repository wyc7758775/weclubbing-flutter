# DSNoticeBar 通知栏

### 介绍

轮播图展示。

### 引入

```dart

import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart

```



## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| imageList | 图片列表 | _List<String>_ | - |
| children | 子组件  | _List<Widget>_ | - |
| indicatorPosition | 指示器位置 | _DSViewStylesStackAlignment_ | `bottomCenter` |
| styles | 样式 | _DSTagStyles_ | - |
| autoPlay | 自动播放 | _bool_ | `true` |
| duration | 间隔时长 | _int_ | `3000` |
| page | 一开始显示第几页 | _int_ | `0` |
| touchable | 是否可以手动滑动 | _bool_ | `true` |
| showIndicators | 是否显示指示器 | _bool_ | `true` |
| scrollDirection | 方向 | _Axis_ | `Axis.horizontal` |
| indicator | 自定义指示器 | _Widget_ | `` |


### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| onChange | 页面改变回调 | _int_ |
| click | 页面点击回调 | _int_ |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| activeColor | _themeColors.blue | 激活颜色 |
| normalColor | _themeColors.white | 正常颜色 |
| indicatorSize |  10.0 | 指示器大小 |
| indicatorSpacing | 10.0 | 指示器间距 |
| indicatorMargin | 20.0 | 指示器离对应边距 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSSwipeTheme_ | 自定义主题 |
| containerStyles | _DSViewStyles_ | 外层样式 |
| indicatorStyles | _DSViewStyles_ | 指示器样式 |

