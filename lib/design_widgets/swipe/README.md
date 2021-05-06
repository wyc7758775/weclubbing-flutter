# DSSwipe 轮播

### 介绍

轮播图展示。

### 引入

```dart

import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

引入包后直接使用。

```dart

final children = <Widget> [
                DSCell(
                  title: 'primary 类型',
                  rightIconWidget: const DSTag(
                    type: DSTagType.primary,
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: 'success 类型',
                  rightIconWidget: const DSTag(
                    type: DSTagType.success,
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: 'danger 类型',
                  rightIconWidget: const DSTag(
                    type: DSTagType.danger,
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: 'warning 类型',
                  rightIconWidget: const DSTag(
                    type: DSTagType.warning,
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: 'normal 类型',
                  rightIconWidget: const DSTag(
                    // type: DSTagType.normal,    //默认类型为normal
                    text: '标签',
                  ),
                ),
              ];
```
### 样式风格

通过设置 plain 属性标签为空心；round 属性标签为圆角；
mark 属性标签为圆角；修改show、closeable属性关闭标签。


```dart

final children = <Widget> [
                DSCell(
                  title: '空心样式',
                  rightIconWidget: const DSTag(
                    type: DSTagType.primary,
                    plain: true,
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: '圆角样式',
                  rightIconWidget: const DSTag(
                    type: DSTagType.primary,
                    round: true,
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: '标记样式',
                  rightIconWidget: const DSTag(
                    type: DSTagType.primary,
                    mark: true,
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: '可关闭样式',
                  rightIconWidget: DSTag(
                    type: DSTagType.primary,
                    show: !_closed,
                    closeable: true,
                    text: '标签',
                    onPress: () {},
                    onClose: () {
                      setState(() {
                        _closed = true;
                      });
                    },
                  ),
                ),
              ];

```

### 标签大小

通过设置 size 属性改变标签大小。

```dart

final children = <Widget> [
                DSCell(
                  title: '小号标签',
                  rightIconWidget: const DSTag(
                    type: DSTagType.primary,
                    size: DSTagSize.normal,
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: '中号标签',
                  rightIconWidget: const DSTag(
                    type: DSTagType.primary,
                    size: DSTagSize.medium,
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: '大号标签',
                  rightIconWidget: const DSTag(
                    type: DSTagType.primary,
                    size: DSTagSize.large,
                    text: '标签',
                  ),
                ),
              ];

```

### 自定义颜色

通过设置 color 、textColor 属性改变标签颜色。

```dart

final children = <Widget> [
                 DSCell(
                  title: '背景颜色',
                  rightIconWidget: const DSTag(
                    color: Color(0xff7232dd),
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: '文字颜色',
                  rightIconWidget: const DSTag(
                    color: Color(0xffffe1e1),
                    textColor: Color(0xffad0000),
                    text: '标签',
                  ),
                ),
                DSCell(
                  title: '空心颜色',
                  rightIconWidget: const DSTag(
                    color: Color(0xff7232dd),
                    plain: true,
                    text: '标签',
                  ),
                ),
              ];

```

## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| type | 类型，可选值为 normal primary success danger warning | _DSTagType_ | - |
| size | 大小, 可选值为 normal large medium  | _DSTagSize_ | - |
| color | 标签颜色 | _Color_ | - |
| show | 是否展示标签 | _bool_ | `true` |
| plain | 是否为空心样式 | _bool_ | `false` |
| round | 是否为圆角样式 | _bool_ | `false` |
| mark | 是否为标记样式 | _bool_ | `false` |
| textColor | 文本颜色 | _Color_ | - |
| text | 文本 | _String_ | - |
| closeable | 是否为可关闭标签 | _bool_ | `false` |
| theme | 自定义主题 | _DSTagTheme_ | - |
| styles | 自定义样式 | _DSTagStyles_ | - |


### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| onPress      | 点击时触发 | - |
| onClose | 关闭标签时触发 | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| tagPaddingHorizontal | _themeBase.spaceXs2 | 横向内边距 |
| tagPaddingVertical | 0.0 | 纵向内边距 |
| tagTextColor |  _themeColors.white | 文字颜色 |
| tagFontSize | _themeBase.fontSizeSm | 文字大小 |
| tagTextLineHeight |  1.4 | 文字行高 |
| tagBorderRadius | 2.0 | 圆角 |
| tagMediumPaddingHorizontal | _themeBase.spaceXs1 | 中号-横向内边距 |
| tagMediumPaddingVertical | 0.0 | 中号-纵向内边距 |
| tagLargePaddingHorizontal | _themeBase.spaceXs | 大号-横向内边距 |
| tagLargePaddingVertical | 0.0 | 大号-纵向内边距 |
| tagLargeBorderRadius | 4.0 | 大号-圆角 |
| tagLargeFontSize | _themeBase.fontSizeMd | 大号-文字大小 |
| tagRoundBorderRadius | _themeBase.borderRadiusMax | 圆形圆角 |
| tagDangerColor | _themeColors.red | 危险颜色 |
| tagPrimaryColor | _themeColors.primary | 主要颜色 |
| tagSuccessColor | _themeColors.green | 成功颜色 |
| tagWarningColor | _themeColors.orange | 警告颜色 |
| tagNormalColor | _themeColors.gray_6 | 默认颜色 |
| tagPlainBackgroundColor | _themeColors.white | 空心背景 |


### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| containerStyles | _DSViewStyles_ | 外层样式 |
| textStyles | _DSTextViewStyles_ | 文本样式 |

