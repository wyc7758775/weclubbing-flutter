import 'checkbox_group_theme.dart';

///Radio样式
class DSCheckboxGroupStyles {
  ///构造
  DSCheckboxGroupStyles({
    this.theme,
    // this.containerStyles,
  });

  ///自定义样式
  DSCheckboxGroupTheme? theme;

// ///外层样式
// final DSViewStyles? containerStyles;
//
// ///当前组件主题(Null safety)
// DSCheckboxGroupTheme get activeTheme => componentTheme!.merge(theme);
//
// ///外层样式
// DSViewStyles getContainerStyles(
//     DSCheckboxGroupDirection direction, int colNum) {
//   DSViewStylesFlexWrap wrap = DSViewStylesFlexWrap.nowrap;
//   if (direction == DSCheckboxGroupDirection.horizontal) {
//     wrap = DSViewStylesFlexWrap.wrap;
//   }
//   if (direction == DSCheckboxGroupDirection.horizontal && colNum > 1) {
//     direction = DSCheckboxGroupDirection.vertical;
//     wrap = DSViewStylesFlexWrap.nowrap;
//   }
//   return DSViewStyles(
//     flexDirection: direction == DSCheckboxGroupDirection.horizontal
//         ? DSViewStylesFlexDirection.row
//         : DSViewStylesFlexDirection.column,
//     flexWrap: wrap,
//   ).merge(containerStyles);
// }
//
// ///选项样式
// DSViewStyles getOptionStyles() => DSViewStyles(
//     display: DSViewStylesDisplay.flex,
//     flexDirection: DSViewStylesFlexDirection.row,
//     justifyContent: activeTheme.justify);
}
