// import 'package:flutter/material.dart';
//
// import 'package:weclubbing/commons/get_x/get_x.dart';
//
//
//
// /// 按钮
// class DSButton extends StatelessWidget {
//   /// 构造
//   const DSButton({
//     Key? key,
//     this.type = DSButtonType.normal,
//     this.size = DSButtonSize.normal,
//     this.text,
//     this.textWidget,
//     this.color,
//     this.gradientColor,
//     this.icon,
//     this.block = false,
//     this.plain = false,
//     this.square = false,
//     this.round = false,
//     this.disabled = false,
//     this.hairline = false,
//     this.loading = false,
//     this.loadingText,
//     this.loadingTextWidget,
//     this.loadingType = DSLoadingType.spinner,
//     this.loadingSize,
//     this.activeOpacity = 0.4,
//     this.underlayColor,
//     this.onPress,
//     this.onLongPress,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 类型，可选值为 normal primary success warning danger
//   final DSButtonType type;
//
//   /// 尺寸，可选值为 mini small normal large
//   final DSButtonSize size;
//
//   /// 按钮文字
//   final String? text;
//
//   /// 按钮文字组件
//   final Widget? textWidget;
//
//   /// 按钮颜色
//   final Color? color;
//
//   /// 按钮渐变颜色
//   final Gradient? gradientColor;
//
//   /// 左侧图标
//   final Widget? icon;
//
//   /// TODO 左侧图标链接
//   // final String? iconUrl;
//
//   /// 是否为块级元素
//   final bool block;
//
//   /// 是否为朴素按钮
//   final bool plain;
//
//   /// 是否为方形按钮
//   final bool square;
//
//   /// 是否为圆形按钮
//   final bool round;
//
//   /// 是否为禁用按钮
//   final bool disabled;
//
//   /// 是否使用 0.5px 边框
//   final bool hairline;
//
//   /// 是否显示为加载状态
//   final bool loading;
//
//   /// 加载状态提示文字
//   final String? loadingText;
//
//   /// 加载状态提示文字组件
//   final Widget? loadingTextWidget;
//
//   /// 加载状态图标类型
//   final DSLoadingType loadingType;
//
//   /// 加载图标大小
//   final double? loadingSize;
//
//   /// 点击透明度
//   final double activeOpacity;
//
//   /// 点击背景
//   final Color? underlayColor;
//
//   /// 点击后回调
//   final VoidCallback? onPress;
//
//   /// 长按后回调
//   final VoidCallback? onLongPress;
//
//   /// 自定义主题
//   final DSButtonTheme? theme;
//
//   /// 自定义样式
//   final DSButtonStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSButtonStyles get _styles => styles ?? DSButtonStyles(theme: theme);
//
//   /// 点击回调
//   void handlePress() {
//     if (!disabled && !loading && onPress != null && onPress is Function) {
//       onPress!();
//     }
//   }
//
//   /// 长按回调
//   void handleLongPress() {
//     if (!disabled &&
//         !loading &&
//         onLongPress != null &&
//         onLongPress is Function) {
//       onLongPress!();
//     }
//   }
//
//   /// 加载中
//   Widget buildLoading() {
//     return DSView(
//       styles: _styles.getLoadingContentStyles(),
//       children: [
//         DSLoading(
//           type: loadingType,
//           size: _styles.getLoadingSquareSize(size, loadingSize: loadingSize),
//           text: loadingText,
//           textWidget: loadingTextWidget,
//           color: _styles.getFontColor(type, plain: plain, color: color),
//           circularBackgroundColor:
//               _styles.getBackgroundColor(type, color: color),
//           styles: DSLoadingStyles(
//             textViewContainerStyles:
//                 _styles.getLoadingTextViewContainerStyles(size),
//             textViewStyles: _styles.getTextViewStyles(type, size,
//                 plain: plain, color: color),
//           ),
//         ),
//       ],
//     );
//   }
//
//   /// 渲染
//   @override
//   Widget build(BuildContext context) {
//     // 是否可点击
//     final clickable = !disabled && !loading;
//
//     DSViewStyles containerStyles = _styles.getContainerStyles(type, size);
//     if (block) {
//       containerStyles = containerStyles.copyWith(width: double.infinity);
//     }
//     if (round) {
//       containerStyles = containerStyles.copyWith(borderRadius: 999);
//     }
//
//     return Obx(
//       () => DSTouchable(
//         styles: containerStyles,
//         activeOpacity: activeOpacity,
//         underlayColor:
//             underlayColor ?? _styles.getBackgroundColor(type, color: color),
//         onPress: clickable ? handlePress : null,
//         onLongPress: clickable ? handleLongPress : null,
//         child: DSView(
//           styles: _styles.getContentStyles(),
//           children: [
//             if (loading) buildLoading(),
//             if (!loading &&
//                 (icon != null || text != null || textWidget != null))
//               if (icon != null) icon!,
//             if (textWidget != null)
//               textWidget!
//             else
//               DSTextView(
//                   text: text, styles: _styles.getTextViewStyles(type, size)),
//           ],
//         ),
//       ),
//     );
//   }
// }
