# DSDivider 分割线

### 介绍

用于划分区域。

### 引入

```dart
import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart
final child = DSDivider();
```

### 展示文本

```dart
final child = DSDivider(text: '文本');
```

### 内容位置

contentPosition 属性控制内容位置可选属性left、center、right ，默认center。

```dart
final children = <Widget>[
            DSDivider(text: '文本', contentPosition: DSDividerContentTypes.left),
            DSDivider(text: '文本', contentPosition: DSDividerContentTypes.right),
];
```
###  虚线

dashed 等待原生支持。

```dart
final children = <Widget>[
            DSDivider(text: '虚线',dashed:true,),
];
```

### 自定义样式

自定义线条颜色、字体颜色 borderColor、textColor 。

```dart

final child = DSDivider(
              text: '文本',
              borderColor: Colors.blue,
              textColor: Colors.blue,
            );
```

## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| text | 文字 | _String_ | - |
| dashed | TODO 是否使用虚线（等待原生支持） | _bool_ | `false` |
| hairline | 是否使用 0.5 线 | _bool_ | `true` |
| borderColor | 线颜色 | _Color_ | - |
| textColor | 文字颜色 | _Color_ | - |
| containerHorizontalPadding | 外层横向内边距 | _double_ | - |
| contentLeftWidth | 左线宽度 | _double_ | - |
| contentRightWidth | 右线宽度 | _double_ | - |
| contentPosition | 内容位置，可选值为 left center right | _DSDividerContentTypes_ | `center` |
| theme | 自定义主题 | _DSDividerTheme_ | - |
| styles | 自定义样式 | _DSDividerStyles_ | - |



### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| dividerHorizontalPadding | _themeBase.spaceMd | 横向内边距 |
| dividerTextColor | _themeColors.gray_6 | 字体颜色 |
| dividerFontSize | _themeBase.fontSizeMd | 字体大小 |
| dividerBorderColor | _themeBase.borderColor | 边框颜色 |
| dividerContentPadding | _themeBase.spaceMd | 内容内边距 |
| dividerContentLeftWidth | 20 | 左侧内容宽度 |
| dividerContentRightWidth | 20 | 右侧内容宽度 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSDividerTheme_ | 自定义主题 |
| containerStyles | _DSViewStyles_ | 外层样式 |
| contentStyles | _DSViewStyles_ | 文字外层样式 |
| contentTextStyles | _DSTextViewStyles_ | 文字样式 |
| contentLineStyles | _DSViewStyles_ | 线样式 |
| contentLeftLineStyles | _DSViewStyles_ | 左线样式 |
| contentRightLineStyles | _DSViewStyles_ | 右线样式 |
