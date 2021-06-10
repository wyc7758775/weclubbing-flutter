// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// slider样式
// class DSCollapseStyles extends ExtendTheme<DSCollapseTheme> {
//   /// 构造
//   DSCollapseStyles({
//     this.theme,
//     this.containerStyles,
//     this.itemTitleBarContainerStyles,
//     this.itemIconStyles,
//     this.itemSubTitleStyles,
//     this.itemTitleStyles,
//     this.itemValueDescribeStyles,
//     this.itemValueStyles,
//   });
//
//   /// 自定义主题
//   DSCollapseTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 子项标题栏样式
//   final DSViewStyles? itemTitleBarContainerStyles;
//
//   /// 子项标题文字样式
//   final DSTextViewStyles? itemTitleStyles;
//
//   /// 子项值文字样式
//   final DSTextViewStyles? itemValueStyles;
//
//   /// 子项副标题文字样式
//   final DSTextViewStyles? itemSubTitleStyles;
//
//   /// 子项值描述文字样式
//   final DSTextViewStyles? itemValueDescribeStyles;
//
//   /// 图标样式
//   final DSViewStyles? itemIconStyles;
//
//   /// 当前组件主题(Null safety)
//   DSCollapseTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         paddingHorizontal:
//             containerStyles?.paddingHorizontal ?? activeTheme.paddingHorizontal,
//         backgroundColor:
//             containerStyles?.backgroundColor ?? activeTheme.backgroundColor,
//         flexDirection:
//             containerStyles?.flexDirection ?? DSViewStylesFlexDirection.column,
//       ).merge(containerStyles);
//
//   /// 标题栏样式
//   DSViewStyles getItemTitleBarContainerStyles() {
//     return DSViewStyles(
//             minHeight:
//                 itemTitleBarContainerStyles?.minHeight ?? activeTheme.minHeight,
//             borderBottomWidth: itemTitleBarContainerStyles?.borderBottomWidth,
//             borderBottomColor: itemTitleBarContainerStyles?.borderBottomColor,
//             alignItems: itemTitleBarContainerStyles?.alignItems ??
//                 DSViewStylesAlignItems.center)
//         .merge(itemTitleBarContainerStyles);
//   }
//
//   /// 图标样式
//   DSViewStyles getIconStyles() => DSViewStyles().merge(itemIconStyles);
//
//   /// 标题样式
//   DSTextViewStyles getTitleStyles(bool disable) => DSTextViewStyles(
//         fontSize: itemTitleStyles?.fontSize ?? activeTheme.titleSize,
//         color: disable
//             ? itemTitleStyles?.color ?? activeTheme.titleColor
//             : activeTheme.disableColor,
//       ).merge(itemTitleStyles);
//
//   /// 值样式
//   DSTextViewStyles getValueStyles(bool disable) => DSTextViewStyles(
//         fontSize: itemValueStyles?.fontSize ?? activeTheme.valueSize,
//         color: disable
//             ? itemValueStyles?.color ?? activeTheme.valueColor
//             : activeTheme.disableColor,
//       ).merge(itemValueStyles);
//
//   /// 副标题样式
//   DSTextViewStyles getSubTitleStyles(bool disable) => DSTextViewStyles(
//         fontSize: itemSubTitleStyles?.fontSize ?? activeTheme.subTitleSize,
//         color: disable
//             ? itemSubTitleStyles?.color ?? activeTheme.subTitleColor
//             : activeTheme.disableColor,
//       ).merge(itemSubTitleStyles);
//
//   /// 描述样式
//   DSTextViewStyles getValueDescribeStyles(bool disable) => DSTextViewStyles(
//         fontSize:
//             itemValueDescribeStyles?.fontSize ?? activeTheme.valueDescribeSize,
//         color: disable
//             ? itemValueDescribeStyles?.color ?? activeTheme.valueDescribeColor
//             : activeTheme.disableColor,
//       ).merge(itemValueDescribeStyles);
// }
