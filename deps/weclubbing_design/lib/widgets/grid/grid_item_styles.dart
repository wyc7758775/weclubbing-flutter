//
// import '../helpers/extend_theme.dart';
//
// /// 宫格样式
// class DSGridItemStyles extends ExtendTheme<DSGridTheme> {
//   /// 构造
//   DSGridItemStyles({
//     this.theme,
//     this.containerStyles,
//     this.touchableStyles,
//     this.badgeContainerStyles,
//     this.iconStyles,
//     this.textStyles,
//   });
//
//   /// 自定义主题
//   DSGridTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 外层样式
//   final DSViewStyles? touchableStyles;
//
//   /// 外层样式
//   final DSViewStyles? badgeContainerStyles;
//
//   /// 图标外层样式
//   final DSViewStyles? iconStyles;
//
//   /// 文字样式
//   final DSTextViewStyles? textStyles;
//
//   /// 当前组件主题(Null safety)
//   DSGridTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles({
//     bool center = true,
//     DSGridItemDirection direction = DSGridItemDirection.vertical,
//     double width = 0,
//     double height = 0,
//     bool touchable = false,
//     double gutter = 0,
//     bool shouldRenderChild = false,
//   }) =>
//       DSViewStyles(
//         width: width,
//         height: height,
//         paddingHorizontal: shouldRenderChild
//             ? null
//             : activeTheme.gridItemContentPaddingHorizontal,
//         paddingVertical: shouldRenderChild
//             ? null
//             : activeTheme.gridItemContentPaddingVertical,
//         backgroundColor:
//             !touchable ? activeTheme.gridItemContentBackgroundColor : null,
//         flexDirection: direction == DSGridItemDirection.vertical
//             ? DSViewStylesFlexDirection.column
//             : DSViewStylesFlexDirection.row,
//         justifyContent: center
//             ? DSViewStylesJustifyContent.center
//             : DSViewStylesJustifyContent.flexStart,
//         alignItems: center
//             ? DSViewStylesAlignItems.center
//             : DSViewStylesAlignItems.flexStart,
//       ).merge(containerStyles);
//
//   /// 外层样式
//   DSViewStyles getTouchableStyles({
//     bool center = true,
//     double width = 0,
//     double height = 0,
//   }) =>
//       DSViewStyles(
//         width: width,
//         height: height,
//         backgroundColor: activeTheme.gridItemContentBackgroundColor,
//       ).merge(touchableStyles);
//
//   /// 徽标外层样式
//   DSViewStyles getBadgeContainerStyles() => DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//       ).merge(badgeContainerStyles);
//
//   /// 图标外层样式
//   DSViewStyles getIconStyles({
//     DSGridItemDirection direction = DSGridItemDirection.vertical,
//   }) =>
//       DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//         marginBottom: direction == DSGridItemDirection.vertical
//             ? themeConfig.base.spaceXs
//             : null,
//         marginRight: direction == DSGridItemDirection.horizontal
//             ? themeConfig.base.spaceXs
//             : null,
//       ).merge(iconStyles);
//
//   /// 文字样式
//   DSTextViewStyles getTextStyles() => DSTextViewStyles(
//         color: activeTheme.gridItemTextColor,
//         fontSize: activeTheme.gridItemTextFontSize,
//         lineHeight: 1,
//       ).merge(textStyles);
// }
