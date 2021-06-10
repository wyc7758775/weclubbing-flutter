//
// import '../helpers/extend_theme.dart';
//
// /// 消息通知样式
// class DSNoticeBarStyles extends ExtendTheme<DSNoticeBarTheme> {
//   /// 消息通知主题
//   DSNoticeBarTheme? theme;
//
//   /// 外部样式
//   DSViewStyles? containerStyles;
//
//   /// 文字样式
//   DSTextViewStyles? labelStyles;
//
//   /// 子项外部样式
//   DSViewStyles? itemContainerStyles;
//
//   /// 图标外部样式
//   DSViewStyles? iconContainerStyles;
//
//   /// 当前组件主题(Null safety)
//   DSNoticeBarTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 构造
//   DSNoticeBarStyles({
//     this.theme,
//     this.containerStyles,
//     this.labelStyles,
//     this.itemContainerStyles,
//     this.iconContainerStyles,
//   });
//
//   /// 获取外部样式
//   DSViewStyles getContainerStyles() {
//     return DSViewStyles(
//             display: DSViewStylesDisplay.flex,
//             flexDirection: DSViewStylesFlexDirection.row,
//             alignItems: DSViewStylesAlignItems.center,
//             minHeight: activeTheme.height)
//         .merge(containerStyles);
//   }
//
//   /// 获取文字外部样式
//   DSViewStyles getItemContainerStyles(double width, double height) {
//     return DSViewStyles(
//       width: width,
//       height: height,
//       display: DSViewStylesDisplay.stack,
//     ).merge(itemContainerStyles);
//   }
//
//   /// 获取垂直方向外部样式
//   DSViewStyles getItemVerticalContainerStyles(double width) {
//     return DSViewStyles(
//       width: width,
//       height: getItemVerticalHeight(),
//     ).merge(itemContainerStyles);
//   }
//
//   /// 获取垂直方向文字项高度
//   double getItemVerticalHeight() {
//     return containerStyles?.height ??
//         itemContainerStyles?.height ??
//         activeTheme.height!;
//   }
//
//   /// 获取文字样式
//   DSTextViewStyles getLabelStyles(bool wrapAble) => DSTextViewStyles(
//           overflow: wrapAble
//               ? DSTextViewOverflow.visible
//               : DSTextViewOverflow.ellipsis,
//           color: activeTheme.color,
//           fontSize: activeTheme.fontSize)
//       .merge(labelStyles);
//
//   /// 获取图标样式
//   DSViewStyles getIconContainerStyles() {
//     return DSViewStyles(
//       marginRight: iconContainerStyles?.marginRight ?? activeTheme.spacing,
//     ).merge(iconContainerStyles);
//   }
// }
