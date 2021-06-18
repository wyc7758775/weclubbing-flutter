//
// import '../helpers/extend_theme.dart';
//
// /// 标签栏样式
// class DSTabBarItemStyles extends ExtendTheme<DSTabBarTheme> {
//   /// 构造
//   DSTabBarItemStyles({
//     this.theme,
//     this.containerStyles,
//     this.iconContainerStyles,
//     this.textStyles,
//   });
//
//   /// 自定义主题
//   DSTabBarTheme? theme;
//
//   /// 分组外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 分组内层样式
//   final DSViewStyles? iconContainerStyles;
//
//   /// 文字样式
//   final DSTextViewStyles? textStyles;
//
//   /// 当前组件主题(Null safety)
//   DSTabBarTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         height: activeTheme.tabBarHeight,
//       ).merge(containerStyles);
//
//   /// 外层样式
//   DSViewStyles getIconContainerStyles() => DSViewStyles(
//         marginBottom: activeTheme.tabBarItemMarginBottom,
//       ).merge(iconContainerStyles);
//
//   /// 文字样式
//   DSTextViewStyles getTextStyles() => DSTextViewStyles(
//         fontSize: activeTheme.tabBarItemFontSize,
//       ).merge(textStyles);
// }
