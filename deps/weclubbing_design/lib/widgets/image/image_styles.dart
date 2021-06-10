//
// import '../helpers/extend_theme.dart';
//
// /// 图片样式
// class DSImageStyles extends ExtendTheme<DSImageTheme> {
//   /// 构造
//   const DSImageStyles({
//     this.theme,
//     this.containerStyles,
//   });
//
//   /// 自定义主题
//   final DSImageTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 当前组件主题(Null safety)
//   DSImageTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles({
//     double? width,
//     double? height,
//     double? radius,
//     bool? round,
//   }) {
//     final styles = DSViewStyles(
//       width: width,
//       height: height,
//       flexDirection: DSViewStylesFlexDirection.row,
//       justifyContent: DSViewStylesJustifyContent.center,
//       alignItems: DSViewStylesAlignItems.center,
//       backgroundColor: activeTheme.imagePlaceholderBackgroundColor,
//     ).merge(containerStyles);
//     double borderRadius = radius ?? 0;
//     if (round != null && round) {
//       borderRadius = (styles.computedMinWidth ?? 0) / 2;
//     }
//     return styles.copyWith(
//       borderRadius: borderRadius,
//       overflow: borderRadius > 0
//           ? DSViewStylesOverflow.hidden
//           : DSViewStylesOverflow.visible,
//     );
//   }
// }
