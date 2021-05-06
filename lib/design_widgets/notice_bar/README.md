# DSNoticeBar 通知栏

### 介绍

通知栏文字轮播。

### 引入

```dart

import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart
final child = DSNoticeBar(
              speed: 3,
              iconData: DSIcons.bullhornO,
              direction: AxisDirection.left,
              text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
              styles: DSNoticeBarStyles(
                containerStyles: DSViewStyles(
                  backgroundColor: Colors.yellow[50],
                  paddingHorizontal: 20
                )
              ),
            );
```

### 滚动播放

```dart
final children = <Widget>[
  DSNoticeBar(
              scrollable: true,
              speed: 1,
              direction: AxisDirection.left,
              text: ["技术是开发它的人的共同灵魂。"],
              styles: DSNoticeBarStyles(
                  containerStyles: DSViewStyles(
                      backgroundColor: Colors.yellow[50],
                      paddingHorizontal: 20
                  )
              ),
            ),
            DSNoticeBar(
              scrollable: false,
              wrapAble: false,
              direction: AxisDirection.left,
              text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
              styles: DSNoticeBarStyles(
                  containerStyles: DSViewStyles(
                      backgroundColor: Colors.yellow[50],
                      paddingHorizontal: 20
                  )
              ),
            ),
];
```
### 多行展示

```dart
final child =DSNoticeBar(
              scrollable: false,
              wrapAble: true,
              direction: AxisDirection.left,
              text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
              styles: DSNoticeBarStyles(
                  containerStyles: DSViewStyles(
                      backgroundColor: Colors.yellow[50],
                      paddingHorizontal: 20
                  )
              ),
);
```

### 通知栏模式

自定义右侧图标。
```dart
final children = <Widget>[
  DSNoticeBar(
              model: DSNoticeBarModel.closeAble,
              direction: AxisDirection.left,
              text: ["在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
              styles: DSNoticeBarStyles(
                  containerStyles: DSViewStyles(
                      backgroundColor: Colors.yellow[50],
                      paddingHorizontal: 20
                  )
              ),
            ),
            DSNoticeBar(
              model: DSNoticeBarModel.link,
              direction: AxisDirection.left,
              text: ["技术是开发它的人的共同灵魂。"],
              styles: DSNoticeBarStyles(
                  containerStyles: DSViewStyles(
                      backgroundColor: Colors.yellow[50],
                      paddingHorizontal: 20
                  )
              ),
            ),
];
```
### 自定义样式

```dart
final child = DSNoticeBar(
              scrollable: false,
              icon: DSIcon(DSIcons.peerPay,size: 20,color: Colors.blue,styles: DSViewStyles(marginRight: 10),),
              direction: AxisDirection.left,
              text: ["技术是开发它的人的共同灵魂。"],
              styles: DSNoticeBarStyles(
                  containerStyles: DSViewStyles(
                      backgroundColor: Colors.blue[50],
                      paddingHorizontal: 20,
                    height: 80,
                  ),
                labelStyles: DSTextViewStyles(
                  color: Colors.blue
                ),
              ),
            );
```

### 垂直滚动

```dart
final child = DSNoticeBar(
              scrollable: false,
              iconData: DSIcons.bullhornO,
              direction: AxisDirection.up,
              text: ["内容1","内容2","技术是开发它的人的共同灵魂。","在代码阅读过程中人们说脏话的频率是衡量代码质量的唯一标准。"],
              styles: DSNoticeBarStyles(
                  containerStyles: DSViewStyles(
                      backgroundColor: Colors.yellow[50],
                      paddingHorizontal: 20,
                  ),
                itemContainerStyles: DSViewStyles(
                    height: 60,
                )
              ),
            );
```
## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| model | 通知栏模式 可选属性右叉叉、右箭头 closeAble、link | _DSNoticeBarModel_ | - |
| text | 展示文字  | _List<String>_ | - |
| direction | 滚动方向 | _AxisDirection_ | `AxisDirection.left` |
| duration | 时间 | _int_ | `1000` |
| children | 展示组件 | _ List<Widget>_ | - |
| speed | 速度 | _double_ | `3` |
| scrollable | 是否滚动    方向是横向生效 | _bool_ | `true` |
| wrapAble | 是否换行 | _bool_ | `false` |
| styles | 样式 | _DSNoticeBarStyles_ | - |
| iconData | 图标 | _IconData_ | - |
| icon | 图标组件 | _Widget_ | - |


### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| close | 点击关闭回调 | _int_ |
| click | 点击通知栏触发 | _int_ |
| itemClick | 点击文字项触发  垂直方向生效 | _int_ |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| color | _themeColors.orange | 文字颜色 |
| backgroundColor |  _themeColors.white | 背景颜色 |
| fontSize |  14 | 文字大小 |
| height | 50 | 高 |
| iconSize | 20.0 | icon大小 |
| spacing | 10.0 | 间隙 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSNoticeBarTheme_ | 消息通知主题 |
| containerStyles | _DSViewStyles_ | 外部样式 |
| labelStyles | _DSTextViewStyles_ | 文字样式 |
| itemContainerStyles | _DSViewStyles_ | 子项外部样式 |
| iconContainerStyles | _DSViewStyles_ | 图标外部样式 |