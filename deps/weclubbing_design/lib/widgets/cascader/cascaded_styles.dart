// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// import 'cascaded_theme.dart';
//
// /// 动作面板样式
// class DSCascadedStyles extends ExtendTheme<DSCascadedTheme> {
//   /// 动作面板主题
//   DSCascadedTheme? theme;
//
//   /// 外部样式
//   DSViewStyles? containerStyles;
//
//   /// 选项样式
//   DSViewStyles? optionStyles;
//
//   /// 选项文字样式
//   DSTextViewStyles? optionLabelStyles;
//
//   /// tab 样式
//   DSTabBarStyles? tabBarStyles;
//
//   /// tabItem 样式
//   DSTabBarItemStyles? tabBarItemStyles;
//
//   /// 当前组件主题(Null safety)
//   DSCascadedTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 构造
//   DSCascadedStyles({
//     this.theme,
//     this.containerStyles,
//     this.optionStyles,
//     this.tabBarStyles,
//     this.tabBarItemStyles,
//   });
//
//   /// 获取tabBar样式
//   DSTabBarStyles? getTabBarStyles() => tabBarStyles ?? DSTabBarStyles();
//
//   /// 获取tabBarItem样式
//   DSTabBarItemStyles? getTabBarItemStyles() =>
//       tabBarItemStyles ?? DSTabBarItemStyles();
//
//   /// 获取选项文字样式
//   DSTextViewStyles? getOptionLabelStyles(bool check) {
//     return DSTextViewStyles(
//       color: check ? activeTheme.activeColor : Colors.black,
//       fontSize: activeTheme.labelSize,
//     ).merge(optionLabelStyles);
//   }
//
//   /// 获取选项样式
//   DSViewStyles getOptionStyles() {
//     return DSViewStyles(
//             backgroundColor: activeTheme.tabBackgroundColor,
//             height: 50,
//             alignItems: DSViewStylesAlignItems.center,
//             justifyContent: DSViewStylesJustifyContent.spaceBetween)
//         .merge(optionStyles);
//   }
// }
