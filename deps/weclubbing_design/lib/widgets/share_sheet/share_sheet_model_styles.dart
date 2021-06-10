//
// import '../helpers/extend_theme.dart';
//
// import 'share_sheet_model_theme.dart';
//
// /// 分享项样式
// class DSShareSheetModelStyles extends ExtendTheme<DSShareSheetModelTheme> {
//   /// 分享项主题
//   DSShareSheetModelTheme? theme;
//
//   /// 外部样式
//   DSViewStyles? containerStyles;
//
//   /// 标题样式
//   DSTextViewStyles? titleStyles;
//
//   /// 描述样式
//   DSTextViewStyles? descriptionStyles;
//
//   /// 构造
//   DSShareSheetModelStyles({
//     this.theme,
//     this.containerStyles,
//     this.titleStyles,
//     this.descriptionStyles,
//   });
//
//   /// 当前组件主题(Null safety)
//   DSShareSheetModelTheme get activeTheme => componentTheme!.merge(theme);
//
//   DSViewStyles getContainer(bool isScroll) => DSViewStyles(
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//         flexDirection: DSViewStylesFlexDirection.column,
//         alignItems: DSViewStylesAlignItems.center,
//         marginRight: isScroll ? 40 : 0,
//       ).merge(containerStyles);
// }
