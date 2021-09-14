// import 'package:flutter/material.dart';
// import 'package:weclubbing_design/widgets/tab_view/tab_view_theme.dart';
//
// ///
// class DSTabViewItem extends Tab {
//   /// 构造
//   const DSTabViewItem({
//     Key? key,
//     this.text,
//     this.widget,
//     this.iconWidget,
//     this.textStyle,
//   }) : super(
//           key: key,
//           text: text,
//           icon: iconWidget,
//           child: widget,
//         );
//
//   /// 文字
//   final String? text;
//
//   ///文字样式
//   final TextStyle? textStyle;
//
//   /// 自定义组件
//   final Widget? widget;
//
//   /// 图标组件
//   final Widget? iconWidget;
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
//       renderContent(context),
//     ]);
//   }
//
//   ///内容
//   Widget renderContent(BuildContext context) {
//     final tabViewTheme = DSTabViewTheme.of(context);
//     if (widget != null) {
//       return widget!;
//     } else if (iconWidget != null) {
//       return iconWidget!;
//     } else {
//       return Text(
//         text!,
//         style: textStyle ??
//             TextStyle(
//                 color: tabViewTheme.itemColor, fontSize: tabViewTheme.itemSize),
//         textAlign: TextAlign.center,
//       );
//     }
//   }
// }
