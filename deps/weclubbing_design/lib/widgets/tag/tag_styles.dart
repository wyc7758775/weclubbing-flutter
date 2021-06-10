// import 'package:flutter/material.dart';
//
//
// import '../helpers/extend_theme.dart';
//
// /// 徽标样式
// class DSTagStyles extends ExtendTheme<DSTagTheme> {
//   /// 构造
//   DSTagStyles({
//     this.theme,
//     this.containerStyles,
//     this.textStyles,
//   });
//
//   /// 自定义主题
//   DSTagTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 文本样式
//   final DSTextViewStyles? textStyles;
//
//   /// 当前组件主题(Null safety)
//   DSTagTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles({
//     required DSTagType type,
//     required DSTagSize size,
//   }) {
//     Color backgroundColor = Colors.transparent;
//     switch (type) {
//       case DSTagType.normal:
//         backgroundColor = activeTheme.tagNormalColor;
//         break;
//       case DSTagType.primary:
//         backgroundColor = activeTheme.tagPrimaryColor;
//         break;
//       case DSTagType.success:
//         backgroundColor = activeTheme.tagSuccessColor;
//         break;
//       case DSTagType.danger:
//         backgroundColor = activeTheme.tagDangerColor;
//         break;
//       case DSTagType.warning:
//         backgroundColor = activeTheme.tagWarningColor;
//         break;
//     }
//     double paddingHorizontal = 0;
//     double paddingVertical = 0;
//     double borderRadius = 0;
//     switch (size) {
//       case DSTagSize.normal:
//         paddingHorizontal = activeTheme.tagPaddingHorizontal;
//         paddingVertical = activeTheme.tagPaddingVertical;
//         borderRadius = activeTheme.tagBorderRadius;
//         break;
//       case DSTagSize.medium:
//         paddingHorizontal = activeTheme.tagMediumPaddingHorizontal;
//         paddingVertical = activeTheme.tagMediumPaddingVertical;
//         borderRadius = activeTheme.tagBorderRadius;
//         break;
//       case DSTagSize.large:
//         paddingHorizontal = activeTheme.tagLargePaddingHorizontal;
//         paddingVertical = activeTheme.tagLargePaddingVertical;
//         borderRadius = activeTheme.tagLargeBorderRadius;
//         break;
//     }
//     return DSViewStyles(
//       flexDirection: DSViewStylesFlexDirection.row,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//       backgroundColor: backgroundColor,
//       paddingHorizontal: paddingHorizontal,
//       paddingVertical: paddingVertical,
//       borderRadius: borderRadius,
//     ).merge(containerStyles);
//   }
//
//   /// 文本样式
//   DSTextViewStyles getTextStyles({
//     required DSTagSize size,
//   }) {
//     double fontSize = activeTheme.tagFontSize;
//     switch (size) {
//       case DSTagSize.normal:
//       case DSTagSize.medium:
//         fontSize = activeTheme.tagFontSize;
//         break;
//       case DSTagSize.large:
//         fontSize = activeTheme.tagLargeFontSize;
//         break;
//     }
//     return DSTextViewStyles(
//       color: activeTheme.tagTextColor,
//       fontSize: fontSize,
//       lineHeight: activeTheme.tagTextLineHeight,
//     ).merge(textStyles);
//   }
// }
