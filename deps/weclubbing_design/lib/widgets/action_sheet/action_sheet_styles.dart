// import '../../helpers/extend_theme.dart';
//
// import '../../weclubbing_design.dart';
//
// import 'action_sheet_theme.dart';
//
// /// 动作面板样式
// class DSActionSheetStyles extends ExtendTheme<DSActionSheetTheme> {
//   /// 动作面板主题
//   DSActionSheetTheme? theme;
//
//   /// 外部样式
//   DSViewStyles? containerStyles;
//
//   /// 标题文字样式
//   DSTextViewStyles? titleStyles;
//
//   /// 取消文字样式
//   DSTextViewStyles? cancelStyles;
//
// //  DSViewStyles? titleContainerStyles;
// //
// //  DSViewStyles? cancelContainerStyles;
//
//   /// 当前组件主题(Null safety)
//   DSActionSheetTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 构造
//   DSActionSheetStyles({
//     this.theme,
//     this.containerStyles,
//     this.titleStyles,
//     this.cancelStyles,
// //    this.titleContainerStyles,
// //    this.cancelContainerStyles,
//   });
//
//   /// 获取标题栏样式
//   DSViewStyles getTitleContainerStyles() => DSViewStyles(
//         height: activeTheme.titleHeight,
//         justifyContentSize: DSViewStylesJustifyContentSize.max,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   /// 获取取消栏样式
//   DSViewStyles getCancelContainerStyles() => DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         justifyContentSize: DSViewStylesJustifyContentSize.max,
//         height: activeTheme.cancelHeight,
//       );
//
//   /// 获取标题样式
//   DSViewStyles getTitleBackgroundStyles(bool closeable) => DSViewStyles(
//       paddingLeft: closeable ? 50 : 0,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//       flex: 1);
//
//   /// 获取标题文字样式
//   DSTextViewStyles getTitleStyles() => DSTextViewStyles().merge(titleStyles);
//
//   /// 获取取消文字样式
//   DSTextViewStyles getCancelStyles() => DSTextViewStyles().merge(cancelStyles);
// }
