// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
// import 'rate_theme.dart';
//
// ///rate样式
// class DSRateStyles extends ExtendTheme<DSRateTheme> {
//   ///构造
//   DSRateStyles({
//     this.theme,
//     this.containerStyles,
//   });
//
//   ///自定义主题
//   DSRateTheme? theme;
//
//   ///外层样式
//   DSViewStyles? containerStyles;
//
//   /// 当前组件主题(Null safety)
//   DSRateTheme get activeTheme => componentTheme!.merge(theme);
//
//   DSViewStyles getContainerStyles() => DSViewStyles(
//           display: DSViewStylesDisplay.stack,
//           justifyContentSize: DSViewStylesJustifyContentSize.min)
//       .merge(containerStyles);
//
//   ///评分样式
//   DSViewStyles getStartStyles() => DSViewStyles(
//         marginRight: activeTheme.spacing,
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//       );
// }
