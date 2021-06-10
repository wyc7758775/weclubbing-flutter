// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// import 'slider_theme.dart';
//
// /// slider样式
// class DSSliderStyles extends ExtendTheme<DSSliderTheme> {
//   /// 构造
//   DSSliderStyles(
//       {this.theme, this.containerStyles, this.labelStyles, this.sliderStyles});
//
//   /// 自定义主题
//   DSSliderTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// slider样式
//   final DSViewStyles? sliderStyles;
//
//   /// 滑块文字样式
//   final DSTextViewStyles? labelStyles;
//
//   /// 当前组件主题(Null safety)
//   DSSliderTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles().merge(containerStyles);
//
//   /// 滑块样式
//   DSViewStyles getSliderStyles() => DSViewStyles(
//           width: sliderStyles?.width ?? activeTheme.sliderSize,
//           height: sliderStyles?.height ?? activeTheme.sliderSize,
//           backgroundColor: activeTheme.sliderColor,
//           borderRadius: (sliderStyles?.height ?? activeTheme.sliderSize) / 2,
//           display: sliderStyles?.display ?? DSViewStylesDisplay.flex,
//           justifyContent:
//               sliderStyles?.justifyContent ?? DSViewStylesJustifyContent.center,
//           alignItems: sliderStyles?.alignItems ?? DSViewStylesAlignItems.center,
//           shadow: const BoxShadow(
//               offset: Offset(0, 1),
//               color: Color(0xffdddddd),
//               blurRadius: 1.0,
//               spreadRadius: 1.0))
//       .merge(sliderStyles);
//
//   /// 进度文字样式
//   DSTextViewStyles getLabelStyles() => DSTextViewStyles().merge(labelStyles);
// }
