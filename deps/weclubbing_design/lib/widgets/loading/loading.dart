// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
//
//
//
// /// 加载图标
// class DSLoading extends StatelessWidget {
//   /// 构造
//   const DSLoading({
//     Key? key,
//     this.type = DSLoadingType.spinner,
//     this.value,
//     this.size,
//     this.color,
//     this.circularBackgroundColor,
//     this.text,
//     this.textWidget,
//     this.vertical = false,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 加载图标类型
//   final DSLoadingType type;
//
//   /// 进度(0-1)
//   final double? value;
//
//   /// 加载大小
//   final double? size;
//
//   /// 加载颜色
//   final Color? color;
//
//   /// circular 加载背景颜色
//   final Color? circularBackgroundColor;
//
//   /// 加载描述
//   final String? text;
//
//   /// 加载描述组件
//   final Widget? textWidget;
//
//   /// 加载条排列方式
//   final bool vertical;
//
//   /// 自定义主题
//   final DSLoadingTheme? theme;
//
//   /// 自定义样式
//   final DSLoadingStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSLoadingStyles get _styles => styles ?? DSLoadingStyles(theme: theme);
//
//   @override
//   Widget build(BuildContext context) {
//     final loadingSize = size ?? _styles.activeTheme.loadingSize;
//     final loadingColor = color ?? _styles.activeTheme.loadingColor;
//     final loadingCircularBackgroundColor = circularBackgroundColor ??
//         _styles.activeTheme.loadingCircularBackgroundColor;
//     return DSView(
//       styles: _styles.getContainerStyles(size: size),
//       children: [
//         if (type == DSLoadingType.circular)
//           DSLoadingCircular(
//             size: loadingSize,
//             valueColor: loadingColor,
//             backgroundColor: loadingCircularBackgroundColor,
//           )
//         else
//           DSLoadingSpinner(
//             size: loadingSize / 3,
//             valueColor: loadingColor,
//           ),
//         if (textWidget != null)
//           textWidget!
//         else if (text != null)
//           DSView(
//             styles: _styles.getTextViewContainerStyles(),
//             children: [
//               DSTextView(
//                 text: text,
//                 styles: _styles.getTextViewStyles(),
//               ),
//             ],
//           ),
//       ],
//     );
//   }
// }
