//
// import '../helpers/extend_theme.dart';
//
// /// 搜索样式
// class DSNavBarStyles extends ExtendTheme<DSNavBarTheme> {
//   /// 构造
//   DSNavBarStyles({
//     this.theme,
//     this.leftContainerStyles,
//     this.leftContentStyles,
//     this.arrowStyles,
//     this.leftTextStyles,
//     this.titleTextStyles,
//     this.rightContainerStyles,
//     this.rightContentStyles,
//     this.rightTextStyles,
//   });
//
//   /// 自定义主题
//   DSNavBarTheme? theme;
//
//   /// 左侧外层样式
//   final DSViewStyles? leftContainerStyles;
//
//   /// 左侧内层样式
//   final DSViewStyles? leftContentStyles;
//
//   /// 箭头外层样式
//   final DSViewStyles? arrowStyles;
//
//   /// 左侧文本样式
//   final DSTextViewStyles? leftTextStyles;
//
//   /// 标题文本样式
//   final DSTextViewStyles? titleTextStyles;
//
//   /// 右侧外层样式
//   final DSViewStyles? rightContainerStyles;
//
//   /// 右侧内层样式
//   final DSViewStyles? rightContentStyles;
//
//   /// 右侧文本样式
//   final DSTextViewStyles? rightTextStyles;
//
//   /// 当前组件主题(Null safety)
//   DSNavBarTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 左侧外层样式
//   DSViewStyles getLeftContainerStyles() => DSViewStyles(
//         width: double.infinity,
//         height: double.infinity,
//         justifyContent: DSViewStylesJustifyContent.flexStart,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(leftContainerStyles);
//
//   /// 左侧内层样式
//   DSViewStyles getLeftContentStyles() => DSViewStyles(
//         paddingHorizontal: themeConfig.base.spaceSm,
//         minWidth: activeTheme.navBarHeight,
//         height: double.infinity,
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(leftContentStyles);
//
//   /// 箭头样式
//   DSViewStyles getArrowStyles() => DSViewStyles(
//         marginRight: themeConfig.base.spaceXs,
//       ).merge(arrowStyles);
//
//   /// 左侧文本样式
//   DSTextViewStyles getLeftTextStyles() => DSTextViewStyles(
//         color: activeTheme.navBarTextColor,
//         maxLines: 1,
//       ).merge(leftTextStyles);
//
//   /// 标题文本样式
//   DSTextViewStyles getTitleTextStyles() => DSTextViewStyles(
//         color: activeTheme.navBarTitleTextColor,
//         fontSize: activeTheme.navBarTitleFontSize,
//         maxLines: 1,
//       ).merge(titleTextStyles);
//
//   /// 左侧外层样式
//   DSViewStyles getRightContainerStyles({
//     double width = 100,
//   }) =>
//       DSViewStyles(
//         width: width,
//         height: double.infinity,
//         justifyContent: DSViewStylesJustifyContent.flexEnd,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(leftContainerStyles);
//
//   /// 右侧内层样式
//   DSViewStyles getRightContentStyles() => DSViewStyles(
//         paddingHorizontal: themeConfig.base.spaceSm,
//         minWidth: activeTheme.navBarHeight,
//         height: double.infinity,
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(rightContainerStyles);
//
//   /// 右侧文本样式
//   DSTextViewStyles getRightTextStyles() => DSTextViewStyles(
//         color: activeTheme.navBarTextColor,
//         maxLines: 1,
//       ).merge(rightTextStyles);
// }
