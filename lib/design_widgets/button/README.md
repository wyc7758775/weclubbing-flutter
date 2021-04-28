# DSButton 按钮

### 介绍

按钮用于触发一个操作，如提交表单。

### 引入

```dart

import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 按钮类型

按钮支持 `normal`、`primary`、`success`、`warning`、`danger` 五种类型，默认为 `normal`。

```dart

final children = <Widget>[
  DSButton(
    text: "默认按钮",
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.primary,
    text: "主要按钮",
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.success,
    text: "成功按钮",
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.danger,
    text: "危险按钮",
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.warning,
    text: "警告按钮",
    onPress: () {},
  ),
];
```

### 朴素按钮

通过 `plain` 属性将按钮设置为朴素按钮，朴素按钮的文字为按钮颜色，背景为白色。

```dart

final children = <Widget>[
  DSButton(
    type: DSButtonType.success,
    text: "朴素按钮",
    plain: true,
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.primary,
    text: "朴素按钮",
    plain: true,
    onPress: () {},
  ),
];
```

### 细边框

设置 `hairline` 属性可以展示 0.5pt 的细边框。

```dart

final children = <Widget>[
  DSButton(
    type: DSButtonType.success,
    text: "朴素按钮",
    plain: true,
    hairline: true,
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.primary,
    text: "朴素按钮",
    plain: true,
    hairline: true,
    onPress: () {},
  ),
];
```

### 禁用状态

通过 `disabled` 属性来禁用按钮，禁用状态下按钮不可点击。

```dart

final children = <Widget>[
  DSButton(
    type: DSButtonType.success,
    text: "禁用状态",
    disabled: true,
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.primary,
    text: "禁用状态",
    disabled: true,
    onPress: () {},
  ),
];
```

### 加载状态

通过 `loading` 属性设置按钮为加载状态，加载状态下默认会隐藏按钮文字，可以通过 `loading-text` 设置加载状态下的文字。

```dart

final children = <Widget>[
  DSButton(
    text: "加载状态",
    loading: true,
    loadingText: '加载中...',
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.success,
    text: "加载状态",
    loading: true,
    loadingText: '加载中...',
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.primary,
    text: "加载状态",
    loading: true,
    loadingText: '加载中...',
    onPress: () {},
  ),
];
```

### 按钮形状

通过 `square` 设置方形按钮，通过 `round` 设置圆形按钮。

```dart

final children = <Widget>[
  DSButton(
    type: DSButtonType.success,
    text: "方形按钮",
    square: true,
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.primary,
    text: "圆形按钮",
    round: true,
    onPress: () {},
  ),
];
```

### 按钮尺寸

支持 `large`、`normal`、`small`、`mini` 四种尺寸，默认为 `normal`。

```dart

final children = <Widget>[
  DSButton(
    type: DSButtonType.success,
    size: DSButtonSize.large,
    text: "大号按钮",
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.success,
    size: DSButtonSize.normal,
    text: "普通按钮",
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.success,
    size: DSButtonSize.small,
    text: "小型按钮",
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.success,
    size: DSButtonSize.mini,
    text: "迷你按钮",
    onPress: () {},
  ),
];
```

### 块级元素

按钮在默认情况下为行内块级元素，通过 `block` 属性可以将按钮的元素类型设置为块级元素。

```dart

final children = <Widget>[
  DSButton(
    type: DSButtonType.success,
    size: DSButtonSize.large,
    text: "块级元素",
    block: true,
    onPress: () {},
  ),
];
```

### 自定义颜色

通过 `color` 属性可以自定义按钮的颜色。

```dart

