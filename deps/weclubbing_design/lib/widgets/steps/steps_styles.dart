// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
// import 'steps_theme.dart';
//
// import 'steps.dart';
//
// /// slider样式
// class DSStepsStyles extends ExtendTheme<DSStepsTheme> {
//   /// 构造
//   DSStepsStyles(
//       {this.theme,
//       this.containerStyles,
//       this.unFinishLineStyles,
//       this.unFinishPointStyles,
//       this.finishLineStyles,
//       this.finishPointStyles,
//       this.activePointStyles});
//
//   /// 自定义主题
//   DSStepsTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 未完成线样式
//   final DSViewStyles? unFinishLineStyles;
//
//   /// 已完成线样式
//   final DSViewStyles? finishLineStyles;
//
//   /// 已完成点样式
//   final DSViewStyles? unFinishPointStyles;
//
//   /// 未完成点样式
//   final DSViewStyles? finishPointStyles;
//
//   /// 激活点样式
//   final DSViewStyles? activePointStyles;
//
//   /// 当前组件主题(Null safety)
//   DSStepsTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//       ).merge(containerStyles);
//
//   /// 未完成点样式
//   DSViewStyles getUnFinishPointStyles() => DSViewStyles(
//           width: unFinishPointStyles?.width ?? activeTheme.pointSize,
//           height: unFinishPointStyles?.height ?? activeTheme.pointSize,
//           borderRadius: unFinishPointStyles?.width == null
//               ? activeTheme.pointSize! / 2
//               : unFinishPointStyles!.width! / 2,
//           backgroundColor: unFinishPointStyles?.backgroundColor ??
//               activeTheme.unFinishPointColor)
//       .merge(unFinishPointStyles);
//
//   /// 已完成点样式
//   DSViewStyles getFinishPointStyles() => DSViewStyles(
//           width: finishPointStyles?.width ?? activeTheme.pointSize,
//           height: finishPointStyles?.height ?? activeTheme.pointSize,
//           borderRadius: finishPointStyles?.width == null
//               ? activeTheme.pointSize! / 2
//               : finishPointStyles!.width! / 2,
//           backgroundColor: finishPointStyles?.backgroundColor ??
//               activeTheme.finishPointColor)
//       .merge(finishPointStyles);
//
//   /// 激活点样式
//   DSViewStyles getActivePointStyles() {
//     return DSViewStyles(
//             width: unFinishPointStyles?.width ?? activeTheme.activePointSize,
//             height: unFinishPointStyles?.height ?? activeTheme.activePointSize,
//             borderRadius: unFinishPointStyles?.width == null
//                 ? activeTheme.activePointSize! / 2
//                 : unFinishPointStyles!.width! / 2,
//             borderWidth: 4,
//             borderColor: Colors.blue[100],
//             backgroundColor: unFinishPointStyles?.backgroundColor ??
//                 activeTheme.activePointColor)
//         .merge(unFinishPointStyles);
//   }
//
//   /// 未完成线样式
//   DSViewStyles getUnFinishLineStyles(DSStepsDirection direction,
//       DSStepsAlign align, int index, int itemCount, int current) {
//     Color? backgroundColor;
//     if (direction == DSStepsDirection.horizontal) {
//       if (index != itemCount - 1) {
//         backgroundColor = (current <= index)
//             ? unFinishLineStyles?.backgroundColor ??
//                 activeTheme.unFinishLineColor
//             : finishLineStyles?.backgroundColor ?? activeTheme.finishLineColor;
//       }
//     } else {
//       backgroundColor = (current <= index)
//           ? unFinishLineStyles?.backgroundColor ?? activeTheme.unFinishLineColor
//           : finishLineStyles?.backgroundColor ?? activeTheme.finishLineColor;
//     }
//     return DSViewStyles(
//       flex: align == DSStepsAlign.end ? null : 1,
//       width: direction == DSStepsDirection.vertical
//           ? unFinishLineStyles?.width ?? activeTheme.lineWidth
//           : null,
//       height: direction == DSStepsDirection.horizontal
//           ? unFinishLineStyles?.height ?? activeTheme.lineWidth
//           : null,
//       backgroundColor: backgroundColor,
//       marginLeft: direction == DSStepsDirection.horizontal ? 10 : 0,
//       marginTop: direction == DSStepsDirection.vertical ? 10 : 0,
//     ).merge(unFinishLineStyles);
//   }
//
//   /// 已完成线样式
//   DSViewStyles getFinishLineStyles(DSStepsDirection direction,
//       DSStepsAlign align, int index, int itemCount, int current) {
//     Color? backgroundColor;
//     if (direction == DSStepsDirection.horizontal) {
//       if (index != 0) {
//         backgroundColor = (current >= index)
//             ? finishLineStyles?.backgroundColor ?? activeTheme.finishLineColor
//             : unFinishLineStyles?.backgroundColor ??
//                 activeTheme.unFinishLineColor;
//       }
//     } else {
//       backgroundColor = (current >= index)
//           ? finishLineStyles?.backgroundColor ?? activeTheme.finishLineColor
//           : unFinishLineStyles?.backgroundColor ??
//               activeTheme.unFinishLineColor;
//     }
//     double? width = direction == DSStepsDirection.vertical
//         ? finishLineStyles?.width ?? activeTheme.lineWidth
//         : null;
//     double? height = direction == DSStepsDirection.horizontal
//         ? (finishLineStyles?.height ?? activeTheme.lineWidth)
//         : null;
//     return DSViewStyles(
//       flex: align == DSStepsAlign.start ? null : 1,
//       width: width,
//       height: height,
//       backgroundColor: backgroundColor,
//       marginRight: direction == DSStepsDirection.horizontal ? 10 : 0,
//       marginBottom: direction == DSStepsDirection.vertical ? 10 : 0,
//     ).merge(finishLineStyles);
//   }
// }
