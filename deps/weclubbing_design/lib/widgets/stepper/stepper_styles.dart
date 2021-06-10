// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// slider样式
// class DSStepperStyles extends ExtendTheme<DSStepperTheme> {
//   /// 构造
//   DSStepperStyles({
//     this.theme,
//     this.containerStyles,
//     this.plusLabelStyles,
//     this.plusContainerStyles,
//     this.minusContainerStyles,
//     this.minusLabelStyles,
//     this.contentContainerStyles,
//     this.contentLabelStyles,
//   });
//
//   /// 自定义主题
//   DSStepperTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 增加按钮样式
//   final DSViewStyles? plusContainerStyles;
//
//   /// 减小按钮样式
//   final DSViewStyles? minusContainerStyles;
//
//   /// 内容样式
//   final DSViewStyles? contentContainerStyles;
//
//   /// 内容文字样式
//   final DSTextViewStyles? contentLabelStyles;
//
//   /// 增加按钮文字样式
//   final DSTextViewStyles? plusLabelStyles;
//
//   /// 减小按钮文字样式
//   final DSTextViewStyles? minusLabelStyles;
//
//   /// 当前组件主题(Null safety)
//   DSStepperTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles().merge(containerStyles);
//
//   /// 减少按钮样式
//   DSViewStyles getMinusContainer(bool disable, bool disableMinus) {
//     Color? backgroundColor = activeTheme.disableColor;
//     if (disable) {
//       if (disableMinus) {
//         backgroundColor =
//             minusContainerStyles?.backgroundColor ?? activeTheme.color;
//       }
//     }
//     return DSViewStyles(
//       minWidth: minusContainerStyles?.width ??
//           minusContainerStyles?.minWidth ??
//           activeTheme.buttonWidth,
//       minHeight: minusContainerStyles?.height ??
//           minusContainerStyles?.minHeight ??
//           activeTheme.buttonHeight,
//       backgroundColor: backgroundColor,
//       borderTopLeftRadius: minusContainerStyles?.borderRadius == null
//           ? minusContainerStyles?.borderTopLeftRadius ??
//               activeTheme.borderRadius
//           : null,
//       borderBottomLeftRadius: minusContainerStyles?.borderRadius == null
//           ? minusContainerStyles?.borderBottomLeftRadius ??
//               activeTheme.borderRadius
//           : null,
//       alignItems: DSViewStylesAlignItems.center,
//       justifyContent: DSViewStylesJustifyContent.center,
//     ).merge(minusContainerStyles);
//   }
//
//   /// 减小按钮文字样式
//   DSTextViewStyles getMinusLableStyles(bool disable, bool disableMinus) {
//     Color? color = activeTheme.disableLabelColor;
//     if (disable) {
//       if (disableMinus) {
//         color = minusLabelStyles?.color ?? activeTheme.labelColor;
//       }
//     }
//     return DSTextViewStyles(
//       color: color,
//       fontSize: minusLabelStyles?.fontSize ?? activeTheme.fontSize,
//     ).merge(minusLabelStyles);
//   }
//
//   /// 增加按钮样式
//   DSViewStyles getPulsContainer(bool disable, bool disablePlus) {
//     Color? backgroundColor = activeTheme.disableColor;
//     if (disable) {
//       if (disablePlus) {
//         backgroundColor =
//             plusContainerStyles?.backgroundColor ?? activeTheme.color;
//       }
//     }
//     return DSViewStyles(
//       minWidth: plusContainerStyles?.width ??
//           plusContainerStyles?.minWidth ??
//           activeTheme.buttonWidth,
//       minHeight: plusContainerStyles?.height ??
//           plusContainerStyles?.minHeight ??
//           activeTheme.buttonHeight,
//       backgroundColor: backgroundColor,
//       borderTopRightRadius: plusContainerStyles?.borderRadius == null
//           ? plusContainerStyles?.borderTopLeftRadius ?? activeTheme.borderRadius
//           : null,
//       borderBottomRightRadius: plusContainerStyles?.borderRadius == null
//           ? plusContainerStyles?.borderBottomLeftRadius ??
//               activeTheme.borderRadius
//           : null,
//       alignItems: DSViewStylesAlignItems.center,
//       justifyContent: DSViewStylesJustifyContent.center,
//     ).merge(plusContainerStyles);
//   }
//
//   /// 增加按钮文字样式
//   DSTextViewStyles getPlusLabelStyles(bool disable, bool disablePlus) {
//     Color? color = activeTheme.disableLabelColor;
//     if (disable) {
//       if (disablePlus) {
//         color = plusLabelStyles?.color ?? activeTheme.labelColor;
//       }
//     }
//     return DSTextViewStyles(
//       color: color,
//       fontSize: plusLabelStyles?.fontSize ?? activeTheme.fontSize,
//       textAlign: DSTextViewTextAlign.center,
//     ).merge(plusLabelStyles);
//   }
//
//   /// 获取内容外部样式
//   DSViewStyles getContentContainerStyles(bool disable, bool disableInput) {
//     Color? backgroundColor = activeTheme.disableColor;
//     if (disable) {
//       if (disableInput) {
//         backgroundColor =
//             contentContainerStyles?.backgroundColor ?? activeTheme.color;
//       }
//     }
//
//     return DSViewStyles(
//       width: contentContainerStyles?.width ?? activeTheme.contentWidth,
//       height: contentContainerStyles?.height ?? activeTheme.contentHeight,
//       alignItems: DSViewStylesAlignItems.center,
//       justifyContent: DSViewStylesJustifyContent.center,
//       marginHorizontal:
//           contentContainerStyles?.marginHorizontal ?? activeTheme.spacing,
//       backgroundColor: backgroundColor,
//     ).merge(contentContainerStyles);
//   }
// }
