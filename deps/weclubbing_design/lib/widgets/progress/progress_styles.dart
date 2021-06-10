// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// import 'progress_theme.dart';
//
// /// slider样式
// class DSProgressStyles extends ExtendTheme<DSProgressTheme> {
//   /// 构造
//   DSProgressStyles({
//     this.theme,
//     this.containerStyles,
//     this.labelStyles,
//     this.labelContainerStyles,
//     this.trackStyles,
//     this.progressStyles,
//   });
//
//   /// 自定义主题
//   DSProgressTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 轨道样式
//   final DSViewStyles? trackStyles;
//
//   /// 进度条样式
//   final DSViewStyles? progressStyles;
//
//   /// 进度条文字背景样式
//   final DSViewStyles? labelContainerStyles;
//
//   /// 进度条文字样式
//   final DSTextViewStyles? labelStyles;
//
//   /// 当前组件主题(Null safety)
//   DSProgressTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles().merge(containerStyles);
//
//   /// 获取轨道样式
//   DSViewStyles getTrackStyles() => DSViewStyles(
//         height: trackStyles?.height ?? activeTheme.strokeWidth,
//         borderRadius: (trackStyles?.height ?? activeTheme.progressHeight)! / 2,
//         backgroundColor: trackStyles?.backgroundColor ?? activeTheme.trackColor,
//       ).merge(trackStyles);
//
//   /// 获取进度条
//   DSViewStyles getProgressStyles(bool inActive, double width) => DSViewStyles(
//         width: width,
//         height: progressStyles?.height ?? activeTheme.strokeWidth,
//         borderTopLeftRadius:
//             (trackStyles?.height ?? activeTheme.progressHeight)! / 2,
//         borderBottomLeftRadius:
//             (trackStyles?.height ?? activeTheme.progressHeight)! / 2,
//         backgroundColor: inActive
//             ? (progressStyles?.backgroundColor ?? activeTheme.color)
//             : activeTheme.disableColor,
//       ).merge(progressStyles);
//
//   /// 进度条文字背景样式
//   DSViewStyles getLabelContainerStyles(bool inActive) => DSViewStyles(
//         minWidth: labelContainerStyles?.minWidth ?? activeTheme.progressWidth,
//         minHeight:
//             labelContainerStyles?.minHeight ?? activeTheme.progressHeight,
//         paddingHorizontal: 5,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         borderRadius:
//             (labelContainerStyles?.height ?? activeTheme.progressHeight!) / 2,
//         backgroundColor: inActive
//             ? (labelContainerStyles?.backgroundColor ?? activeTheme.color)
//             : activeTheme.disableColor,
//       ).merge(labelContainerStyles);
//
//   /// 进度文字样式
//   DSTextViewStyles getLabelStyles() => DSTextViewStyles(
//           fontSize: activeTheme.labelSize, color: activeTheme.labelColor)
//       .merge(labelStyles);
// }
