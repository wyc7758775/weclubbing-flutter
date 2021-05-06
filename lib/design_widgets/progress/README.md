# DSProgress 进度条

### 介绍

一般用于显示进度。

### 引入

```dart

import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法
```dart
final child = DSProgress(
              value: 50,
            );
```

### 线条粗细
```dart
final child = DSProgress(
              value: 50,
               styles: DSProgressStyles(
                  trackStyles: DSViewStyles(
                      height: 10
                  ),
                  progressStyles: DSViewStyles(
                      height: 10
                  )
              ),
            );
```

### 置灰
```dart
final child = DSProgress(
              value: 50,
              inActive: false,
            );
```

### 样式定制
```dart
final children = <Widget>[
    DSProgress(
              text: "橙色",
              value: 30,
              styles: DSProgressStyles(
                labelContainerStyles: DSViewStyles(
                  backgroundColor: Colors.orange,
                ),
                progressStyles: DSViewStyles(
                  backgroundColor: Colors.orange,
                ),
              ),
            ),
    DSProgress(
              text: "红色",
              value: 50,
              styles: DSProgressStyles(
                labelContainerStyles: DSViewStyles(
                  backgroundColor: Colors.red,
                ),
                progressStyles: DSViewStyles(
                  backgroundColor: Colors.red,
                ),
              ),
            ),
    DSProgress(
              text: "紫色",
              value: 70,
              styles: DSProgressStyles(
                labelContainerStyles: DSViewStyles(
                  backgroundColor: Colors.purple,
                ),
                progressStyles: DSViewStyles(
                  backgroundColor: Colors.purple,
                ),
              ),
            ),
];
```

## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| value | 当前进度 | _double_ | `0` |
| inActive | 是否禁用  | _bool_ | `true` |
| showLabel | 是否显示进度 | _bool_ | `false` |
| styles | 进度条样式 | _DSProgressStyles_ | - |
| text | 显示文字 | _String_ | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| strokeWidth | 4 | 进度条粗细 |
| color | _themeColors.blue | 进度条颜色 |
| trackColor | _themeColors.gray_3 | 进度条轨道颜色 |
| labelColor | _themeColors.white | 进度文字颜色 |
| labelSize | 14.0 | 进度文字大小 |
| labelBackgroundColor | _themeColors.blue | 进度文字背景颜色 |
| disableColor |  _themeColors.gray_4 | 禁用颜色 |
| progressWidth | 30 | 进度背景宽 |
| progressHeight | 50 | 进度背景高 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSProgressTheme_ | 自定义主题 |
| containerStyles | _DSViewStyles_ | 外层样式 |
| trackStyles | _DSViewStyles_ | 轨道样式 |
| progressStyles | _DSViewStyles_ | 进度条样式 |
| labelContainerStyles | _DSViewStyles_ | 进度条文字背景样式 |
| labelStyles | _DSTextViewStyles_ | 进度条文字样式 |