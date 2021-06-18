// import 'package:flutter/material.dart';
// import 'package:weclubbing_design/helpers/extend_theme.dart';
// import 'package:weclubbing_design/widgets/sidebar/sidebar_theme.dart';
//
//
//
// /// slider样式
// class DSSidebarStyles extends ExtendTheme<DSSidebarTheme> {
//   /// 构造
//   DSSidebarStyles({
//     this.theme,
//     this.containerStyles,
//     this.itemContainerStyles,
//     this.itemStyles,
//     this.indicatorStyles,
//   });
//
//   /// 自定义主题
//   DSSidebarTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 选项Item样式
//   final DSViewStyles? itemContainerStyles;
//
//   /// 选项文字样式
//   final DSTextViewStyles? itemStyles;
//
//   /// 指示器样式
//   final DSViewStyles? indicatorStyles;
//
//   /// 当前组件主题(Null safety)
//   DSSidebarTheme get activeTheme => componentTheme!.merge(theme);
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
//   /// 指示器外层样式
//   DSViewStyles getIndicatorContainerStyles() {
//     return DSViewStyles(
//       flexDirection: DSViewStylesFlexDirection.column,
//       justifyContent: DSViewStylesJustifyContent.center,
//       width: 5,
//       marginRight: 10,
//     );
//   }
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles().merge(containerStyles);
//
//   /// 获取左选项样式
//   DSViewStyles getItemContainerStyles(bool active) => DSViewStyles(
//           height: itemContainerStyles?.height ?? activeTheme.itemHeight,
//           alignItems: DSViewStylesAlignItems.center,
//           backgroundColor: active
//               ? itemContainerStyles?.backgroundColor ?? Colors.white
//               : null)
//       .merge(itemContainerStyles);
//
//   /// 获取左选项文字样式
//   DSTextViewStyles getItemStyles(bool disable) => DSTextViewStyles(
//         fontSize: itemStyles?.fontSize ?? activeTheme.labelSize,
//         color: !disable
//             ? activeTheme.disableColor
//             : itemStyles?.color ?? activeTheme.labelColor,
//       ).merge(itemStyles);
// }
