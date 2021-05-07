# DSBadge 徽标


### 引入

```dart
import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

初始化全局样式。
```dart
/// 样式
mixin BadgeExampleStyles {
  ///
  DSViewStyles get containerStyles => DSViewStyles(
        width: double.infinity,
        flexDirection: DSViewStylesFlexDirection.column,
      );

  ///
  DSViewStyles get rowStyles => DSViewStyles(
        paddingHorizontal: 20,
      );

  ///
  DSViewStyles get childStyles => DSViewStyles(
        width: 40,
        height: 40,
        // marginRight: 20,
        backgroundColor: Colors.grey[300],
      );
}

///
Widget renderChild() {
    return DSView(
    styles: super.childStyles,
    );
}

final children = <Widget>[
    const DSCellGroup(title: '基础用法'),
            DSRow(
              styles: super.rowStyles,
              children: [
                DSCol(children: [
                  DSBadge(
                    count: 5,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    count: 10,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    content: 'Hot',
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    dot: true,
                    child: renderChild(),
                  ),
                ]),
              ],
            ),
];
```

### 徽标位置

设置 position 属性改变徽标位置 默认为右上角。以下示例省略设置全局样式步骤

```dart

final child = DSRow(
              styles: super.rowStyles,
              children: [
                DSCol(children: [
                  DSBadge(
                    position: DSBadgePosition.topLeft,
                    count: 5,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    count: 10,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    position: DSBadgePosition.bottomLeft,
                    content: 'Hot',
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    position: DSBadgePosition.bottomRight,
                    dot: true,
                    child: renderChild(),
                  ),
                ]),
              ],
            );
```

### 徽标与组件距离

设置 distance 属性改变徽标与组件距离默认为center。

```dart

final child = DSRow(
                styles: super.rowStyles,
                children: [
                DSCol(children: [
                  DSBadge(
                    position: DSBadgePosition.topLeft,
                    distance: DSBadgeDistance.absolute,
                    count: 5,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    distance: DSBadgeDistance.absolute,
                    count: 10,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    position: DSBadgePosition.bottomLeft,
                    distance: DSBadgeDistance.absolute,
                    content: 'Hot',
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    position: DSBadgePosition.bottomRight,
                    distance: DSBadgeDistance.absolute,
                    dot: true,
                    child: renderChild(),
                  ),
                ]),
              ],
            );
```

### 最大值

设置 maxCount 属性设置徽标的最大值。
```dart

final child = DSRow(
              styles: super.rowStyles,
              children: [
                DSCol(children: [
                  DSBadge(
                    count: 100,
                    maxCount: 9,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    count: 100,
                    maxCount: 20,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    count: 100,
                    maxCount: 99,
                    child: renderChild(),
                  ),
                ]),
              ],
            );
```

### 自定义颜色

设置 color 属性设置徽标的颜色。
```dart

final child = DSRow(
              styles: super.rowStyles,
              children: [
                DSCol(children: [
                  DSBadge(
                    count: 5,
                    color: Colors.blue,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    count: 10,
                    color: Colors.blue,
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    dot: true,
                    color: Colors.blue,
                    child: renderChild(),
                  ),
                ]),
              ],
            );
```

### 自定义图标

```dart

final child = DSRow(
              styles: super.rowStyles,
              children: [
                DSCol(children: [
                  DSBadge(
                    contentWidget: const DSIcon(
                      DSIcons.success,
                      color: Colors.white,
                    ),
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    contentWidget: const DSIcon(
                      DSIcons.cross,
                      color: Colors.white,
                    ),
                    child: renderChild(),
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    contentWidget: const DSIcon(
                      DSIcons.down,
                      color: Colors.white,
                    ),
                    child: renderChild(),
                  ),
                ]),
              ],
            );
```

### 独立展示

```dart

final child = DSRow(
              styles: super.rowStyles,
              children: const [
                DSCol(children: [
                  DSBadge(
                    count: 20,
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    count: 100,
                    maxCount: 99,
                  ),
                ]),
                DSCol(children: [
                  DSBadge(
                    dot: true,
                  ),
                ]),
              ],
            );
```

## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| position | 位置方向 可选属性：topLeft、topRight、bottomLeft、bottomRight | _DSBadgePosition_ | `topRight` |
| distance | 位置间距 可选属性：absolute、center | _DSBadgeDistance_ | `center` |
| count | 徽标数值内容 | _int_ | - |
| content | 徽标字符内容 | _String_ | - |
| contentWidget | 徽标内容组件 | _Widget_ | - |
| color | 徽标背景颜色 | _Colors_ | - |
| dot | 是否展示为小红点 | _bool_ | `false` |
| maxCount | count 最大值，超过最大值会显示 {max}+ | _int_ | - |
| theme | 自定义主题 | _DSBadgeTheme_ | - |
| styles | 自定义样式 | _DSBadgeStyles_ | - |
| child | 子项 | _Widget_ | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| badgeSize | 24.0 | 徽标大小 |
| badgeColor | _themeColors.white | 徽标颜色 |
| badgePadding | 3.0 | 徽标内边距 |
| badgeFontSize |  _themeBase.fontSizeSm | 徽标字体大小 |
| badgeBorderWidth | _themeBase.borderWidthHairline | 徽标边框宽度 |
| badgeBackgroundColor |  _themeColors.red | 徽标背景颜色 |
| badgeDotColor | _themeColors.red | 徽标小红点颜色 |
| badgeDotSize | 8.0 | 徽标小红点大小 |


### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSBadgeTheme_ | 自定义主题 |
| containerStyles | _DSViewStyles_ | 外层样式 |
| contentStyles | _DSViewStyles_ | 内容样式 |
| dotStyles | _DSViewStyles_ | 红点样式 |
| textStyles | _DSTextViewStyles_ | 标题样式 |
