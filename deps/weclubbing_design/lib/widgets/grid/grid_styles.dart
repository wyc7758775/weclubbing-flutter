//
// import '../helpers/extend_theme.dart';
//
// /// 宫格样式
// class DSGridStyles extends ExtendTheme<DSGridTheme> {
//   /// 构造
//   DSGridStyles({
//     this.theme,
//     this.containerStyles,
//   });
//
//   /// 自定义主题
//   DSGridTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 当前组件主题(Null safety)
//   DSGridTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles({
//     bool border = true,
//   }) =>
//       DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//         borderWidth: border ? themeConfig.base.borderWidthHairline / 2 : null,
//         borderColor: border ? themeConfig.base.borderColor : null,
//       ).merge(containerStyles);
//
//   /// 内容样式
//   DSViewStyles getRowContainerStyles() => DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.spaceAround,
//       );
// }
