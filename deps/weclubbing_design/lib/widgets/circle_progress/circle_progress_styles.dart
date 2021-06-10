// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// slider样式
// class DSCircleProgressStyles extends ExtendTheme<DSCircleProgressTheme> {
//   /// 构造
//   DSCircleProgressStyles({
//     this.theme,
//     this.containerStyles,
//     this.labelStyles,
//     this.labelContainerStyles,
//   });
//
//   /// 自定义主题
//   DSCircleProgressTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 进度条文字背景样式
//   final DSViewStyles? labelContainerStyles;
//
//   /// 进度条文字样式
//   final DSTextViewStyles? labelStyles;
//
//   /// 当前组件主题(Null safety)
//   DSCircleProgressTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles().merge(containerStyles);
//
//   /// 进度条文字背景样式
//   DSViewStyles getLabelContainerStyles(
//           double size, double radius, double strokeWidth) =>
//       DSViewStyles(
//         borderRadius:
//             labelContainerStyles?.borderRadius ?? (radius - strokeWidth),
//         width: size - strokeWidth * 2,
//         height: size - strokeWidth * 2,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(labelContainerStyles);
//
//   /// 进度文字样式
//   DSTextViewStyles getLabelStyles() => DSTextViewStyles(
//           fontSize: activeTheme.labelSize, color: activeTheme.labelColor)
//       .merge(labelStyles);
// }
