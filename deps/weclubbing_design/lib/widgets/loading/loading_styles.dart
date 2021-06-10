//
// import '../helpers/extend_theme.dart';
//
// /// 加载样式
// class DSLoadingStyles extends ExtendTheme<DSLoadingTheme> {
//   /// 构造
//   DSLoadingStyles({
//     this.theme,
//     this.containerStyles,
//     this.textViewContainerStyles,
//     this.textViewStyles,
//   });
//
//   /// 自定义主题
//   DSLoadingTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 加载描述外层样式
//   final DSViewStyles? textViewContainerStyles;
//
//   /// 加载描述样式
//   final DSTextViewStyles? textViewStyles;
//
//   /// 当前组件主题(Null safety)
//   DSLoadingTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 加载外层样式
//   DSViewStyles getContainerStyles({
//     double? size,
//   }) {
//     return DSViewStyles(
//       flexDirection: DSViewStylesFlexDirection.row,
//       justifyContentSize: DSViewStylesJustifyContentSize.min,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//       height: size ?? activeTheme.loadingSize,
//     ).merge(containerStyles);
//   }
//
//   /// 加载文字外层样式
//   DSViewStyles getTextViewContainerStyles() {
//     return DSViewStyles(
//       flexDirection: DSViewStylesFlexDirection.row,
//       justifyContentSize: DSViewStylesJustifyContentSize.min,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//       marginLeft: themeConfig.base.spaceXs,
//     ).merge(textViewContainerStyles);
//   }
//
//   /// 加载文字样式
//   DSTextViewStyles getTextViewStyles() {
//     return DSTextViewStyles(
//       fontSize: activeTheme.loadingTextFontSize,
//       color: activeTheme.loadingColor,
//     ).merge(textViewStyles);
//   }
// }
