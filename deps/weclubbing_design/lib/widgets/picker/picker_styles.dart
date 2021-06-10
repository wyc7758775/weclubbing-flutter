// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// 选择器样式
// class DSPickerStyles extends ExtendTheme<DSPickerTheme> {
//   /// 构造
//   DSPickerStyles({
//     this.theme,
//     this.containerStyles,
//     this.toolBarContainerStyles,
//     this.toolBarButtonStyles,
//     this.cancelTextStyles,
//     this.titleTextStyles,
//     this.confirmTextTextStyles,
//     this.optionContainerStyles,
//     this.optionTextStyles,
//   });
//
//   /// 自定义主题
//   DSPickerTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 操作栏外层样式
//   final DSViewStyles? toolBarContainerStyles;
//
//   /// 操作栏按钮样式
//   final DSViewStyles? toolBarButtonStyles;
//
//   /// 取消文字样式
//   final DSTextViewStyles? cancelTextStyles;
//
//   /// 标题文字样式
//   final DSTextViewStyles? titleTextStyles;
//
//   /// 确认文字样式
//   final DSTextViewStyles? confirmTextTextStyles;
//
//   /// 选项外层样式
//   final DSViewStyles? optionContainerStyles;
//
//   /// 选项文字样式
//   final DSTextViewStyles? optionTextStyles;
//
//   /// 当前组件主题(Null safety)
//   DSPickerTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getStackStyles() => DSViewStyles(
//         display: DSViewStylesDisplay.stack,
//       );
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         backgroundColor: activeTheme.pickerBackgroundColor,
//       ).merge(containerStyles);
//
//   /// 加载中外层样式
//   DSViewStyles getLoadingContainerStyles() => DSViewStyles(
//         position: DSViewStylesPosition.absolute,
//         top: 0,
//         bottom: 0,
//         left: 0,
//         right: 0,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         backgroundColor: activeTheme.pickerLoadingMaskColor,
//       );
//
//   /// 操作栏外层样式
//   DSViewStyles getToolBarContainerStyles() => DSViewStyles(
//         height: activeTheme.pickerToolbarHeight,
//       ).merge(toolBarContainerStyles);
//
//   /// 操作栏按钮样式
//   DSViewStyles getToolBarButtonStyles() => DSViewStyles(
//         borderRadius: 0,
//         borderWidth: 0,
//         backgroundColor: Colors.transparent,
//         paddingHorizontal: activeTheme.pickerActionPadding,
//       ).merge(toolBarButtonStyles);
//
//   /// 取消文字样式
//   DSTextViewStyles getCancelTextStyles() => DSTextViewStyles(
//         color: activeTheme.pickerCancelActionColor,
//         fontSize: activeTheme.pickerActionFontSize,
//       ).merge(cancelTextStyles);
//
//   /// 标题文字样式
//   DSTextViewStyles getTitleTextStyles() => DSTextViewStyles(
//         fontSize: activeTheme.pickerTitleFontSize,
//       ).merge(titleTextStyles);
//
//   /// 确认文字样式
//   DSTextViewStyles getConfirmTextTextStyles() => DSTextViewStyles(
//         color: activeTheme.pickerConfirmActionColor,
//         fontSize: activeTheme.pickerActionFontSize,
//       ).merge(confirmTextTextStyles);
//
//   /// 选项外层样式
//   DSViewStyles getOptionContainerStyles({
//     double itemHeight = 0,
//   }) =>
//       DSViewStyles(
//         height: itemHeight,
//       ).merge(optionContainerStyles);
//
//   /// 选项文字样式
//   DSTextViewStyles getOptionTextStyles() => DSTextViewStyles(
//         color: activeTheme.pickerOptionTextColor,
//         fontSize: activeTheme.pickerOptionFontSize,
//       ).merge(optionTextStyles);
// }
