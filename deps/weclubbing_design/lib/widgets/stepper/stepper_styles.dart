// import 'package:flutter/material.dart';
// import 'package:weclubbing_design/helpers/extend_theme.dart';
// import 'package:weclubbing_design/widgets/stepper/stepper_theme.dart';
//
// /// slider样式
// class DSStepperStyles extends ExtendTheme<DSStepperTheme> {
//   /// 构造
//   DSStepperStyles({
//     required this.theme,
//     this.plusLabelStyles,
//     this.minusLabelStyles,
//     this.contentLabelStyles,
//   });
//
//   /// 自定义主题
//   DSStepperTheme? theme;
//
//   /// 内容文字样式
//   final TextStyle? contentLabelStyles;
//
//   /// 增加按钮文字样式
//   final TextStyle? plusLabelStyles;
//
//   /// 减小按钮文字样式
//   final TextStyle? minusLabelStyles;
//
//   /// 当前组件主题(Null safety)
//   DSStepperTheme get activeTheme => componentTheme.merge(theme);
//
//   /// 减小按钮文字样式
//   TextStyle getMinusLabelStyles(bool disable, bool disableMinus) {
//     Color? color = activeTheme.disableLabelColor;
//     if (disable) {
//       if (disableMinus) {
//         color = minusLabelStyles?.color ?? activeTheme.labelColor;
//       }
//     }
//     return TextStyle(
//       color: color,
//       fontSize: minusLabelStyles?.fontSize ?? activeTheme.fontSize,
//     ).merge(minusLabelStyles);
//   }
//
//   /// 增加按钮文字样式
//   TextStyle getPlusLabelStyles(bool disable, bool disablePlus) {
//     Color? color = activeTheme.disableLabelColor;
//     if (disable) {
//       if (disablePlus) {
//         color = plusLabelStyles?.color ?? activeTheme.labelColor;
//       }
//     }
//     return TextStyle(
//       color: color,
//       fontSize: plusLabelStyles?.fontSize ?? activeTheme.fontSize,
//       // textAlign: TextAlign.center,
//     ).merge(plusLabelStyles);
//   }
// }
