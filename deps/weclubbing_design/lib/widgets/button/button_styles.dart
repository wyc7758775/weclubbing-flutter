// import 'dart:math';
//
// import 'package:flutter/material.dart';
//
// import 'package:weclubbing/commons/get_x/get_x.dart';
// import 'package:weclubbing/commons/helpers/enum_helper.dart';
//
//
// import '../helpers/extend_theme.dart';
//
// /// 按钮样式
// class DSButtonStyles extends ExtendTheme<DSButtonTheme> {
//   /// 构造
//   const DSButtonStyles({
//     this.theme,
//     this.containerStyles,
//     this.contentStyles,
//     this.textViewStyles,
//   });
//
//   /// 自定义主题
//   final DSButtonTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 内层样式
//   final DSViewStyles? contentStyles;
//
//   /// 按钮文字样式
//   final DSTextViewStyles? textViewStyles;
//
//   /// 当前组件主题(Null safety)
//   DSButtonTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 背景颜色
//   Color getBackgroundColor(
//     DSButtonType type, {
//     bool plain = false,
//     Color? color,
//   }) {
//     final Color backgroundColor = activeTheme.buttonNormalTypeBackgroundColor;
//     if (plain) {
//       return backgroundColor;
//     }
//     if (color != null && !plain) {
//       return color;
//     }
//     final String key =
//         'button${enumStringValue(type)!.capitalizeFirst}TypeBackgroundColor';
//     return activeTheme.keyValue<Color>(key) ?? backgroundColor;
//   }
//
//   /// 边框颜色
//   Color? getBorderColor(
//     DSButtonType type, {
//     Color? color,
//   }) {
//     final Color borderColor = activeTheme.buttonNormalTypeBorderColor;
//     if (color != null) {
//       return color;
//     }
//     final String key =
//         'button${enumStringValue(type)!.capitalizeFirst}TypeBorderColor';
//     return activeTheme.keyValue<Color>(key) ?? borderColor;
//   }
//
//   /// 字体颜色
//   Color? getFontColor(
//     DSButtonType type, {
//     bool plain = false,
//     Color? color,
//   }) {
//     final Color color = activeTheme.buttonNormalTypeColor;
//     if (plain) {
//       return getBorderColor(type, color: color);
//     }
//     final String key =
//         'button${enumStringValue(type)!.capitalizeFirst}TypeColor';
//     return activeTheme.keyValue<Color>(key) ?? color;
//   }
//
//   /// 内边距
//   double getPaddingHorizontal(DSButtonSize size) {
//     double value = 0;
//     switch (size) {
//       case DSButtonSize.mini:
//         value = themeConfig.base.spaceXs1;
//         break;
//       case DSButtonSize.small:
//         value = themeConfig.base.spaceXs;
//         break;
//       case DSButtonSize.normal:
//         value = themeConfig.base.spaceSm;
//         break;
//       case DSButtonSize.large:
//         value = themeConfig.base.spaceLg;
//         break;
//     }
//     return value;
//   }
//
//   /// 高度
//   double getHeight(DSButtonSize size) {
//     final String key =
//         'button${enumStringValue(size)!.capitalizeFirst}SizeHeight';
//     return activeTheme.keyValue<double>(key) ?? 0;
//   }
//
//   /// 字体大小
//   double getFontSize(DSButtonSize size) {
//     double fontSize = themeConfig.base.fontSizeMd;
//     switch (size) {
//       case DSButtonSize.mini:
//         fontSize = themeConfig.base.fontSizeXs;
//         break;
//       case DSButtonSize.small:
//         fontSize = themeConfig.base.fontSizeSm;
//         break;
//       case DSButtonSize.normal:
//         fontSize = themeConfig.base.fontSizeMd;
//         break;
//       case DSButtonSize.large:
//         fontSize = themeConfig.base.fontSizeLg;
//         break;
//     }
//     return fontSize;
//   }
//
//   /// 边框
//   double getBorderWidth({
//     Color? gradientColor,
//     bool hairline = false,
//   }) {
//     if (gradientColor != null) {
//       return 0;
//     }
//     return hairline
//         ? themeConfig.base.borderWidthHairline
//         : activeTheme.buttonBorderWidth;
//   }
//
//   /// 边框半径
//   double getBorderRadius({
//     bool square = false,
//     bool round = false,
//   }) {
//     if (square) {
//       return 0;
//     }
//     return round
//         ? activeTheme.buttonRoundBorderRadius
//         : activeTheme.buttonBorderRadius;
//   }
//
//   /// 加载图标大小
//   double getLoadingSquareSize(
//     DSButtonSize size, {
//     double? loadingSize,
//   }) {
//     return max<double>(24, loadingSize ?? getFontSize(size));
//   }
//
//   /// 外层样式
//   DSViewStyles getContainerStyles(
//     DSButtonType type,
//     DSButtonSize size, {
//     bool disabled = false,
//     Color? color,
//     Color? gradientColor,
//     bool hairline = false,
//     bool square = false,
//     bool round = false,
//     bool plain = false,
//   }) {
//     final _opacity = disabled ? activeTheme.buttonDisabledOpacity : 1.0;
//     final _styles = DSViewStyles(
//       flexDirection: DSViewStylesFlexDirection.row,
//       justifyContentSize: DSViewStylesJustifyContentSize.min,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//       height: getHeight(size),
//       paddingHorizontal: getPaddingHorizontal(size),
//       borderWidth:
//           getBorderWidth(gradientColor: gradientColor, hairline: hairline),
//       borderColor: getBorderColor(type, color: color),
//       borderRadius: getBorderRadius(square: square, round: round),
//       backgroundColor: getBackgroundColor(type, plain: plain, color: color),
//       opacity: _opacity,
//     );
//     return _styles.merge(containerStyles);
//   }
//
//   /// 内层样式
//   DSViewStyles getContentStyles() {
//     return const DSViewStyles(
//       flexDirection: DSViewStylesFlexDirection.row,
//       justifyContentSize: DSViewStylesJustifyContentSize.min,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//     ).merge(contentStyles);
//   }
//
//   /// 加载内容样式
//   DSViewStyles getLoadingContentStyles() {
//     return const DSViewStyles(
//       flexDirection: DSViewStylesFlexDirection.row,
//       justifyContentSize: DSViewStylesJustifyContentSize.min,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//     );
//   }
//
//   /// 文字外层样式
//   DSViewStyles getLoadingTextViewContainerStyles(DSButtonSize size) {
//     double value = 0;
//     switch (size) {
//       case DSButtonSize.mini:
//         value = themeConfig.base.spaceXs;
//         break;
//       case DSButtonSize.small:
//         value = themeConfig.base.spaceXs;
//         break;
//       case DSButtonSize.normal:
//         value = themeConfig.base.spaceXs;
//         break;
//       case DSButtonSize.large:
//         value = themeConfig.base.spaceSm;
//         break;
//     }
//     return DSViewStyles(marginLeft: value);
//   }
//
//   /// 文字样式
//   DSTextViewStyles getTextViewStyles(
//     DSButtonType type,
//     DSButtonSize size, {
//     bool plain = false,
//     Color? color,
//   }) {
//     return DSTextViewStyles(
//       color: getFontColor(type, plain: plain, color: color),
//       fontSize: getFontSize(size),
//     ).merge(textViewStyles);
//   }
// }
