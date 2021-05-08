# DSSteps 步骤条

### 引入

```dart

import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart
final child =DSSteps(
              itemCount: 5,
              active: 2,
              isScrollable: false,
              position: DSStepsPosition.end,
              styles: DSStepsStyles(
                containerStyles:
                    DSViewStyles(height: 80, backgroundColor: Colors.white),
              ),
              itemBuilder: (context, index) {
                return DSView(
                  styles: DSViewStyles(
                    flex: 1,
                    flexDirection: DSViewStylesFlexDirection.column,
                    alignItems: DSViewStylesAlignItems.center,
                  ),
                  children: [
                    DSTextView(
                      styles: DSTextViewStyles(),
                      text: "步骤" + (index + 1).toString(),
                    ),
                    DSTextView(
                      styles: DSTextViewStyles(fontSize: 10),
                      text: "步骤" + (index + 1).toString(),
                    )
                  ],
                );
              },
);
```

### 自定义样式

```dart
final child = DSSteps(
              itemCount: 5,
              active: 2,
              isScrollable: true,
              styles: DSStepsStyles(
                containerStyles: DSViewStyles(
                  height: 80,
                ),
              ),
              itemBuilder: (context, index) {
                return DSView(
                  styles: DSViewStyles(
                    flex: 1,
                    flexDirection: DSViewStylesFlexDirection.column,
                    alignItems: DSViewStylesAlignItems.center,
                  ),
                  children: [
                    DSTextView(
                      styles: DSTextViewStyles(),
                      text: "步骤" + (index + 1).toString(),
                    ),
                    DSTextView(
                      styles: DSTextViewStyles(fontSize: 10),
                      text: "步骤" + (index + 1).toString(),
                    )
                  ],
                );
              },
);
```

### 纵向步骤条

```dart
final child = Container(
              height: 500,
              child: Column(
                children: [
                  Expanded(
                    child: DSSteps(
                      itemCount: 5,
                      active: 2,
                      isScrollable: false,
                      direction: DSStepsDirection.vertical,
                      align: DSStepsAlign.center,
                      itemBuilder: (context, index) {
                        return DSView(
                          styles: DSViewStyles(
                            padding: 10,
                            flexDirection: DSViewStylesFlexDirection.column,
                          ),
                          children: [
                            DSTextView(
                              styles: DSTextViewStyles(color: Colors.green),
                              text: "【城市】物流状态1",
                            ),
                            DSTextView(
                              styles: DSTextViewStyles(
                                  color: Colors.green, fontSize: 10),
                              text: "2020-03-30 19:00",
                            )
                          ],
                        );
                      },
                    ),
                  )
                ],
              ),
            );
```


## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| itemBuilder | 构造item(必传) | _Widget Function(BuildContext context, int index)  | - |
| itemCount | 步骤长度  | _int_ | `0` |
| active | 当前步骤索引 | _int_ | `0` |
| isScrollable | 是否滚动 | _bool_ | `false` |
| stepWidth | 步宽 | _double_ | `150` |
| direction | 方向 可选属性 horizontal、vertical  | _DSStepsDirection_ | `horizontal` |
| align | 点对齐 可选属性 start、center、end  | _DSStepsAlign_ | `center` |
| position | 点位置 可选属性 start、end | _DSStepsPosition_ | `start` |
| styles | 样式 | _DSStepsStyles_ | - |
| finishView | 自定义已完成组件 | _Widget_ | - |
| unFinishView | 自定义未完成组件 | _Widget_ | - |
| activeView | 自定义激活组件 | _Widget_ | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| finishLineColor | _themeColors.blue | 已完成线颜色 |
| unFinishLineColor | _themeColors.gray_4 | 未完成线颜色 |
| lineWidth |  1.0 | 线宽 |
| finishPointColor | _themeColors.blue | 已完成点颜色 |
| unFinishPointColor | _themeColors.gray_5 | 未完成点颜色 |
| activePointColor |  _themeColors.blue | 激活点颜色 |
| pointSize | 8.0 | 点大小 |
| activePointSize | 20.0 | 激活点大小 |
| spacing | 10.0 | 点离组件间距 |


### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSSwipeTheme_ | 自定义主题 |
| containerStyles | _DSViewStyles_ | 外层样式 |
| unFinishLineStyles | _DSViewStyles_ | 未完成线样式 |
| finishLineStyles | _DSViewStyles_ | 已完成线样式 |
| unFinishPointStyles | _DSViewStyles_ | 已完成点样式 |
| finishPointStyles | _DSViewStyles_ | 未完成点样式 |
| activePointStyles | _DSViewStyles_ | 激活点样式 |