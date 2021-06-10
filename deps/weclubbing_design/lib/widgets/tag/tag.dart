// import 'package:flutter/material.dart';
//
//
//
// /// 标签
// class DSTag extends StatelessWidget {
//   /// 构造
//   const DSTag({
//     Key? key,
//     this.type = DSTagType.normal,
//     this.size = DSTagSize.normal,
//     this.color,
//     this.show = true,
//     this.plain = false,
//     this.round = false,
//     this.mark = false,
//     this.textColor,
//     required this.text,
//     this.closeable = false,
//     this.onPress,
//     this.onClose,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 类型，可选值为 normal primary success danger warning
//   final DSTagType type;
//
//   /// 大小, 可选值为 normal large medium
//   final DSTagSize size;
//
//   /// 标签颜色
//   final Color? color;
//
//   /// 是否展示标签
//   final bool show;
//
//   /// 是否为空心样式
//   final bool plain;
//
//   /// 是否为圆角样式
//   final bool round;
//
//   /// 是否为标记样式
//   final bool mark;
//
//   /// 文本颜色
//   final Color? textColor;
//
//   /// 文本
//   final String text;
//
//   /// 是否为可关闭标签
//   final bool closeable;
//
//   /// 点击时触发
//   final VoidCallback? onPress;
//
//   /// 关闭标签时触发Î
//   final VoidCallback? onClose;
//
//   /// 自定义主题
//   final DSTagTheme? theme;
//
//   /// 自定义样式
//   final DSTagStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSTagStyles get _styles => styles ?? DSTagStyles(theme: theme);
//
//   @override
//   Widget build(BuildContext context) {
//     if (!show) {
//       return Container();
//     }
//
//     DSViewStyles containerStyles =
//         _styles.getContainerStyles(type: type, size: size);
//     DSTextViewStyles textStyles = _styles.getTextStyles(size: size);
//
//     if (color != null) {
//       containerStyles = containerStyles.copyWith(
//         backgroundColor: color,
//       );
//     }
//
//     if (textColor != null) {
//       textStyles = textStyles.copyWith(color: textColor);
//     }
//
//     if (mark) {
//       containerStyles = containerStyles.copyWith(
//         borderTopLeftRadius: containerStyles.borderRadius,
//         borderBottomLeftRadius: containerStyles.borderRadius,
//         borderTopRightRadius: _styles.activeTheme.tagRoundBorderRadius,
//         borderBottomRightRadius: _styles.activeTheme.tagRoundBorderRadius,
//       );
//     }
//
//     if (round) {
//       containerStyles = containerStyles.copyWith(
//         borderRadius: _styles.activeTheme.tagRoundBorderRadius,
//       );
//     }
//
//     if (plain) {
//       textStyles = textStyles.copyWith(color: containerStyles.backgroundColor);
//       containerStyles = containerStyles.copyWith(
//         backgroundColor: Colors.transparent,
//         borderColor: containerStyles.backgroundColor,
//         borderWidth: _styles.themeConfig.base.borderWidthHairline,
//       );
//     }
//
//     return DSTouchable(
//       activeOpacity: 1,
//       underlayColor: containerStyles.backgroundColor,
//       onPress: onPress,
//       styles: containerStyles,
//       children: [
//         DSTextView(
//           text: text,
//           styles: textStyles,
//         ),
//         if (closeable)
//           DSIcon(
//             DSIcons.cross,
//             color: textStyles.color,
//             size: textStyles.fontSize,
//             onPress: onClose,
//           ),
//       ],
//     );
//   }
// }
