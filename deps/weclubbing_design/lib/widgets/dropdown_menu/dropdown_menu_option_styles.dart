// import 'package:flutter/material.dart';
//
// import 'dropdown_header.dart';
// import '../helpers/extend_theme.dart';
//
// import 'dropdown_header_theme.dart';
// import 'dropdown_menu_option_theme.dart';
//
// /// dropdownOption样式
// class DSDropdownMenuOptionStyles
//     extends ExtendTheme<DSDropdownMenuOptionTheme> {
//   /// 构造
//   DSDropdownMenuOptionStyles({
//     this.theme,
//     this.containerStyles,
//     this.labelStyles,
//     this.iconStyles,
//   });
//
//   /// 自定义主题
//   DSDropdownMenuOptionTheme? theme;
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
//   /// 当前组件主题(Null safety)
//   DSDropdownMenuOptionTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//           paddingLeft: 15,
//           paddingRight: 15,
//           height: 45,
//           borderBottomWidth: activeTheme.dividerHeight,
//           borderBottomColor: activeTheme.dividerColor,
//           alignItems: DSViewStylesAlignItems.center,
//           display: DSViewStylesDisplay.flex,
//           backgroundColor: activeTheme.backgroundColor)
//       .merge(containerStyles);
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
// }
