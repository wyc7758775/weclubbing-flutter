//
// import '../helpers/extend_theme.dart';
// import 'share_sheet_theme.dart';
//
// /// 分享面板样式
// class DSShareSheetStyles extends ExtendTheme<DSShareSheetTheme> {
//   /// 取消样式
//   DSViewStyles? cancelStyles;
//
//   /// 外层样式
//   DSViewStyles? containerStyles;
//
//   /// 标题样式
//   DSTextViewStyles? titleStyles;
//
//   /// 取消标题样式
//   DSTextViewStyles? cancelTitleStyles;
//
//   /// 描述样式
//   DSTextViewStyles? descriptionStyles;
//
//   /// 分享面板主题
//   DSShareSheetTheme? theme;
//
//   /// 当前组件主题(Null safety)
//   DSShareSheetTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 构造函数
//   DSShareSheetStyles({
//     this.theme,
//     this.containerStyles,
//     this.titleStyles,
//     this.cancelTitleStyles,
//     this.cancelStyles,
//     this.descriptionStyles,
//   });
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//       ).merge(containerStyles);
//
//   /// 获取分享项样式
//   DSViewStyles getItemStyles(bool isScroll) => DSViewStyles(
//         paddingLeft: isScroll ? activeTheme.marginLeft : 0,
// //        paddingTop: 20,
// //        paddingBottom: 20,
//         justifyContent: DSViewStylesJustifyContent.spaceAround,
//         justifyContentSize: DSViewStylesJustifyContentSize.max,
//       );
//
//   /// 取消样式
//   DSViewStyles getCancelStyles() => DSViewStyles().merge(cancelStyles);
//
//   /// 标题样式
//   DSTextViewStyles getTitleStyles() => DSTextViewStyles().merge(titleStyles);
//
//   /// 取消标题样式
//   DSTextViewStyles getCancelTitleStyles() =>
//       DSTextViewStyles().merge(titleStyles);
//
//   /// 描述样式
//   DSTextViewStyles getDescriptionStyles() =>
//       DSTextViewStyles().merge(titleStyles);
// }
