// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// 日历样式
// class DSCalendarStyles extends ExtendTheme<DSCalendarTheme> {
//   /// 日历主题
//   DSCalendarTheme? theme;
//
//   /// 外部样式
//   DSViewStyles? containerStyles;
//
//   /// weekBar 外部样式
//   DSViewStyles? weekBarContainer;
//
//   /// weekBar 文字样式
//   DSTextViewStyles? weekBarFontStyles;
//
//   /// 日文字样式
//   DSTextViewStyles? dayStyles;
//
//   /// 水印文字样式
//   DSTextViewStyles? markStyles;
//
//   /// 日历标题外部样式
//   DSViewStyles? titleContainerStyles;
//
//   /// 标题文字样式
//   DSTextViewStyles? titleStyles;
//
//   /// 当前组件主题(Null safety)
//   DSCalendarTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 构造
//   DSCalendarStyles({
//     this.theme,
//     this.containerStyles,
//   });
//
//   /// 获取外部样式
//   DSViewStyles getContainerStyles() {
//     return DSViewStyles(flexDirection: DSViewStylesFlexDirection.column)
//         .merge(containerStyles);
//   }
//
//   /// 获取weekBar外部样式
//   DSViewStyles getWeekBarContainerStyles(double height) {
//     return DSViewStyles(
//             height: height,
//             display: DSViewStylesDisplay.flex,
//             shadow: BoxShadow(
//                 color: Colors.grey.withOpacity(0.1),
//                 blurRadius: 5.0,
//                 offset: Offset(0, 6)))
//         .merge(weekBarContainer);
//   }
//
//   /// 获取weekBar文字样式
//   DSTextViewStyles getWeekBarTitleStyles() {
//     return DSTextViewStyles(
//       color: weekBarFontStyles?.color ?? activeTheme.titleFontColor,
//       fontSize: weekBarFontStyles?.fontSize ?? activeTheme.titleFontSize,
//     ).merge(weekBarFontStyles);
//   }
//
//   /// 获取日历标题外部样式
//   DSViewStyles getTitleContainerStyles() {
//     return DSViewStyles(
//       height: activeTheme.titleHeight,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//     ).merge(titleContainerStyles);
//   }
//
//   /// 获取日历标题文字样式
//   DSTextViewStyles getTitleStyles() {
//     return DSTextViewStyles(
//             fontSize: titleStyles?.fontSize ?? activeTheme.titleFontSize,
//             color: titleStyles?.color ?? activeTheme.titleFontColor)
//         .merge(titleStyles);
//   }
//
//   /// 获取选中样式
//   DSViewStyles getDayBackground(
//       bool isSelect, bool isRange, double cellWidth, double cellHeight) {
//     return DSViewStyles(
//       width: cellWidth,
//       height: cellHeight,
//       display: DSViewStylesDisplay.flex,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//       borderRadius: 5,
//       backgroundColor: isSelect
//           ? activeTheme.selectColor
//           : isRange
//               ? activeTheme.selectColor!.withOpacity(0.1)
//               : null,
//     );
//   }
//
//   /// 获取日文字颜色
//   DSTextViewStyles getDayStyles(bool isSelect, bool isRange, bool isOverdue) {
//     return DSTextViewStyles(
//       color: isSelect
//           ? Colors.white
//           : isRange
//               ? activeTheme.selectColor
//               : isOverdue
//                   ? Colors.grey[300]
//                   : Colors.black,
//       fontSize: dayStyles?.fontSize ?? activeTheme.dayFontSize,
//     ).merge(dayStyles);
//   }
//
//   /// 获取水印文字样式
//   DSTextViewStyles getMarkStyles() {
//     return DSTextViewStyles(
//       fontSize: markStyles?.fontSize ?? activeTheme.markFontSize,
//       fontWeight: DSTextViewFontWeight.bold,
//       color: markStyles?.color ?? activeTheme.markFontColor,
//     ).merge(markStyles);
//   }
// }
