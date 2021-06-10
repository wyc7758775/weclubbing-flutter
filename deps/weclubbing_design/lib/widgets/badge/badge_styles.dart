// import 'package:flutter/material.dart';
//
//
// import '../helpers/extend_theme.dart';
//
// /// 徽标样式
// class DSBadgeStyles extends ExtendTheme<DSBadgeTheme> {
//   /// 构造
//   DSBadgeStyles({
//     this.theme,
//     this.containerStyles,
//     this.contentStyles,
//     this.dotStyles,
//     this.textStyles,
//   });
//
//   /// 自定义主题
//   DSBadgeTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 内容样式
//   final DSViewStyles? contentStyles;
//
//   /// 红点样式
//   final DSViewStyles? dotStyles;
//
//   /// 标题样式
//   final DSTextViewStyles? textStyles;
//
//   /// 当前组件主题(Null safety)
//   DSBadgeTheme get activeTheme => componentTheme!.merge(theme);
//
//   DSViewStylesStackAlignment _getStackAlignment(DSBadgePosition position) {
//     DSViewStylesStackAlignment alignment;
//     switch (position) {
//       case DSBadgePosition.topLeft:
//         alignment = DSViewStylesStackAlignment.topStart;
//         break;
//       case DSBadgePosition.topRight:
//         alignment = DSViewStylesStackAlignment.topEnd;
//         break;
//       case DSBadgePosition.bottomLeft:
//         alignment = DSViewStylesStackAlignment.bottomStart;
//         break;
//       case DSBadgePosition.bottomRight:
//         alignment = DSViewStylesStackAlignment.bottomEnd;
//         break;
//     }
//     return alignment;
//   }
//
//   /// 外层样式
//   DSViewStyles getContainerStyles({
//     DSBadgePosition position = DSBadgePosition.topRight,
//     bool hasChild = false,
//   }) =>
//       DSViewStyles(
//         display:
//             hasChild ? DSViewStylesDisplay.stack : DSViewStylesDisplay.flex,
//         stackAlignment: _getStackAlignment(position),
//       ).merge(containerStyles);
//
//   /// 红点样式
//   DSViewStyles getDotStyles({
//     bool hasChild = false,
//     Color? color,
//     double? top,
//     double? bottom,
//     double? left,
//     double? right,
//   }) =>
//       DSViewStyles(
//         position: hasChild
//             ? DSViewStylesPosition.absolute
//             : DSViewStylesPosition.relative,
//         top: top,
//         bottom: bottom,
//         left: left,
//         right: right,
//         width: activeTheme.badgeDotSize,
//         height: activeTheme.badgeDotSize,
//         borderRadius: 999,
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//         backgroundColor: color ?? activeTheme.badgeDotColor,
//       ).merge(dotStyles);
//
//   /// 内容样式
//   DSViewStyles getContentStyles({
//     bool hasChild = false,
//     Color? color,
//     double? top,
//     double? bottom,
//     double? left,
//     double? right,
//   }) =>
//       DSViewStyles(
//         position: hasChild
//             ? DSViewStylesPosition.absolute
//             : DSViewStylesPosition.relative,
//         top: top,
//         bottom: bottom,
//         left: left,
//         right: right,
//         minWidth: activeTheme.badgeSize,
//         minHeight: activeTheme.badgeSize,
//         padding: activeTheme.badgePadding,
//         borderRadius: 999,
//         borderWidth: activeTheme.badgeBorderWidth,
//         borderColor: color ?? activeTheme.badgeBackgroundColor,
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//         backgroundColor: color ?? activeTheme.badgeBackgroundColor,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(contentStyles);
//
//   /// 文字样式
//   DSTextViewStyles getTextStyles() => DSTextViewStyles(
//         color: activeTheme.badgeColor,
//         fontSize: activeTheme.badgeFontSize,
//         fontWeight: DSTextViewFontWeight.bold,
//       ).merge(textStyles);
// }
