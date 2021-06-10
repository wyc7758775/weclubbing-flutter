//
// import '../helpers/extend_theme.dart';
//
// /// 密码输入框样式
// class DSPasswordInputStyles extends ExtendTheme<DSPasswordInputTheme> {
//   /// 构造
//   DSPasswordInputStyles({
//     this.theme,
//     this.containerStyles,
//     this.textStyles,
//   });
//
//   /// 自定义主题
//   DSPasswordInputTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 文本样式
//   final DSTextViewStyles? textStyles;
//
//   /// 当前组件主题(Null safety)
//   DSPasswordInputTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         height: activeTheme.passwordInputCursorHeight,
//       ).merge(containerStyles);
//
//   /// 文本样式
//   DSTextViewStyles getTextStyles() => DSTextViewStyles(
//         fontSize: activeTheme.passwordInputFontSize,
//         color: activeTheme.passwordInputFontColor,
//       ).merge(textStyles);
// }
