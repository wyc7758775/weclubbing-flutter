//
// import '../helpers/extend_theme.dart';
// import '../view/view_styles.dart';
//
// import 'checkbox.dart';
// import 'checkbox_theme.dart';
//
// ///Radio样式
// class DSCheckboxStyles extends ExtendTheme<DSCheckboxTheme> {
//   ///构造
//   DSCheckboxStyles({
//     this.theme,
//     this.containerStyles,
//     this.labelStyles,
//   });
//
//   ///自定义样式
//   DSCheckboxTheme? theme;
//
//   ///外层样式
//   final DSViewStyles? containerStyles;
//
//   ///文字样式
//   final DSTextViewStyles? labelStyles;
//
//   ///当前组件主题(Null safety)
//   DSCheckboxTheme get activeTheme => componentTheme!.merge(theme);
//
//   ///外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         display: DSViewStylesDisplay.flex,
//         flexWrap: DSViewStylesFlexWrap.wrap,
//         flexDirection: DSViewStylesFlexDirection.row,
//         justifyContent: DSViewStylesJustifyContent.flexStart,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(containerStyles);
//
//   ///labelStyles
//   DSTextViewStyles getLabelStyles(bool disable) => DSTextViewStyles(
//           fontSize: labelStyles?.fontSize ?? activeTheme.labelSize,
//           color: disable
//               ? (labelStyles?.color ?? activeTheme.labelColor)
//               : activeTheme.disableColor)
//       .merge(labelStyles);
// }
