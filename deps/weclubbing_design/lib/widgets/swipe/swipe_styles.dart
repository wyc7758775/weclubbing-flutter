// import 'package:flutter/material.dart';
// import 'package:flutter/src/painting/alignment.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// slider样式
// class DSSwipeStyles extends ExtendTheme<DSSwipeTheme> {
//   /// 构造
//   DSSwipeStyles({
//     this.theme,
//     this.containerStyles,
//     this.indicatorStyles,
//   });
//
//   /// 自定义主题
//   DSSwipeTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 指示器样式
//   final DSViewStyles? indicatorStyles;
//
//   /// 当前组件主题(Null safety)
//   DSSwipeTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 指示器样式
//   DSViewStyles getIndicatorStyles(bool show) {
//     return DSViewStyles(
//       width: indicatorStyles?.width ?? activeTheme.indicatorSize,
//       height: indicatorStyles?.height ?? activeTheme.indicatorSize,
//       borderRadius:
//           indicatorStyles?.borderRadius ?? activeTheme.indicatorSize! / 2,
//       backgroundColor: getBackgroundColor(show),
//     ).merge(indicatorStyles);
//   }
//
//   Color? getBackgroundColor(bool show) {
//     if (indicatorStyles?.backgroundColor != null) {
//       return show
//           ? indicatorStyles?.backgroundColor
//           : indicatorStyles?.backgroundColor!.withOpacity(0.5);
//     } else {
//       return show ? activeTheme.activeColor : activeTheme.normalColor;
//     }
//   }
//
//   /// 外层样式
//   DSViewStyles getContainerStyles([DSViewStylesStackAlignment? stackAlign]) =>
//       DSViewStyles(
//         display: DSViewStylesDisplay.stack,
//         stackAlignment: stackAlign,
//       ).merge(containerStyles);
// }
