//
// import '../helpers/extend_theme.dart';
//
// /// 滑动单元格样式
// class DSSwipeCellStyles extends ExtendTheme<DSSwipeCellTheme> {
//   /// 构造
//   DSSwipeCellStyles({
//     this.theme,
//     this.containerStyles,
//     this.editingContainerStyles,
//     this.actionContainerStyles,
//     this.actionContentStyles,
//     this.actionTextStyles,
//   });
//
//   /// 自定义主题
//   DSSwipeCellTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 外层样式
//   final DSViewStyles? editingContainerStyles;
//
//   /// 外层样式
//   final DSViewStyles? actionContainerStyles;
//
//   /// 内层样式
//   final DSViewStyles? actionContentStyles;
//
//   /// 按钮文字样式
//   final DSTextViewStyles? actionTextStyles;
//
//   /// 当前组件主题(Null safety)
//   DSSwipeCellTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         width: double.infinity,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         backgroundColor: activeTheme.swipeCellBackground,
//       ).merge(containerStyles);
//
//   /// 外层样式
//   DSViewStyles getEditingContainerStyles({
//     double height = 0,
//   }) =>
//       DSViewStyles(
//         height: height,
//         width: activeTheme.swipeCellEditingContentWidth,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         backgroundColor: activeTheme.swipeCellBackground,
//       ).merge(editingContainerStyles);
//
//   /// 外层样式
//   DSViewStyles getActionContainerStyles({
//     required bool isRight,
//   }) =>
//       DSViewStyles(
//         width: double.infinity,
//         height: double.infinity,
//         paddingLeft: isRight ? 16.0 : null,
//         paddingRight: !isRight ? 16.0 : null,
//         justifyContent: isRight
//             ? DSViewStylesJustifyContent.flexStart
//             : DSViewStylesJustifyContent.flexEnd,
//         alignItems: DSViewStylesAlignItems.center,
//         backgroundColor: activeTheme.swipeCellActionBackground,
//       ).merge(actionContainerStyles);
//
//   /// 内层样式
//   DSViewStyles getActionContentStyles({
//     required bool isRight,
//   }) =>
//       DSViewStyles(
//         justifyContent: isRight
//             ? DSViewStylesJustifyContent.flexStart
//             : DSViewStylesJustifyContent.flexEnd,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(actionContentStyles);
//
//   /// 按钮文字样式
//   DSTextViewStyles getActionTextStyles() => DSTextViewStyles(
//         fontSize: activeTheme.swipeCellActionTextFontSize,
//         color: activeTheme.swipeCellActionTextColor,
//         maxLines: 1,
//         overflow: DSTextViewOverflow.clip,
//       ).merge(actionTextStyles);
// }
