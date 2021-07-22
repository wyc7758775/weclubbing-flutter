// import 'package:flutter/material.dart';
//
// import 'dropdown_header.dart';
// import '../helpers/extend_theme.dart';
//
// import 'dropdown_header_theme.dart';
//
// /// dropdownHeader样式
// class DSDropdownHeaderStyles extends ExtendTheme<DSDropdownHeaderTheme> {
//   /// 构造
//   DSDropdownHeaderStyles({
//     this.theme,
//     this.containerStyles,
//     this.labelStyles,
//     this.iconStyles,
//     this.dividerStyles,
//   });
//
//   /// 自定义主题
//   DSDropdownHeaderTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// title样式
//   final DSTextViewStyles? labelStyles;
//
//   /// icon样式
//   final DSViewStyles? iconStyles;
//
//   /// 分割线样式
//   final DSViewStyles? dividerStyles;
//
//   /// 当前组件主题(Null safety)
//   DSDropdownHeaderTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         height: 50,
//         borderWidth: 1,
//         borderColor: Colors.grey,
//         display: DSViewStylesDisplay.flex,
//         flexDirection: DSViewStylesFlexDirection.row,
//       ).merge(containerStyles);
//
//   /// 获取每项样式
//   DSViewStyles getItemStyles(DSDropdownHeaderAlign align) => DSViewStyles(
//         display: DSViewStylesDisplay.flex,
//         flex: 1,
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//         justifyContent: getJustifyContent(align),
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(containerStyles);
//
//   /// 获取对齐方式
//   DSViewStylesJustifyContent? getJustifyContent(DSDropdownHeaderAlign align) {
//     if (align == DSDropdownHeaderAlign.center) {
//       return DSViewStylesJustifyContent.center;
//     } else {
//       return null;
//     }
//   }
//
//   /// 进度文字样式
//   DSTextViewStyles getLabelStyles(bool selected) => DSTextViewStyles(
//           color: selected
//               ? activeTheme.labelSelectedColor
//               : activeTheme.labelColor,
//           fontSize: activeTheme.labelSize,
//           overflow: DSTextViewOverflow.ellipsis)
//       .merge(labelStyles);
//
//   /// 分割线样式
//   DSViewStyles getDividerStyles() => DSViewStyles(
//         width: activeTheme.dividerWidth,
//         height: activeTheme.dividerHeight,
//         backgroundColor: activeTheme.dividerColor,
//       ).merge(dividerStyles);
// }
