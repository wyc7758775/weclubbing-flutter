# DSNotify 消息通知

### 介绍

常用于有消息时通知用户。

### 引入

```dart
import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart

final child = DSCell(
                  title: "基础用法",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    DSNotify.show(
                      message: '基础用法',
                    );
                  },
                );
```

### 通知类型

```dart
final child = DSCellGroup(
              title: "通知类型",
              children: [
                DSCell(
                  title: "主要通知",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    DSNotify.show(message: "主要通知", type: DSNotifyType.primary);
                  },
                ),
                DSCell(
                  title: "成功通知",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    DSNotify.show(message: "成功通知", type: DSNotifyType.success);
                  },
                ),
                DSCell(
                  title: "危险通知",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    DSNotify.show(message: "危险通知", type: DSNotifyType.danger);
                  },
                ),
                DSCell(
                  title: "警告通知",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    DSNotify.show(message: "警告通知", type: DSNotifyType.warning);
                  },
                ),
              ],
            );
```

### 自定义配置

```dart
final child = DSCellGroup(
              title: "自定义配置",
              children: [
                DSCell(
                  title: "自定义颜色",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    DSNotify.show(message: "自定义颜色", color: Colors.pink);
                  },
                ),
                DSCell(
                  title: "自定义时长",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    DSNotify.show(message: "自定义时长", duration: 5000);
                  },
                ),
              ],
            );
```

### 组件调用

```dart
final child = DSCellGroup(
              title: "组件调用",
              children: [
                DSCell(
                  title: "组件调用",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    DSNotify.show(
                        styles: DSNotifyStyles(
                            labelStyles: DSTextViewStyles(color: Colors.black, fontSize: 20),
                        ),
                        child: DSView(
                            styles: DSViewStyles(
                                width: 200,
                                height: 50,
                                backgroundColor: Colors.cyanAccent,
                                justifyContent: DSViewStylesJustifyContent.center,
                                alignItems: DSViewStylesAlignItems.center),
                            children: [
                                DSIcon(DSIcons.music),
                                DSTextView(
                                text: "组件调用",
                                )
                            ],
                        ));
                  },
                ),
              ],
            );
```


## API

### DSNotify.show 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| message | 通知内容 | _String_ | - |
| type | 消息类型 可选属性有 primary、success、danger、warning | _DSNotifyType_ | `danger` |
| position | 消息位置 可选属性有 top、bottom | _DSNotifyPosition_ | `top` |
| duration | 展示时间 | _int_ | `2000` |
| color | 自定义颜色 | _Color_ | - |
| child | 自定义组件 | _Widget_ | - |
| styles | 自定义样式 | _DSNotifyStyles_ | - |

