// import 'package:flutter/material.dart';
// import 'package:weclubbing_design/widgets/tab_bar/tab_bar_theme.dart';
//
// ///
// class DSTabBarItem extends Tab {
//   /// 构造
//   const DSTabBarItem({
//     Key? key,
//     String? text,
//     this.textStyle,
//     IconData? icon,
//     this.iconWidget,
//     Widget? child,
//   })  : _text = text,
//         _child = child,
//         super(
//           key: key,
//           text: text,
//           icon: iconWidget,
//           child: child,
//         );
//
//   /// 文字
//   final String? _text;
//
//   /// 文字样式
//   final TextStyle? textStyle;
//
//   /// 图标组件
//   final Widget? iconWidget;
//
//   /// 自定义
//   final Widget? _child;
//
//   @override
//   Widget build(BuildContext context) {
//     final tabBarTheme = DSTabBarTheme.of(context);
//     if (_child != null) return _child!;
//     return SizedBox(
//       width: 100,
//       child: Column(
//         children: [
//           iconWidget ?? Container(),
//           Text(
//             _text ?? '',
//             style: textStyle ?? TextStyle(fontSize: tabBarTheme.textSize),
//           ),
//         ],
//       ),
//     );
//   }
// }
