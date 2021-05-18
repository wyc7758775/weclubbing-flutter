# DSShareModel 分享面

### 介绍

分享时使用。

### 引入

```dart
import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart
/// 样式
mixin ShareSheetExampleStyles {
  ///标题容器样式
  DSViewStyles get titleContainerStyle => DSViewStyles(
        height: 50,
        flexDirection: DSViewStylesFlexDirection.row,
        alignItems: DSViewStylesAlignItems.center,
      );

  ///标题文字样式
  DSTextViewStyles get titleStyle =>
      DSTextViewStyles(color: const Color(0xff999999));
}

void _click(){
  DSShareSheet.show(
    isScroll: true,
    options: [
      DSShareModel(title: "选项A", iconData: DSIcons.wechat),
      DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
      DSShareModel(title: "选项C", iconData: DSIcons.peerPay),
      DSShareModel(title: "选项E", iconData: DSIcons.completed),
      DSShareModel(title: "选项F", iconData: DSIcons.pauseCircle),
    ],
  );
}

final child = DSCell(
                  title: "基础用法",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    _click();
                  },
                );
```

### 多行显示

以下示例省略样式。
```dart
void _click(){
  DSShareSheet.show(
    isScroll: true,
     options: [
            [
              DSShareModel(title: "选项A", iconData: DSIcons.wechat),
              DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
              DSShareModel(title: "选项C", iconData: DSIcons.peerPay),
              DSShareModel(title: "选项E", iconData: DSIcons.completed),
              DSShareModel(title: "选项F", iconData: DSIcons.pauseCircle),
              DSShareModel(title: "选项A", iconData: DSIcons.wechat),
              DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
              DSShareModel(title: "选项C", iconData: DSIcons.peerPay),
              DSShareModel(title: "选项E", iconData: DSIcons.completed),
              DSShareModel(title: "选项F", iconData: DSIcons.pauseCircle),
            ],
            [
              DSShareModel(title: "选项A", iconData: DSIcons.wechat),
              DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
              DSShareModel(title: "选项C", iconData: DSIcons.peerPay),
            ]
          ],
  );
}

final child = DSCell(
                  title: "展示多行选项",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    _click();
                  },
                );
```

### 自定义图标

```dart
void _click(){
  DSShareSheet.show(
          isScroll: true,
          options: [
            DSShareModel(
                title: "选项A",
                icon: const DSIcon(
                  DSIcons.birthdayCakeO,
                  size: 48,
                )),
            DSShareModel(
                title: "选项B",
                icon: const DSIcon(
                  DSIcons.music,
                  size: 48,
                )),
            DSShareModel(
                title: "选项C",
                icon: const DSIcon(
                  DSIcons.smileComment,
                  size: 48,
                )),
            DSShareModel(
                title: "选项E",
                icon: const DSIcon(
                  DSIcons.bell,
                  size: 48,
                )),
            DSShareModel(
                title: "选项F",
                icon: const DSIcon(
                  DSIcons.desktopO,
                  size: 48,
                )),
          ],
        );
}

final child = DSCell(
                  title: "自定义图标",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    _click();
                  },
                );
```


### 自定义组件

```dart
void _click(){
  DSShareSheet.show(
          isScroll: true,
          options: [
            DSShareModel(
                shareView: DSView(
                styles: DSViewStyles(
                justifyContent: DSViewStylesJustifyContent.center,
                flexDirection: DSViewStylesFlexDirection.column,
              ),
              children: [
                const DSTextView(
                  text: "啦啦啦德玛西亚",
                ),
                DSView(
                  styles: DSViewStyles(
                      width: 100, height: 50, backgroundColor: Colors.red),
                )
              ],
            )),
            DSShareModel(
                shareView: DSView(
              styles: DSViewStyles(
                justifyContent: DSViewStylesJustifyContent.center,
                flexDirection: DSViewStylesFlexDirection.column,
              ),
              children: [
                const DSTextView(
                  text: "啦啦啦德玛西亚",
                ),
                DSView(
                  styles: DSViewStyles(
                      width: 100, height: 50, backgroundColor: Colors.orange),
                )
              ],
            )),
            DSShareModel(
                shareView: DSView(
              styles: DSViewStyles(
                justifyContent: DSViewStylesJustifyContent.center,
                flexDirection: DSViewStylesFlexDirection.column,
              ),
              children: [
                const DSTextView(
                  text: "啦啦啦剑圣斯巴达",
                ),
                DSView(
                  styles: DSViewStyles(
                      width: 100, height: 50, backgroundColor: Colors.yellow),
                )
              ],
            )),
            DSShareModel(
                shareView: DSView(
              styles: DSViewStyles(
                justifyContent: DSViewStylesJustifyContent.center,
                flexDirection: DSViewStylesFlexDirection.column,
              ),
              children: [
                const DSTextView(
                  text: "啦啦啦蛮王空大",
                ),
                DSView(
                  styles: DSViewStyles(
                      width: 100, height: 50, backgroundColor: Colors.green),
                )
              ],
            )),
            DSShareModel(
                shareView: DSView(
              styles: DSViewStyles(
                justifyContent: DSViewStylesJustifyContent.center,
                flexDirection: DSViewStylesFlexDirection.column,
              ),
              children: [
                const DSTextView(
                  text: "草丛才是真正的家",
                ),
                DSView(
                  styles: DSViewStyles(
                      width: 100, height: 50, backgroundColor: Colors.blue),
                )
              ],
            )),
          ],
        );
}

final child = DSCell(
                  title: "自定义组件",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    _click();
                  },
                );
```

