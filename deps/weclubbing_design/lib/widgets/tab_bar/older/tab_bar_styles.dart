// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// 标签栏样式
// class DSTabBarStyles extends ExtendTheme<DSTabBarTheme> {
//   /// 构造
//   DSTabBarStyles({
//     this.theme,
//     this.containerStyles,
//   });
//
//   /// 自定义主题
//   DSTabBarTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 当前组件主题(Null safety)
//   DSTabBarTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles({
//     Color? backgroundColor,
//     bool border = true,
//   }) =>
//       DSViewStyles(
//         width: double.infinity,
//         height: activeTheme.tabBarHeight,
//         backgroundColor: backgroundColor ?? activeTheme.tabBarBackgroundColor,
//         flexDirection: DSViewStylesFlexDirection.column,
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//         justifyContent: DSViewStylesJustifyContent.flexStart,
//         alignItems: DSViewStylesAlignItems.flexStart,
//         borderWidth: border ? themeConfig.base.borderWidthHairline : null,
//         borderColor: border ? themeConfig.base.borderColor : null,
//       ).merge(containerStyles);
// }
