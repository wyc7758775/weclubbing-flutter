# DSCountdown 倒计时

### 介绍

倒计时，展示时间倒数。

### 引入

```dart
import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart
final child = DSCountdown(
              time: Duration(seconds: 10),
            );
```

### 自定义格式

```dart
final _controller = DSCountdownController();
//销毁
@override
void dispose() {
  super.dispose();
  _controller.dispose();
}
final child =  DSCountdown(
              controller: _controller,
              time: const Duration(days: 30),
              format: "dd 天 HH 时 mm 分 ss 秒",
            );
```


## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| time | 倒计时时长 | _Duration_ | - |
| controller | 控制器 | _DSCountdownController_ | - |
| format | 时间格式  | _String_ | `HH:mm:ss` |
| autoStart | 是否自动开始倒计时 | _bool_ | `true` |
| renderWidget | 渲染子项 | Widget Function(DateTime) | - |
| theme | 自定义主题 | _DSCountDownTheme_ | - |
| styles | 自定义样式 | _DSCountDownStyles_ | - |


### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| countDownTextColor | _themeBase.textColor | 文字颜色 |
| countDownFontSize | _themeBase.fontSizeMd | 文字大小 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSCountDownTheme_ | 自定义主题 |
| textStyles | _DSTextViewStyles_ | 文字样式 |

### 控制器DSCountdownController

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| onStart | 开始回调 | _VoidCallback_ | - |
| onPause | 暂停回调 | _VoidCallback_ | - |
| onReset | 重新开始回调  | _VoidCallback_ | - |
| onFinish | 完成回调 | _VoidCallback_ | - |
| isFinished | 是否完成 | _bool_ | `false` |
