//
// import '../helpers/extend_theme.dart';
//
// /// 文件上传样式
// class DSUploaderStyles extends ExtendTheme<DSUploaderTheme> {
//   /// 构造
//   DSUploaderStyles({
//     this.theme,
//     this.containerStyles,
//     this.itemContainerStyles,
//     this.itemMaskStyles,
//     this.itemMaskTextContainerStyles,
//     this.itemMaskTextStyles,
//     this.itemDeleteContainerStyles,
//     this.itemDeleteStyles,
//     this.uploadItemContainerStyles,
//   });
//
//   /// 自定义主题
//   DSUploaderTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 外层样式
//   final DSViewStyles? itemContainerStyles;
//
//   /// 外层样式
//   final DSViewStyles? itemMaskStyles;
//
//   /// 外层样式
//   final DSViewStyles? itemMaskTextContainerStyles;
//
//   /// 外层样式
//   final DSTextViewStyles? itemMaskTextStyles;
//
//   /// 外层样式
//   final DSViewStyles? itemDeleteContainerStyles;
//
//   /// 外层样式
//   final DSViewStyles? itemDeleteStyles;
//
//   /// 外层样式
//   final DSViewStyles? uploadItemContainerStyles;
//
//   /// 当前组件主题(Null safety)
//   DSUploaderTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         width: double.infinity,
//         backgroundColor: activeTheme.uploaderBackgroundColor,
//       ).merge(containerStyles);
//
//   /// 外层样式
//   DSViewStyles getItemContainerStyles() => DSViewStyles(
//         display: DSViewStylesDisplay.stack,
//         stackAlignment: DSViewStylesStackAlignment.topEnd,
//       ).merge(itemContainerStyles);
//
//   /// 外层样式
//   DSViewStyles getItemMaskStyles() => DSViewStyles(
//         position: DSViewStylesPosition.absolute,
//         flexDirection: DSViewStylesFlexDirection.column,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         backgroundColor: activeTheme.uploaderMaskBackgroundColor,
//       ).merge(itemMaskStyles);
//
//   /// 外层样式
//   DSViewStyles getItemMaskTextContainerStyles() => DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         marginTop: themeConfig.base.spaceXs,
//       ).merge(itemMaskTextContainerStyles);
//
//   /// 外层样式
//   DSTextViewStyles getItemMaskTextStyles() => DSTextViewStyles(
//         fontSize: activeTheme.uploaderMaskTextFontSize,
//         color: activeTheme.uploaderMaskTextColor,
//         lineHeight: 1,
//       ).merge(itemMaskTextStyles);
//
//   /// 外层样式
//   DSViewStyles getItemDeleteContainerStyles() => DSViewStyles(
//         position: DSViewStylesPosition.absolute,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         width: activeTheme.uploaderDeleteIconSize + themeConfig.base.spaceXs1,
//         height: activeTheme.uploaderDeleteIconSize + themeConfig.base.spaceXs1,
//         backgroundColor: activeTheme.uploaderDeleteBackgroundColor,
//       ).merge(itemDeleteContainerStyles);
//
//   /// 外层样式
//   DSViewStyles getItemDeleteStyles() => DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         width: activeTheme.uploaderDeleteIconSize + themeConfig.base.spaceXs1,
//         height: activeTheme.uploaderDeleteIconSize + themeConfig.base.spaceXs1,
//       ).merge(itemDeleteStyles);
//
//   /// 外层样式
//   DSViewStyles getUploadItemContainerStyles() => DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(uploadItemContainerStyles);
// }
