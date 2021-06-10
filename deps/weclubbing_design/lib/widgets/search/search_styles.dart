// import 'package:flutter/material.dart';
//
//
// import '../helpers/extend_theme.dart';
//
// /// 搜索样式
// class DSSearchStyles extends ExtendTheme<DSSearchTheme> {
//   /// 构造
//   DSSearchStyles({
//     this.theme,
//     this.containerStyles,
//     this.inputContainerStyles,
//     this.labelTextStyles,
//     this.leftIconStyles,
//     this.inputStyles,
//     this.clearIconStyles,
//     this.rightIconStyles,
//     this.actionContainerStyles,
//     this.actionTextStyles,
//   });
//
//   /// 自定义主题
//   DSSearchTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 输入外层样式
//   final DSViewStyles? inputContainerStyles;
//
//   /// 标题样式
//   final DSTextViewStyles? labelTextStyles;
//
//   /// 左侧图标样式
//   final DSViewStyles? leftIconStyles;
//
//   /// 输入样式
//   final DSViewStyles? inputStyles;
//
//   /// 清除图标样式
//   final DSViewStyles? clearIconStyles;
//
//   /// 右侧图标样式
//   final DSViewStyles? rightIconStyles;
//
//   /// 右侧取消按钮样式
//   final DSViewStyles? actionContainerStyles;
//
//   /// 右侧取消按钮文本样式
//   final DSTextViewStyles? actionTextStyles;
//
//   /// 当前组件主题(Null safety)
//   DSSearchTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles({
//     Color? background,
//   }) =>
//       DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         padding: activeTheme.searchPadding,
//         backgroundColor: background ?? activeTheme.searchBackgroundColor,
//       ).merge(containerStyles);
//
//   /// 内容样式
//   DSViewStyles getInputContainerStyles({
//     DSSearchShape shape = DSSearchShape.square,
//   }) =>
//       DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         padding: activeTheme.searchPadding,
//         minHeight: activeTheme.searchInputHeight,
//         backgroundColor: activeTheme.searchContentBackgroundColor,
//         borderRadius: shape == DSSearchShape.round ? 999 : null,
//       ).merge(inputContainerStyles);
//
//   /// 左侧文本外层样式
//   DSViewStyles getLabelContainerStyles() => DSViewStyles(
//         paddingRight: activeTheme.searchLabelPadding,
//       ).merge(leftIconStyles);
//
//   /// 左侧文本样式
//   DSTextViewStyles getLabelTextStyles({
//     bool error = false,
//   }) =>
//       DSTextViewStyles(
//         fontSize: activeTheme.searchLabelFontSize,
//         color: error ? themeConfig.colors.red : activeTheme.searchLabelColor,
//       ).merge(labelTextStyles);
//
//   /// 左侧图标样式
//   DSViewStyles getLeftIconStyles() => DSViewStyles().merge(leftIconStyles);
//
//   /// 输入样式
//   DSViewStyles getInputStyles() => DSViewStyles().merge(inputStyles);
//
//   /// 清除图标样式
//   DSViewStyles getClearIconStyles() => DSViewStyles().merge(clearIconStyles);
//
//   /// 右侧图标样式
//   DSViewStyles getRightIconStyles() => DSViewStyles(
//         paddingLeft: activeTheme.searchActionPadding,
//       ).merge(rightIconStyles);
//
//   /// 右侧取消按钮样式
//   DSViewStyles getActionContainerStyles() => DSViewStyles(
//         paddingLeft: activeTheme.searchActionPadding,
//       ).merge(actionContainerStyles);
//
//   /// 右侧取消按钮文本样式
//   DSTextViewStyles getActionTextStyles({
//     bool error = false,
//   }) =>
//       DSTextViewStyles(
//         fontSize: activeTheme.searchActionFontSize,
//         color:
//             error ? themeConfig.colors.red : activeTheme.searchActionTextColor,
//       ).merge(actionTextStyles);
// }
