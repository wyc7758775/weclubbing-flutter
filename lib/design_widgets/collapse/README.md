# DSCollapseItem 折叠面板项

### 引入

```dart
import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart
final child =DSCollapse(
              items: ["", "", "", ""].asMap().keys.map((i) {
                return DSCollapseItem(
                    title: "标题$i",
                    value: "值$i",
                    subTitle: "副标题$i",
                    valueDescribe: "值的描述$i",
                    collapseView: i == 0
                        ? DSView(
                            styles: DSViewStyles(
                                backgroundColor: Colors.red[50],
                                height: 40,
                                width: 100),
                          )
                        : null,
                    child: DSView(
                      styles: DSViewStyles(
                          height: 60,
                          justifyContent: DSViewStylesJustifyContent.center,
                          alignItems: DSViewStylesAlignItems.center),
                      children: [
                        const DSTextView(
                          text: "代码是写出来给人看的，附带能在机器上运行",
                        )
                      ],
                    ));
              }).toList(),
            );
```

### 手风琴

```dart
final child =DSCollapse(
              accordion: true,
              items: ["", "", "", ""].asMap().keys.map((i) {
                return DSCollapseItem(
                    title: "标题$i",
                    value: "值$i",
                    subTitle: "副标题$i",
                    valueDescribe: "值的描述$i",
                    child: DSView(
                      styles: DSViewStyles(
                          height: 60.0 * i,
                          justifyContent: DSViewStylesJustifyContent.center,
                          alignItems: DSViewStylesAlignItems.center),
                      children: [
                        const DSTextView(
                          text: "代码是写出来给人看的，附带能在机器上运行",
                        )
                      ],
                    ));
              }).toList(),
            );
```

### 禁用状态

```dart
final child =DSCollapse(
              items: ["", "", ""].asMap().keys.map((i) {
                return DSCollapseItem(
                    disable: i > 0 ? false : true,
                    show: i == 0 ? true : false,
                    title: "标题$i",
                    value: "值$i",
                    subTitle: "副标题$i",
                    valueDescribe: "值的描述$i",
                    child: DSView(
                      styles: DSViewStyles(
                          height: 60.0 * i,
                          justifyContent: DSViewStylesJustifyContent.center,
                          alignItems: DSViewStylesAlignItems.center),
                      children: [
                        const DSTextView(
                          text: "代码是写出来给人看的，附带能在机器上运行",
                        )
                      ],
                    ));
              }).toList(),
            );
```

### 自定义标题内容

```dart
final child = DSCollapse(
              items: ["", ""].asMap().keys.map((i) {
                return DSCollapseItem(
                    title: "标题$i",
                    value: "值$i",
                    subTitle: "副标题$i",
                    valueDescribe: "值的描述$i",
                    collapseView: i == 0
                        ? DSView(
                            styles: DSViewStyles(
                              height: 50,
                              display: DSViewStylesDisplay.flex,
                              alignItems: DSViewStylesAlignItems.center,
                            ),
                            children: [
                              DSTextView(
                                text: "标题1",
                              ),
                              DSIcon(
                                DSIcons.question,
                                color: Colors.blue,
                              )
                            ],
                          )
                        : DSView(
                            styles: DSViewStyles(
                                height: 50,
                                display: DSViewStylesDisplay.flex,
                                alignItems: DSViewStylesAlignItems.center,
                                justifyContent:
                                    DSViewStylesJustifyContent.spaceBetween),
                            children: [
                              DSView(
                                children: [
                                  DSIcon(
                                    DSIcons.question,
                                    color: Colors.blue,
                                    styles: DSViewStyles(marginRight: 5),
                                  ),
                                  DSTextView(
                                    text: "标题1",
                                  ),
                                ],
                              ),
                              DSTextView(
                                text: "内容",
                              )
                            ],
                          ),
                    child: DSView(
                      styles: DSViewStyles(
                          height: 60.0 * i,
                          justifyContent: DSViewStylesJustifyContent.center,
                          alignItems: DSViewStylesAlignItems.center),
                      children: [
                        const DSTextView(
                          text: "代码是写出来给人看的，附带能在机器上运行",
                        )
                      ],
                    ));
              }).toList(),
            );
```
## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| title | 标题 | _String_ | - |
| subTitle | 副标题 | _St_String_ring_ | - |
| value | 右标题  | _String_ | - |
| valueDescribe | 右标题描述 | _String_ | - |
| iconData | 图标 | _IconData_ | `Icons.keyboard_arrow_down` |
| icon | 图标组件 | _Widget_ | - |
| show | 是否显示 | _bool_ | `true` |
| collapseView | 自定义View | _Widget_ | - |
| child | 子组件 | _Widget_ | - |
| disable | 禁用 | _bool_ | `true` |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| titleSize | 14.0 | 标题文字大小 |
| titleColor | _themeColors.black | 标题颜色 |
| valueSize | 14.0 | value文字大小 |
| valueColor | _themeColors.black | value颜色 |
| subTitleSize | 14.0 | 副标题颜色 |
| subTitleColor | _themeColors.black | 副标题文字大小 |
| valueDescribeSize | 14.0 | 描述文字大小 |
| valueDescribeColor | _themeColors.black | 描述颜色 |
| minHeight | 50.0 | 折叠板最小高 |
| iconSize | 20.0 | 图标大小 |
| iconColor | _themeColors.gray_4 | 图标颜色 |
| backgroundColor | _themeColors.white | 背景颜色 |
| disableColor | _themeColors.gray_3 | 禁用颜色 |
| paddingHorizontal | 20.0 | 横向边距 |
| bottomBorderSize | 1 | 底部边框大小 |
| bottomBorderColor |  _themeColors.gray_2 | 底部边框颜色 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSCollapseTheme_ | 自定义主题 |
| containerStyles | _DSViewStyles_ | 外层样式 |
| itemTitleBarContainerStyles | _DSViewStyles_ | 子项标题栏样式 |
| itemTitleStyles | _DSTextViewStyles_ | 子项标题文字样式 |
| itemValueStyles | _DSTextViewStyles_ | 子项值文字样式 |
| itemSubTitleStyles | _DSTextViewStyles_ | 子项副标题文字样式 |
| itemValueDescribeStyles | _DSTextViewStyles_ | 子项值描述文字样式 |
| itemIconStyles | _DSViewStyles_ | 图标样式 |
