// import 'package:flutter/foundation.dart';
// import 'package:flutter/rendering.dart';
//
// import 'package:flutter/material.dart';
//
//
// import 'tab_bar_item.dart';
//
// /// 标签栏
// class DSTabBar extends StatelessWidget implements PreferredSizeWidget {
//   /// 构造
//   const DSTabBar({
//     Key? key,
//     this.controller,
//     this.indicatorColor,
//     this.indicatorWidth,
//     this.indicatorHeight,
//     this.indicatorBubbleRadius,
//     TabBarIndicatorSize? indicatorSize,
//     // this.indicator,
//     this.backgroundColor,
//     this.scrollspy = true,
//     this.bubble = false,
//     this.border = true,
//     this.activeColor,
//     this.inactiveColor,
//     this.safeAreaInsetBottom = false,
//     this.onPress,
//     this.theme,
//     this.styles,
//     required this.children,
//   })  : indicatorSize = indicatorSize ??
//             (bubble ? TabBarIndicatorSize.tab : TabBarIndicatorSize.label),
//         super(key: key);
//
//   /// 控制器
//   final TabController? controller;
//
//   /// 指示器颜色
//   final Color? indicatorColor;
//
//   /// 指示器宽度
//   final double? indicatorWidth;
//
//   /// 指示器高度
//   final double? indicatorHeight;
//
//   /// 气泡圆角
//   final double? indicatorBubbleRadius;
//
//   /// 指示器布局
//   final TabBarIndicatorSize indicatorSize;
//
//   /// 指示器自定义
//   // final Decoration? indicator;
//
//   /// 标签栏背景色
//   final Color? backgroundColor;
//
//   /// 是否允许滚动
//   final bool scrollspy;
//
//   /// 是否显示为气泡
//   final bool bubble;
//
//   /// 是否显示外边框
//   final bool border;
//
//   /// 选中标签的颜色
//   final Color? activeColor;
//
//   /// 未选中标签的颜色
//   final Color? inactiveColor;
//
//   /// 是否开启底部安全区适配
//   final bool safeAreaInsetBottom;
//
//   /// 点击
//   final ValueChanged<int>? onPress;
//
//   /// 自定义主题
//   final DSTabBarTheme? theme;
//
//   /// 自定义样式
//   final DSTabBarStyles? styles;
//
//   /// 子集
//   final List<DSTabBarItem> children;
//
//   /// 当前组件样式(Null Safety)
//   DSTabBarStyles get _styles => styles ?? DSTabBarStyles(theme: theme);
//
//   @override
//   Widget build(BuildContext context) {
//     var styles = _styles.getContainerStyles(
//       backgroundColor: backgroundColor,
//       border: border,
//     );
//     if (safeAreaInsetBottom) {
//       final MediaQueryData data = MediaQuery.of(context);
//       final EdgeInsets padding = data.padding;
//       styles = styles.copyWith(
//         height: _height + padding.bottom,
//       );
//     }
//     if (bubble) {
//       styles = styles.copyWith(borderRadius: _height / 2);
//     } else {
//       styles = styles.copyWith(
//         height: styles.height! + _lineIndicatorHeight,
//       );
//     }
//     return DSView(
//       styles: styles,
//       children: [
//         TabBar(
//           controller: controller,
//           isScrollable: scrollspy,
//           indicatorColor: _indicatorColor,
//           indicatorWeight: bubble ? 0 : _lineIndicatorHeight,
//           indicatorSize: indicatorSize,
//           indicator: _indicator,
//           labelColor: _activeLabelColor,
//           unselectedLabelColor: _inactiveLabelColor,
//           overlayColor: _overlayColor,
//           onTap: onPress,
//           tabs: _tabs,
//         ),
//       ],
//     );
//   }
//
//   @override
//   Size get preferredSize {
//     return Size.fromHeight(
//         bubble ? _bubbleIndicatorHeight : _lineIndicatorHeight);
//   }
//
//   /// 获取标签集
//   List<DSTabBarItem> get _tabs {
//     final List<DSTabBarItem> value = [];
//     for (final item in children) {
//       if (item is DSTabBarItem) {
//         value.add(item);
//       }
//     }
//     return value;
//   }
//
//   ///
//   double get _height {
//     final styles = _styles.getContainerStyles();
//     assert(styles.height != null);
//     return styles.height!;
//   }
//
//   ///
//   MaterialStateProperty<Color?>? get _overlayColor =>
//       MaterialStateProperty.resolveWith<Color?>(
//         (Set<MaterialState> states) => Colors.transparent,
//       );
//
//   ///
//   Color get _activeLabelColor =>
//       activeColor ??
//       (bubble
//           ? _styles.activeTheme.tabBarBubbleItemActiveColor
//           : _styles.activeTheme.tabBarItemActiveColor);
//
//   ///
//   Color get _inactiveLabelColor =>
//       inactiveColor ?? _styles.activeTheme.tabBarItemTextColor;
//
//   ///
//   double get _lineIndicatorHeight =>
//       indicatorHeight ?? _styles.activeTheme.tabBarIndicatorHeight;
//
//   ///
//   double get _bubbleIndicatorHeight => indicatorHeight ?? _height;
//
//   ///
//   Color get _indicatorColor =>
//       indicatorColor ?? _styles.activeTheme.tabBarIndicatorColor;
//
//   ///
//   Decoration? get _indicator => bubble
//       ? DSTabBarBubbleTabIndicator(
//           indicatorWidth: indicatorWidth,
//           indicatorHeight: _bubbleIndicatorHeight,
//           indicatorColor: _indicatorColor,
//           indicatorRadius: indicatorBubbleRadius ?? _height / 2,
//         )
//       : DSTabBarLineIndicator(
//           indicatorWidth: indicatorWidth,
//           indicatorHeight: _lineIndicatorHeight,
//           indicatorColor: _indicatorColor,
//         );
// }
