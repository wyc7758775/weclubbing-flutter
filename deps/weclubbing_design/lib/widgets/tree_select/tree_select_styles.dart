// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// slider样式
// class DSTreeSelectStyles extends ExtendTheme<DSTreeSelectTheme> {
//   /// 构造
//   DSTreeSelectStyles({
//     this.theme,
//     this.containerStyles,
//     this.leftContainerStyles,
//     this.leftItemContainerStyles,
//     this.leftItemStyles,
//     this.indicatorStyles,
//     this.rightItemContainerStyles,
//     this.rightItemStyles,
//     this.rightContainerStyles,
//   });
//
//   /// 自定义主题
//   DSTreeSelectTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 左选项样式
//   final DSViewStyles? leftContainerStyles;
//
//   /// 左选项Item样式
//   final DSViewStyles? leftItemContainerStyles;
//
//   /// 左选项文字样式
//   final DSTextViewStyles? leftItemStyles;
//
//   /// 指示器样式
//   final DSViewStyles? indicatorStyles;
//
//   /// 右选项样式
//   final DSViewStyles? rightContainerStyles;
//
//   /// 右选项Item样式
//   final DSViewStyles? rightItemContainerStyles;
//
//   /// 右选项文字样式
//   final DSTextViewStyles? rightItemStyles;
//
//   /// 当前组件主题(Null safety)
//   DSTreeSelectTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 指示器样式
//   DSViewStyles getIndicatorStyles() {
//     return DSViewStyles(
//       width: indicatorStyles?.width ?? activeTheme.indicatorWidth,
//       height: indicatorStyles?.height ?? activeTheme.indicatorHeight,
//       backgroundColor:
//           indicatorStyles?.backgroundColor ?? activeTheme.activeColor,
//     ).merge(indicatorStyles);
//   }
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles().merge(containerStyles);
//
//   /// 获取左选项外层样式
//   DSViewStyles getLeftContainerStyles() => DSViewStyles(
//           backgroundColor: leftContainerStyles?.backgroundColor ??
//               activeTheme.backgroundColor)
//       .merge(leftContainerStyles);
//
//   /// 获取左选项样式
//   DSViewStyles getLeftItemContainerStyles(bool active) => DSViewStyles(
//           height: leftItemContainerStyles?.height ?? activeTheme.leftItemHeight,
//           alignItems: DSViewStylesAlignItems.center,
//           backgroundColor: active
//               ? leftItemContainerStyles?.backgroundColor ?? Colors.white
//               : null)
//       .merge(leftItemContainerStyles);
//
//   /// 获取左选项文字样式
//   DSTextViewStyles getLeftItemStyles(bool disable) => DSTextViewStyles(
//         fontSize: leftItemStyles?.fontSize ?? activeTheme.leftLabelSize,
//         color: !disable
//             ? activeTheme.disableColor
//             : leftItemStyles?.color ?? activeTheme.leftLabelColor,
//       ).merge(leftItemStyles);
//
//   /// 获取右选项外层样式
//   DSViewStyles getRightContainerStyles() => DSViewStyles(
//           backgroundColor: rightContainerStyles?.backgroundColor ??
//               activeTheme.backgroundColor)
//       .merge(rightContainerStyles);
//
//   /// 获取右选项样式
//   DSViewStyles getRightItemContainerStyles() => DSViewStyles(
//         height: rightItemContainerStyles?.height ?? activeTheme.rightItemHeight,
//         alignItems: DSViewStylesAlignItems.center,
//         paddingHorizontal: rightItemContainerStyles?.paddingHorizontal ??
//             activeTheme.paddingHorizontal,
//       ).merge(rightItemContainerStyles);
//
//   /// 获取右选项文字样式
//   DSTextViewStyles getRightItemStyles(bool show, bool disable) =>
//       DSTextViewStyles(
//         fontSize: rightItemStyles?.fontSize ?? activeTheme.rightLabelSize,
//         color: !disable
//             ? activeTheme.disableColor
//             : show
//                 ? activeTheme.activeColor
//                 : rightItemStyles?.color ?? activeTheme.rightLabelColor,
//       ).merge(rightItemStyles);
// }