final children = <Widget>[
  DSButton(
    type: DSButtonType.success,
    size: DSButtonSize.large,
    text: "单色按钮",
    color: const Color(0xFF7232DD),
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.success,
    size: DSButtonSize.large,
    text: "单色按钮",
    color: const Color(0xFF7232DD),
    plain: true,
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.normal,
    size: DSButtonSize.large,
    text: "渐变色按钮",
    gradientColor: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.blueAccent, Colors.redAccent]),
    plain: true,
    onPress: () {},
  ),
  DSButton(
    type: DSButtonType.normal,
    size: DSButtonSize.large,
    text: "渐变色按钮",
    gradientColor: const RadialGradient(
        radius: 2, colors: [Colors.blueAccent, Colors.redAccent]),
    plain: true,
    onPress: () {},
  ),
];
```

## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| type | 类型，可选值为 `normal` `primary` `success` `warning` `danger` | _String_ | `normal` |
| size | 尺寸，可选值为 `normal` `large` `small` `mini` | _String_ | `normal` |
| text | 按钮文字 | _String_ | - |
| textWidget | 按钮文字组件 | _Widget_ | - |
| color | 按钮颜色 | _String_ | - |
| block | 是否为块级元素 | _bool_ | `false` |
| plain | 是否为朴素按钮 | _bool_ | `false` |
| square | 是否为方形按钮 | _bool_ | `false` |
| round | 是否为圆形按钮 | _bool_ | `false` |
| disabled | 是否禁用按钮 | _bool_ | `false` |
| hairline | 是否使用 0.5pt 边框 | _bool_ | `false` |
| loading | 是否显示为加载状态 | _bool_ | `false` |
| loadingText | 加载状态提示文字 | _String_ | - |
| loadingTextWidget | 加载状态提示文字组件 | _Widget_ | - |
| loadingType | 加载图标类型，可选值为 `spinner` `circular` | _String_ | `circular` |
| loadingSize | 加载图标大小 | _String_ | - |
| activeOpacity | 点击或长按透明度 | _double_ | 0.4 |
| underlayColor | 点击或长按背景颜色 | _Color_ | _ |
| theme | 自定义主题 | _DSButtonTheme_ | _ |
| styles | 自定义样式 | _DSButtonStyles_ | _ |

### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| onPress      | 点击按钮，且按钮状态不为加载或禁用时触发 | - |
| onLongPress | 长按按钮，且按钮状态不为加载或禁用时触发 | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| buttonMiniSizeHeight | 24.0.sw.min16.max28 | 超小按钮高度 |
| buttonMiniSizeFontSize | _themeBase.fontSizeXs | 超小按钮字体大小 |
| buttonSmallSizeHeight | 32.0.sw.min24.max40 | 小按钮高度 |
| buttonSmallSizeFontSize | _themeBase.fontSizeSm | 小按钮字体大小 |
| buttonNormalSizeHeight | 40.0.sw.min32.max48 | 中按钮高度 |
| buttonNormalSizeFontSize | _themeBase.fontSizeMd | 中按钮字体大小 |
| buttonLargeSizeHeight | 48.0.sw.min40.max56 | 大按钮高度 |
| buttonLargeSizeFontSize | _themeBase.fontSizeLg | 大按钮字体大小 |
| buttonNormalTypeFontSize | _themeBase.fontSizeLg | 默认按钮字体大小 |
| buttonNormalTypeColor | _themeBase.textColor | 默认按钮字体颜色 |
| buttonNormalTypeBackgroundColor | _themeColors.white | 默认按钮背景颜色 |
| buttonNormalTypeBorderColor | _themeBase.borderColor | 默认按钮边框颜色 |
| buttonPrimaryTypeColor | _themeColors.white | 主要按钮字体颜色 |
| buttonPrimaryTypeBackgroundColor | _themeColors.blue | 主要按钮背景颜色 |
| buttonPrimaryTypeBorderColor | _themeColors.blue | 主要按钮边框颜色 |
| buttonSuccessTypeColor | _themeColors.white | 成功按钮字体颜色 |
| buttonSuccessTypeBackgroundColor | _themeColors.green | 成功按钮背景颜色 |
| buttonSuccessTypeBorderColor | _themeColors.green | 成功按钮边框颜色 |
| buttonDangerTypeColor | _themeColors.white | 危险按钮字体颜色 |
| buttonDangerTypeBackgroundColor | _themeColors.red | 危险按钮背景颜色 |
| buttonDangerTypeBorderColor | _themeColors.red | 危险按钮边框颜色 |
| buttonWarningTypeColor | _themeColors.white | 警告按钮字体颜色 |
| buttonWarningTypeBackgroundColor | _themeColors.orange | 警告按钮背景颜色 |
| buttonWarningTypeBorderColor | _themeColors.orange | 警告按钮边框颜色 |
| buttonBorderWidth | _themeBase.borderWidthBase | 按钮边框宽度 |
| buttonBorderRadius | _themeBase.borderRadiusSm | 按钮圆角大小 |
| buttonRoundBorderRadius | _themeBase.borderRadiusMax | 圆形按钮圆角大小 |
| buttonPlainBackgroundColor | _themeColors.white | 朴素按钮背景颜色 |
| buttonDisabledOpacity | _themeBase.disabledOpacity | 禁用按钮透明度 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| containerStyles | _DSViewStyles_ | 外层样式 |
| contentStyles | _DSViewStyles_ | 内层样式 |
| textViewStyles | _DSTextViewStyles_ | 按钮文字样式 |