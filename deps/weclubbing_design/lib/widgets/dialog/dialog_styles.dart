// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
// import '../steps/steps_theme.dart';
//
// import 'dialog_theme.dart';
//
// /// slider样式
// class DSDialogStyles extends ExtendTheme<DSDialogTheme> {
//   /// 构造
//   DSDialogStyles({
//     this.theme,
//     this.containerStyles,
//     this.titleStyles,
//     this.messageStyles,
//     this.cancelStyles,
//     this.confirmStyles,
//   });
//
//   /// 自定义主题
//   DSDialogTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 标题样式
//   final DSTextViewStyles? titleStyles;
//
//   /// 消息样式
//   final DSTextViewStyles? messageStyles;
//
//   /// 取消样式
//   final DSTextViewStyles? cancelStyles;
//
//   /// 确认样式
//   final DSTextViewStyles? confirmStyles;
//
//   /// 当前组件主题(Null safety)
//   DSDialogTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//           backgroundColor:
//               containerStyles?.backgroundColor ?? activeTheme.backgroundColor,
//           borderRadius:
//               containerStyles?.borderRadius ?? activeTheme.borderRadius,
//           flexDirection: DSViewStylesFlexDirection.column,
//           width: containerStyles?.width ?? activeTheme.width,
//           justifyContent: DSViewStylesJustifyContent.center,
//           alignItems: DSViewStylesAlignItems.center)
//       .merge(containerStyles);
//
//   ///获取标题样式
//   DSTextViewStyles getTitleStyles() => DSTextViewStyles(
//         fontSize: activeTheme.titleSize,
//         color: activeTheme.titleColor,
//       ).merge(titleStyles);
//
//   ///获取内容样式
//   DSTextViewStyles getMessageStyles() => DSTextViewStyles(
//           fontSize: activeTheme.messageSize,
//           color: activeTheme.messageColor,
//           textAlign: DSTextViewTextAlign.center)
//       .merge(messageStyles);
//
//   ///获取取消标题样式
//   DSTextViewStyles getCancelStyles() => DSTextViewStyles(
//         fontSize: activeTheme.cancelTitleSize,
//         color: activeTheme.cancelTitleColor,
//       ).merge(cancelStyles);
//
//   ///获取确认标题样式
//   DSTextViewStyles getConfirmStyles() => DSTextViewStyles(
//         fontSize: confirmStyles?.fontSize ?? activeTheme.confirmTitleSize,
//         color: confirmStyles?.color ?? activeTheme.confirmTitleColor,
//         fontWeight: confirmStyles?.fontWeight ?? DSTextViewFontWeight.bold,
//       ).merge(confirmStyles);
// }
