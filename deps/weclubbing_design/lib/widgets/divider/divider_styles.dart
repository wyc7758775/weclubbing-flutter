// import 'package:flutter/material.dart';
//
//
// import '../helpers/extend_theme.dart';
//
// /// 单元格样式
// class DSDividerStyles extends ExtendTheme<DSDividerTheme> {
//   /// 构造
//   DSDividerStyles({
//     this.theme,
//     this.containerStyles,
//     this.contentStyles,
//     this.contentTextStyles,
//     this.contentLineStyles,
//     this.contentLeftLineStyles,
//     this.contentRightLineStyles,
//   });
//
//   /// 自定义主题
//   DSDividerTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 文字外层样式
//   final DSViewStyles? contentStyles;
//
//   /// 文字样式
//   final DSTextViewStyles? contentTextStyles;
//
//   /// 线样式
//   final DSViewStyles? contentLineStyles;
//
//   /// 左线样式
//   final DSViewStyles? contentLeftLineStyles;
//
//   /// 右线样式
//   final DSViewStyles? contentRightLineStyles;
//
//   /// 当前组件主题(Null safety)
//   DSDividerTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 分割线高度
//   double getLineHeight({
//     bool hairline = true,
//   }) =>
//       hairline
//           ? themeConfig.base.borderWidthHairline
//           : themeConfig.base.borderWidthBase;
//
//   /// 外层样式
//   DSViewStyles getContainerStyles({double? containerHorizontalPadding}) =>
//       DSViewStyles(
//         paddingHorizontal:
//             containerHorizontalPadding ?? activeTheme.dividerHorizontalPadding,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(containerStyles);
//
//   /// 文字外层样式
//   DSViewStyles getContentStyles() => DSViewStyles(
//         marginHorizontal: activeTheme.dividerContentPadding,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(contentStyles);
//
//   /// 文字样式
//   DSTextViewStyles getContentTextStyles({
//     Color? textColor,
//   }) =>
//       DSTextViewStyles(
//         textAlign: DSTextViewTextAlign.center,
//         color: textColor ?? activeTheme.dividerTextColor,
//         fontSize: activeTheme.dividerFontSize,
//         // lineHeight: activeTheme.dividerLineHeight,
//       ).merge(contentTextStyles);
//
//   /// 线样式
//   DSViewStyles getContentLineStyles({
//     bool hairline = true,
//     bool dashed = false,
//     Color? borderColor,
//   }) =>
//       DSViewStyles(
//         height: getLineHeight(hairline: hairline),
//         borderBottomWidth: getLineHeight(hairline: hairline),
//         borderBottomColor: borderColor ?? activeTheme.dividerBorderColor,
//         borderStyle: dashed
//             ? DSViewStylesBorderStyle.dashed
//             : DSViewStylesBorderStyle.solid,
//       ).merge(contentLineStyles);
//
//   /// 左线样式
//   DSViewStyles getContentLeftLineStyles({
//     bool hairline = true,
//     bool dashed = false,
//     Color? borderColor,
//     double? contentLeftWidth,
//   }) =>
//       getContentLineStyles(
//         hairline: hairline,
//         dashed: dashed,
//         borderColor: borderColor,
//       )
//           .copyWith(
//             flex: 0,
//             width: contentLeftWidth ?? activeTheme.dividerContentLeftWidth,
//           )
//           .merge(contentLeftLineStyles);
//
//   /// 右线样式
//   DSViewStyles getContentRightLineStyles({
//     bool hairline = true,
//     bool dashed = false,
//     Color? borderColor,
//     double? contentRightWidth,
//   }) =>
//       getContentLineStyles(
//         hairline: hairline,
//         dashed: dashed,
//         borderColor: borderColor,
//       )
//           .copyWith(
//             flex: 0,
//             width: contentRightWidth ?? activeTheme.dividerContentRightWidth,
//           )
//           .merge(contentRightLineStyles);
// }
