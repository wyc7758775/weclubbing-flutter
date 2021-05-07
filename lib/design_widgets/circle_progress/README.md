# DSCircleProgress 环形进度条

### 介绍

环形进度条，用于显示进度。

### 引入

```dart
import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart
final child = DSCircleProgress(
              value: 0.6,
            );
```

### 样式定制

按钮点击增加或减少进度。

```dart
final double value = 0.8;
final children =<Widget>[
            DSView(
              styles: super.titleContainerStyle,
              children: [
                DSTextView(
                  text: "样式定制",
                  styles: super.titleStyle,
                )
              ],
            ),
            DSView(
              styles: super.customContainerStyle,
              children: [
                DSCircleProgress(
                  value: value,
                  strokeWidth: 8,
                  text: "宽度定制",
                ),
                DSCircleProgress(
                  value: value,
                  color: Colors.red,
                  text: "颜色定制",
                ),
                DSCircleProgress(
                  value: value,
                  colors: [Colors.blue,Colors.cyanAccent,Colors.blue],
                  text: "渐变色",
                ),
              ],
            ),
            DSView(
              styles: super.customContainerStyle,
              children: [
                DSCircleProgress(
                  value: value,
                  text: "逆时针",
                  clockwise: false,
                  color: Colors.green,
                ),
                DSCircleProgress(
                  value: value,
                  color: Colors.purple,
                  text: "颜色定制",
                  clockwise: false,
                  size: 150,
                ),
              ],
            ),
            DSView(
              styles: super.customContainerStyle,
              children: [
                DSTouchable(
                  onPress: (){
                    if(value < 1){
                      value += 0.2;
                      setState(() {

                      });
                    }
                  },
                  styles: DSViewStyles(
                    padding: 20,
                    backgroundColor: Colors.green,
                    marginRight: 20
                  ),
                  child: const DSTextView(text: "增加"),
                ),
                DSTouchable(
                  onPress: (){
                    if(value > 0){
                      value -= 0.2;
                      setState(() {

                      });
                    }
                  },
                  styles: DSViewStyles(
                      padding: 20,
                      backgroundColor: Colors.red,
                      marginRight: 20
                  ),
                  child: const DSTextView(text: "减少"),
                ),
              ],
            ),
];
```


## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| value | 进度值 | _double_ | - |
| size | 组件大小 | _double_ | - |
| strokeWidth | 环形宽度  | _double_ | - |
| clockwise | 进度条方向顺时针 | _bool_ | `true` |
| color | 环形颜色 | _Color_ | - |
| colors | 环形颜色，渐变 | _List<Color>_ | - |
| text | 文字 | _String_ | `true` |
| styles | 样式 | _DSCircleProgressStyles_ | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| size | 100.0 | 组件大小 |
| color | _themeColors.blue | 环形颜色 |
| layerColor | _themeColors.blue | 轨道颜色 |
| strokeWidth | 4.0 | 环形进度条宽 |
| labelColor | _themeColors.black | 进度文字颜色 |
| labelSize | 14.0 | 进度文字大小 |


### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSCircleProgressTheme_ | 自定义主题 |
| containerStyles | _DSViewStyles_ | 外层样式 |
| labelContainerStyles | _DSViewStyles_ | 进度条文字背景样式 |
| labelStyles | _DSTextViewStyles_ | 进度条文字样式 |
