# DSGrid 宫格

### 介绍

通常用于商城商品列表的展示。

### 引入

```dart

import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础宫格

引入包后直接使用。

```dart

final child = DSGrid(
        children: [
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
        ],
      );
```

### 可点击的宫格

通过设置onPress、onLongPress属性后即可实现点击功能。

```dart

final child = DSGrid(
        children: [
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
            onPress: handlePress,
            onLongPress: handleLongPress,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
            onPress: handlePress,
            onLongPress: handleLongPress,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
            onPress: handlePress,
            onLongPress: handleLongPress,
          ),
        ],
      );
```

### 自定义列数

通过设置columnNum属性后即可自定义列数，默认4列。

```dart

final child = DSGrid(
        columnNum: 3,
        children: [
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
        ],
      );
```

### 自定义宫格内容

通过设置 renderChild 自定义格子内容。

```dart

final child = DSGrid(
        gutter: 10,
        columnNum: 3,
        children: [
          DSGridItem(
            renderChild: (double width, double height) {
              return DSImage(
                "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg",
                styles: DSImageStyles(
                  containerStyles: DSViewStyles(
                    width: width,
                    height: height,
                  ),
                ),
              );
            },
          ),
          DSGridItem(
            renderChild: (double width, double height) {
              return DSImage(
                "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg",
                styles: DSImageStyles(
                  containerStyles: DSViewStyles(
                    width: width,
                    height: height,
                  ),
                ),
              );
            },
          ),
          DSGridItem(
            renderChild: (double width, double height) {
              return DSImage(
                "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg",
                styles: DSImageStyles(
                  containerStyles: DSViewStyles(
                    width: width,
                    height: height,
                  ),
                ),
              );
            },
          ),
        ],
      );
```

### 正方形宫格

通过设置 square 属性后即可设置宫格形状为正方形。

```dart

final child = DSGrid(
        square: true,
        children: [
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            badge: "Hot",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            dot: true,
            icon: DSIcons.photoO,
          ),
        ],
      );
```

### 格子间距

通过设置 gutter 属性后即可设置宫格间距。

```dart

final child = DSGrid(
        gutter: 10,
        children: [
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            badge: "Hot",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            text: "文字",
            dot: true,
            icon: DSIcons.photoO,
          ),
        ],
      );
```

### 内容排列

通过设置 direction 属性后即可格子内容排列方向。

```dart

final child =  DSGrid(
        columnNum: 2,
        children: [
          DSGridItem(
            // direction: DSGridItemDirection.vertical,    //默认竖排
            text: "文字",
            icon: DSIcons.photoO,
          ),
          DSGridItem(
            direction: DSGridItemDirection.horizontal,  //横排
            text: "文字",
            icon: DSIcons.photoO,
          ),
        ],
      );
```



## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| itemHeight | 宫格 item 高 | _double_ | - |
| columnNum | 列数  | _int_ | 4 |
| gutter | 格子之间的间距 | _double_ | 0 |
| border | 是否显示边框 | _bool_ | `true` |
| square | 是否将格子固定为正方形 | _bool_ | `false` |
| theme | 自定义主题 | _DSGridTheme_ | - |
| styles | 自定义样式 | _DSGridStyles_ | - |
| children | 子项 | _List<DSGridItem>_ | - |

### 子集属性（DSGridItem）

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| center | 是否将格子内容居中显示 | _bool_ | `true` |
| direction | 格子内容排列的方向可选属性 横向：`horizontal` 纵向：`vertical` | _DSGridItemDirection_ | `vertical` |
| text | 文字 | _String_ | - |
| textWidget | 文字组件 | _Widget_ | - |
| icon | 图标 | _IconData_ | - |
| iconSize | 图标大小 | _double_ | - |
| iconColor | 图标颜色 | _Color_ | - |
| iconWidget | 图标组件 | _Widget_ | - |
| dot | 是否显示图标右上角小红点 | _double_ | `false` |
| badge | 图标右上角徽标的内容 | _String_ | - |
| theme | 自定义主题 | _DSGridTheme_ | - |
| styles | 自定义样式 | _DSGridItemStyles_ | - |
| child | 子项 | _Widget_ | - |
| renderChild | 子项 | _DSGridItemRenderChild_ | - |

### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| onPress      | 点击宫格，且按钮状态不为加载或禁用时触发 | - |
| onLongPress | 长按宫格，且按钮状态不为加载或禁用时触发 | - |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| gridItemHeight | 72.0 | 宫格 item 高 |
| gridItemContentPaddingHorizontal | _themeBase.spaceMd | 宫格横向内边距 |
| gridItemContentPaddingVertical | _themeBase.spaceXs1 | 宫格纵向内边距 |
| gridItemContentBackgroundColor | _themeColors.white | 宫格背景颜色 |
| gridItemContentActiveColor | _themeBase.activeColor | 宫格高亮颜色 |
| gridItemIconSize | 28.0 | 宫格图标大小 |
| gridItemTextColor | _themeColors.gray_6 | 宫格字体颜色 |
| gridItemTextFontSize | _themeBase.fontSizeSm | 宫格字体大小 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| containerStyles | _DSViewStyles_ | 外层样式 |
