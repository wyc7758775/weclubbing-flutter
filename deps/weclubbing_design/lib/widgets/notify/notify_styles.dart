// import 'dart:ui';
//
// import 'package:flutter/cupertino.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// 消息通知样式
// class DSNotifyStyles extends ExtendTheme<DSNotifyTheme> {
//   /// 消息通知主题
//   DSNotifyTheme? theme;
//
//   /// 外部样式
//   DSViewStyles? containerStyles;
//
//   /// 文字样式
//   DSTextViewStyles? labelStyles;
//
//   /// 当前组件主题(Null safety)
//   DSNotifyTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 构造
//   DSNotifyStyles({
//     this.theme,
//     this.containerStyles,
//     this.labelStyles,
//   });
//
//   /// 获取外部样式
//   DSViewStyles getContainerStyles(
//       double width,
//       double paddingTop,
//       double paddingBottom,
//       DSNotifyPosition position,
//       DSNotifyType type,
//       Color? color) {
//     Color backgroundColor;
//     if (color == null) {
//       if (type == DSNotifyType.primary) {
//         backgroundColor = activeTheme.primaryColor!;
//       } else if (type == DSNotifyType.success) {
//         backgroundColor = activeTheme.successColor!;
//       } else if (type == DSNotifyType.danger) {
//         backgroundColor = activeTheme.dangerColor!;
//       } else {
//         backgroundColor = activeTheme.warningColor!;
//       }
//     } else {
//       backgroundColor = color;
//     }
//
//     return DSViewStyles(
//       width: width,
//       minHeight:
//           50 + (position == DSNotifyPosition.top ? paddingTop : paddingBottom),
//       paddingBottom: position == DSNotifyPosition.bottom ? paddingBottom : 0,
//       paddingTop: position == DSNotifyPosition.top ? paddingTop : 0,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//       backgroundColor: backgroundColor,
//     ).merge(containerStyles);
//   }
//
//   /// 获取文字样式
//   DSTextViewStyles getLabelStyles() => DSTextViewStyles(
//         fontSize: labelStyles?.fontSize ?? activeTheme.labelSize,
//         color: labelStyles?.color ?? activeTheme.labelColor,
//       ).merge(labelStyles);
// }
