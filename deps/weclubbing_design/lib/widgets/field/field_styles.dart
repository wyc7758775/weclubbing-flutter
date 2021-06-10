// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// slider样式
// class DSFieldStyles extends ExtendTheme<DSFieldTheme> {
//   /// 构造
//   DSFieldStyles({
//     this.theme,
//     this.containerStyles,
//     this.labelContainerStyles,
//     this.labelStyles,
//     this.inputContainerStyles,
//     this.inputStyles,
//     this.placeholderStyles,
//     this.errorStyles,
//   });
//
//   /// 自定义主题
//   DSFieldTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 文本外层样式
//   final DSViewStyles? labelContainerStyles;
//
//   /// 文本样式
//   final DSTextViewStyles? labelStyles;
//
//   /// 输入框外层样式
//   final DSViewStyles? inputContainerStyles;
//
//   /// 输入框文字样式
//   final DSTextViewStyles? inputStyles;
//
//   /// 输入框提示文字样式
//   final DSTextViewStyles? placeholderStyles;
//
//   /// 错误提示样式
//   final DSTextViewStyles? errorStyles;
//
//   /// 当前组件主题(Null safety)
//   DSFieldTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles(bool isBorder) => DSViewStyles(
//         borderBottomWidth: !isBorder
//             ? containerStyles?.borderWidth ?? containerStyles?.borderBottomWidth
//             : activeTheme.borderWidth,
//         borderBottomColor: !isBorder
//             ? containerStyles?.borderColor ?? containerStyles?.borderBottomColor
//             : activeTheme.borderColor,
//         paddingHorizontal:
//             containerStyles?.paddingHorizontal ?? activeTheme.paddingHorizontal,
//         alignItems: DSViewStylesAlignItems.center,
//         minHeight: containerStyles?.height ??
//             containerStyles?.minHeight ??
//             activeTheme.minHeight,
//         backgroundColor:
//             containerStyles?.backgroundColor ?? activeTheme.backgroundColor,
//       ).merge(containerStyles);
//
//   DSViewStyles getBorderContainerStyles(bool isBorder) => DSViewStyles(
//         flex: 1,
//         borderBottomWidth: !isBorder
//             ? containerStyles?.borderWidth ?? containerStyles?.borderBottomWidth
//             : activeTheme.borderWidth,
//         borderBottomColor: !isBorder
//             ? containerStyles?.borderColor ?? containerStyles?.borderBottomColor
//             : activeTheme.borderColor,
//         minHeight: containerStyles?.height ??
//             containerStyles?.minHeight ??
//             activeTheme.minHeight,
//         backgroundColor:
//             containerStyles?.backgroundColor ?? activeTheme.backgroundColor,
//       ).merge(containerStyles);
//
//   /// label 外层样式
//   DSViewStyles getLabelContainerStyles() {
//     return DSViewStyles(
//       height: labelContainerStyles?.height ??
//           containerStyles?.height ??
//           containerStyles?.minHeight ??
//           activeTheme.minHeight,
//       width: labelContainerStyles?.width ?? activeTheme.labelWidth,
//       paddingTop: 15,
//     ).merge(labelContainerStyles);
//   }
//
//   DSViewStyles getStartContainerStyles() {
//     return DSViewStyles(
//       height: labelContainerStyles?.height ??
//           containerStyles?.height ??
//           containerStyles?.minHeight ??
//           activeTheme.minHeight,
//       paddingTop: 15,
//     ).merge(labelContainerStyles);
//   }
//
//   /// label 文字样式
//   DSTextViewStyles getLabelStyles(bool dsiable) {
//     return DSTextViewStyles(
//       color: !dsiable
//           ? activeTheme.disableColor
//           : labelStyles?.color ?? activeTheme.labelColor,
//       fontSize: labelStyles?.fontSize ?? activeTheme.labelSize,
//     ).merge(labelStyles);
//   }
//
//   /// 输入框外层样式
//   DSViewStyles getInputContainerStyles() {
//     return DSViewStyles(
//       flex: 1,
//       alignItems: DSViewStylesAlignItems.center,
//     ).merge(inputContainerStyles);
//   }
//
//   /// 输入框文字样式
//   TextStyle getInputStyles(bool disable) {
// //    return DSTextViewStyles(
// //      color: inputStyles?.color ?? activeTheme.textColor,
// //      fontSize: inputStyles?.fontSize ?? activeTheme.textSize,
// //    ).merge(inputStyles);
//
//     return TextStyle(
//       color: !disable
//           ? activeTheme.disableColor
//           : inputStyles?.color ?? activeTheme.textColor,
//       backgroundColor: inputStyles?.backgroundColor,
//       fontSize: inputStyles?.fontSize ?? activeTheme.textSize,
//       fontWeight: inputStyles?.nativeFontWeight,
//       fontStyle: inputStyles?.nativeFontStyle,
//       letterSpacing: inputStyles?.letterSpacing,
//       wordSpacing: inputStyles?.wordSpacing,
//       textBaseline: inputStyles?.nativeTextBaseline,
//       height: inputStyles?.lineHeight,
//       shadows: inputStyles?.nativeShadowList,
//       fontFeatures: inputStyles?.nativeFontFeatureList,
//       decoration: inputStyles?.nativeTextDecoration,
//       decorationColor: inputStyles?.textDecorationColor,
//       decorationStyle: inputStyles?.nativeTextDecorationStyle,
//       fontFamily: inputStyles?.fontFamily,
//       fontFamilyFallback: inputStyles?.fontFamilyFallback,
//       package: inputStyles?.fontFamilyPackage,
//     );
//   }
//
//   /// 提示文字样式
//   TextStyle getPlaceholderStyles() {
// //    return DSTextViewStyles(
// //      color: placeholderStyles?.color ?? activeTheme.placeholderColor,
// //      fontSize: placeholderStyles?.fontSize ?? activeTheme.placeholderSize,
// //    ).merge(placeholderStyles);
//
//     return TextStyle(
//       color: placeholderStyles?.color ?? activeTheme.placeholderColor,
//       backgroundColor: placeholderStyles?.backgroundColor,
//       fontSize: placeholderStyles?.fontSize ?? activeTheme.placeholderSize,
//       fontWeight: placeholderStyles?.nativeFontWeight,
//       fontStyle: placeholderStyles?.nativeFontStyle,
//       letterSpacing: placeholderStyles?.letterSpacing,
//       wordSpacing: placeholderStyles?.wordSpacing,
//       textBaseline: placeholderStyles?.nativeTextBaseline,
//       height: placeholderStyles?.lineHeight,
//       shadows: placeholderStyles?.nativeShadowList,
//       fontFeatures: placeholderStyles?.nativeFontFeatureList,
//       decoration: placeholderStyles?.nativeTextDecoration,
//       decorationColor: placeholderStyles?.textDecorationColor,
//       decorationStyle: placeholderStyles?.nativeTextDecorationStyle,
//       fontFamily: placeholderStyles?.fontFamily,
//       fontFamilyFallback: placeholderStyles?.fontFamilyFallback,
//       package: placeholderStyles?.fontFamilyPackage,
//     );
//   }
//
//   /// 错误文字样式
//   TextStyle getErrorStyles() {
// //    return DSTextViewStyles(
// //      color: placeholderStyles?.color ?? activeTheme.placeholderColor,
// //      fontSize: placeholderStyles?.fontSize ?? activeTheme.placeholderSize,
// //    ).merge(placeholderStyles);
//
//     return TextStyle(
//       color: errorStyles?.color ?? activeTheme.errorColor,
//       backgroundColor: errorStyles?.backgroundColor,
//       fontSize: errorStyles?.fontSize ?? activeTheme.errorSize,
//       fontWeight: errorStyles?.nativeFontWeight,
//       fontStyle: errorStyles?.nativeFontStyle,
//       letterSpacing: errorStyles?.letterSpacing,
//       wordSpacing: errorStyles?.wordSpacing,
//       textBaseline: errorStyles?.nativeTextBaseline,
//       height: errorStyles?.lineHeight,
//       shadows: errorStyles?.nativeShadowList,
//       fontFeatures: errorStyles?.nativeFontFeatureList,
//       decoration: errorStyles?.nativeTextDecoration,
//       decorationColor: errorStyles?.textDecorationColor,
//       decorationStyle: errorStyles?.nativeTextDecorationStyle,
//       fontFamily: errorStyles?.fontFamily,
//       fontFamilyFallback: errorStyles?.fontFamilyFallback,
//       package: errorStyles?.fontFamilyPackage,
//     );
//   }
// }
