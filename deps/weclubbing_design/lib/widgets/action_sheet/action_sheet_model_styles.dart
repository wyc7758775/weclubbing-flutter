// import 'package:flutter/material.dart';
//
// import 'action_sheet_model_theme.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// 动作面板选项样式
// class DSActionSheetModelStyles extends ExtendTheme<DSActionSheetModelTheme> {
//   /// 动作面板选项主题
//   DSActionSheetModelTheme? theme;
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
//   /// 当前组件主题(Null safety)
//   DSActionSheetModelTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 构造
//   DSActionSheetModelStyles(
//       {this.theme,
//       this.containerStyles,
//       this.titleStyles,
//       this.descriptionStyles});
//
//   /// 获取标题栏样式
//   DSViewStyles getContainerStyles(
//           double radius, int index, bool round, String title, bool closeable) =>
//       DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         justifyContentSize: DSViewStylesJustifyContentSize.max,
//         paddingVertical: 10,
//         borderTopLeftRadius:
//             (round && (title == null && !closeable) && index == 0) ? radius : 0,
//         borderTopRightRadius:
//             (round && (title == null && !closeable) && index == 0) ? radius : 0,
//       );
//
//   DSTextViewStyles getTitleStyles(bool disabled) => DSTextViewStyles(
//           fontSize: titleStyles?.fontSize ?? activeTheme.titleSize,
//           color: disabled
//               ? titleStyles?.color ?? activeTheme.titleColor
//               : Colors.grey)
//       .merge(titleStyles);
//
//   DSTextViewStyles getDescriptionStyles(bool disabled) => DSTextViewStyles(
//         fontSize: activeTheme.descriptionSize,
//         color: disabled
//             ? descriptionStyles?.color ?? activeTheme.descriptionColor
//             : Colors.grey,
//       ).merge(descriptionStyles);
// }
