# DSSwipe 轮播

### 介绍

轮播图展示。

### 引入

```dart

import 'package:weclubbing/design_widgets/design_widgets.dart';
```

## 代码演示

### 基础用法

```dart
final children = <Widget>[
    DSSwipe(
        styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
        children: [
            DSView(
                styles: DSViewStyles(
                    height: 150,
                    width: MediaQuery.of(context).size.width,
                    backgroundColor: Colors.blue[100],
                    justifyContent: DSViewStylesJustifyContent.center,
                    alignItems: DSViewStylesAlignItems.center),
                    children: [DSTextView(text: "1",)],),
            DSView(
                    styles: DSViewStyles(
                    height: 150,
                    width: MediaQuery.of(context).size.width,
                    backgroundColor: Colors.blue[200],
                    justifyContent: DSViewStylesJustifyContent.center,
                    alignItems: DSViewStylesAlignItems.center),
                    children: [DSTextView(text: "2",)],),
            DSView(
                styles: DSViewStyles(
                    height: 150,
                    width: MediaQuery.of(context).size.width,
                    backgroundColor: Colors.blue[300],
                    justifyContent: DSViewStylesJustifyContent.center,
                    alignItems: DSViewStylesAlignItems.center),
                    children: [DSTextView(text: "3",)],),
            DSView(
                styles: DSViewStyles(
                    height: 150,
                    width: MediaQuery.of(context).size.width,
                    backgroundColor: Colors.blue[400],
                    justifyContent: DSViewStylesJustifyContent.center,
                    alignItems: DSViewStylesAlignItems.center),
                    children: [DSTextView(text: "4",)],),
            DSView(
                styles: DSViewStyles(
                    height: 150,
                    width: MediaQuery.of(context).size.width,
                    backgroundColor: Colors.blue[500],
                    justifyContent: DSViewStylesJustifyContent.center,
                    alignItems: DSViewStylesAlignItems.center),
                    children: [DSTextView(text: "5",)],),
        ],
    ),
    DSSwipe(
        styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 300)),
        children: [
            Image.network(
                "https://images.tmtpost.com/uploads/images/2019/05/20190515105802283.jpg"),
            Image.network(
                "https://pic.17qq.com/img_biaoqing/85444342.jpeg"),
            Image.network(
                "https://inews.gtimg.com/newsapp_match/0/8386734743/0.jpg"),
            Image.network(
                "https://s.glen.cn/Upload/r1/054101015C8C827D8B6C068C230A8725.jpg"),
        ],
    ),
];
```

### 监听change事件

页面改变时回调onChange并返回页面地址

```dart

final child = DSSwipe(
              autoPlay: false,
              onChange: (index){
                DSToast.showmessage(index.toString());
              },
              styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
              children: [
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[100],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "1",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[200],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "2",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[300],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "3",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[400],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "4",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[500],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "5",)],),
              ],
            );
```

### 纵向滚动

通过设置 scrollDirection 属性改轮播图滚动方向，默认为横向滚动。
设置 indicatorPosition 属性改变指示器方向，默认为横向。

```dart

final child = DSSwipe(
              scrollDirection: Axis.vertical,
              indicatorPosition: DSViewStylesStackAlignment.centerStart,
              styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
              children: [
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[100],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "1",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[200],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "2",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[300],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "3",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[400],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "4",)],),
              ],
            );

```

### 监听点击

点击轮播图触发点击事件，回调 click 返回页面地址。

```dart

final child = DSSwipe(
              click: (index){
                DSToast.showmessage(index.toString());
              },
              styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
              children: [
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[100],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "1",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[200],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "2",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[300],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "3",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[400],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "4",)],),
              ],
            );

```
### 自定义指示器

通过 indicator 属性自定义指示器。indicatorPosition 属性可设置指示器位置。

```dart
int index = 1;
final child = DSSwipe(
              styles: DSSwipeStyles(containerStyles: DSViewStyles(height: 150)),
              indicator: DSView(
                styles: DSViewStyles(
                  padding: 5,
                  backgroundColor: Colors.white.withOpacity(0.1),
                  justifyContentSize: DSViewStylesJustifyContentSize.min,
                  right: 20
                ),
                children: [
                  DSTextView(text: "$index/4",)
                ],
              ),
              indicatorPosition: DSViewStylesStackAlignment.bottomEnd,
              onChange: (index){
                this.index = index;
                setState(() {

                });
              },
              children: [
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[100],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "1",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[200],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "2",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[300],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "3",)],),
                DSView(
                  styles: DSViewStyles(
                      height: 150,
                      width: MediaQuery.of(context).size.width,
                      backgroundColor: Colors.blue[400],
                      justifyContent: DSViewStylesJustifyContent.center,
                      alignItems: DSViewStylesAlignItems.center),
                  children: [DSTextView(text: "4",)],),
              ],
            );

```

## API

### 属性

| 参数 | 说明 | 类型 | 默认值 |
| --- | --- | --- | --- |
| imageList | 图片列表 | _List<String>_ | - |
| children | 子组件  | _List<Widget>_ | - |
| indicatorPosition | 指示器位置 | _DSViewStylesStackAlignment_ | `bottomCenter` |
| styles | 样式 | _DSTagStyles_ | - |
| autoPlay | 自动播放 | _bool_ | `true` |
| duration | 间隔时长 | _int_ | `3000` |
| page | 一开始显示第几页 | _int_ | `0` |
| touchable | 是否可以手动滑动 | _bool_ | `true` |
| showIndicators | 是否显示指示器 | _bool_ | `true` |
| scrollDirection | 方向 | _Axis_ | `Axis.horizontal` |
| indicator | 自定义指示器 | _Widget_ | `` |


### 事件

| 事件名     | 说明                                     | 回调参数            |
| ---------- | ---------------------------------------- | ------------------- |
| onChange | 页面改变回调 | _int_ |
| click | 页面点击回调 | _int_ |

### 主题变量

组件提供了下列变量，可用于自定义主题。

| 名称                             | 默认值               | 描述 |
| -------------------------------- | -------------------- | ---- |
| activeColor | _themeColors.blue | 激活颜色 |
| normalColor | _themeColors.white | 正常颜色 |
| indicatorSize |  10.0 | 指示器大小 |
| indicatorSpacing | 10.0 | 指示器间距 |
| indicatorMargin | 20.0 | 指示器离对应边距 |

### 样式变量

组件提供了下列变量，可用于自定义样式。

| 名称                             | 类型               | 描述 |
| -------------------------------- | -------------------- | ---- |
| theme | _DSSwipeTheme_ | 自定义主题 |
| containerStyles | _DSViewStyles_ | 外层样式 |
| indicatorStyles | _DSViewStyles_ | 指示器样式 |

