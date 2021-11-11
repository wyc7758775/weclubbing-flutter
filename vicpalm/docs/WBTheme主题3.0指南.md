# WBTheme主题3.0指南

## 获取主题
```dart
import 'package:weclubbing_theme/weclubbing_theme.dart';

Widget buildSomeWidget() {
    // final _theme = context.theme;
    final _theme = context.wbTheme;
}
```

## 文字
```dart
/// 文字样式分类
/// color颜色统一为Color(0xFF27292B)
/// fontWeight文字粗细统一为FontWeight.w500
/// t前缀代表textStyle/typography
/// 后缀数字如28，代表字体大小
/// 已做自适应适配，无需再次适配
/// 无需调用adaptFontSize适配
/// t28 t26 t24 t22 
/// t18 t17 t16 t15 t14 t13 t12 t11
Widget buildSomeWidget() {
    // final _typography = context.typography;
    final _typography = context.wbTypography;
    return Row(
        children: [
            // 直接使用
            Text('文字1', style: context.t16),
            // 改变字体粗细
            Text('文字1', style: context.t16.fw600),
            // style: context.t16.setFW(FontWeight.w600),
            // style: context.t16.copyWith(
            //     fontWeight: FontWeight.w600,
            // ),
            // 改变字体颜色
            Text(
                '文字1',
                style: context.t16.setColor(context.black),
                // style: context.t16.copyWith(
                //     color: context.black,
                // ),
            ),
            // 自定义适配
            Text(
                '文字2',
                style: context.adaptTextStyle(36),
                // style: context.t16.copyWith(
                //     fontSize: 36.adaptFontSize,
                // ),
            ),
        ],
    );
}
```

## 颜色
```dart
/// 颜色命名
/// black(黑色)/color_000000(黑色)/black_90(黑色透明度90%)/color_000000_90(黑色透明度90%)
/// 颜色分类
/// color_black_90 黑色透明度90%
/// color_black_80 黑色透明度80%
/// color_black_70 黑色透明度70%
/// color_black_60 黑色透明度60%
/// color_black_50 黑色透明度50%
/// color_black_40 黑色透明度40%
/// color_2e6dff 主题色
/// color_primary 主题色
/// color_5abdff 主题辅助色
/// color_primary2 主题辅助色
/// color_ff6300 橘黄色
/// color_orange 橘黄色
/// color_ff3b30 红色
/// color_red 红色
/// color_000000 黑色
/// color_black 黑色
/// color_27292b 灰色1
/// color_grey1 灰色1
/// color_858c96 灰色2
/// color_grey2 灰色2
/// color_abb1b8 灰色3
/// color_grey3 灰色3
/// color_dadee2 灰色4
/// color_grey4 灰色4
/// color_f1f2f5 灰色5
/// color_grey5 灰色5
/// color_f8f8f8 灰色6
/// color_grey6 灰色6
/// color_bg 灰色7、背景色
/// color_ffffff 灰色7、白色
/// color_grey7 灰色7、白色
/// color_white 白色
/// color_2e6dff_14 主题色透明度14%
/// color_primary_14 主题色透明度14%
/// color_ff6300_14 主题辅助色透明度14%
/// color_orange_14 主题辅助色透明度14%
Widget buildSomeWidget() {
    // final _colorScheme = context.colorScheme;
    final _colorScheme = context.wbColorScheme;
    return Container(
        color: context.black,
    );
}
```

## 间距/尺寸
```dart
/// 均为 double 数字类型
/// 间距/命名
/// s2 间隔 2
/// s4 间隔 4
/// s6 间隔 6
/// s8 间隔 8
/// s10 间隔 10
/// s12 间隔 12
/// s14 间隔 14
/// s15 间隔 15
/// s16 间隔 16
/// s18 间隔 18
/// s20 间隔 20
/// s24 间隔 24
/// 尺寸命名
/// radius4 圆角 4
/// radius8 圆角 8
/// radius12 圆角 12
/// iconSize12 图标尺寸 12
/// iconSize16 图标尺寸 16
/// iconSize20 图标尺寸 20
/// iconSize24 图标尺寸 24
/// iconSize32 图标尺寸 32
/// iconSize40 图标尺寸 40
/// iconSize44 图标尺寸 44
/// iconSize48 图标尺寸 48
Widget buildSomeWidget() {
    // final _size = context.size;
    final _size = context.wbSize;
    return Row(
        children: [
            const SizedBox(height: context.wbSize.s2),
            /// ... 略
        ],
    );
}
```