### 展示描述信息
通过 description 属性自定义描述信息。
```dart
void _click(){
  DSShareSheet.show(
          isScroll: true,
          description: "我是标题的描述",
          options: [
            DSShareModel(
                title: "选项A", iconData: DSIcons.wechat, description: "我是描述"),
            DSShareModel(title: "选项B", iconData: DSIcons.weappNav),
            DSShareModel(
                title: "选项C", iconData: DSIcons.peerPay, description: "我是描述"),
            DSShareModel(title: "选项E", iconData: DSIcons.completed),
            DSShareModel(
                title: "选项F",
                iconData: DSIcons.pauseCircle,
                description: "我是描述"),
          ],
        );
}

final child = DSCell(
                  title: "展示描述信息",
                  arrowDirection: CellArrowDirection.right,
                  onPress: () {
                    _click();
                  },
                );
```

## API

### DSShareSheet.show 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| options | 分享项 | _DSShareModel_ | - |
| title | 标题 | _String_ | `立即分享给好友` |
| description | 标题描述 | _String_ | - |
| isScroll | 是否允许滚动 | _bool_ | `false` |
| cancelTitle | 底部取消按钮标题 | _String_ | `取消` |
| clickOverlay | 点击覆盖 | _bool_ | `true` |
| styles | 自定义样式 | _DSShareSheetStyles_ | - |

### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| select | 选择分享项触发 | 分享项下标 |
| cancel | 点击取消触发 | - |
| close  | 关闭分享触发 | - |
| open   | 打开分享触发 | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| marginLeft | 40.0 | 进度条高度 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| cancelStyles | _DSViewStyles_ | 取消样式 |
| containerStyles | _DSViewStyles_ | 外层样式 |
| titleStyles | _DSTextViewStyles_ | 标题样式 |
| cancelTitleStyles | _DSTextViewStyles_ | 取消标题样式 |
| descriptionStyles | _DSTextViewStyles_ | 描述样式 |
| theme | _DSShareSheetTheme_ | 分享面板主题 |

### DSShareModel分享项属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| description | 描述 | _String_ | - |
| title | 标题 | _String_ | - |
| iconData | 分享图标 | _IconData_ | - |
| icon | 分享图标组件 | _Widget_ | - |
| shareView | 分享组件 | _Widget_ | - |
| titleStyles | 标题样式 | _DSTextViewStyles_ | - |
| descriptionStyles | 描述样式 | _DSTextViewStyles_ | - |
| disabled | 是否可点 | _bool_ | `true` |
| iconSize | 图标大小 | _double_ | - |
| styles | 分享项样式 | _DSShareSheetModelStyles_ | - |
| color | 颜色 | _Color_ | - |

### 分享面板主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| marginRight | 40.0 | 横向间距 |
| spacing | 40.0 | 图标与文字间距 |
| verticalPadding | 40.0 | 纵向间距 |
| iconSize | 40.0 | icon大小 |
| color | 40.0 | 图标颜色 |

### 分享项样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| containerStyles | _DSViewStyles_ | 外部样式 |
| titleStyles | _DSTextViewStyles_ | 标题样式 |
| descriptionStyles | _DSTextViewStyles_ | 描述样式 |
| theme | _DSShareSheetModelTheme_ | 分享项主题 |