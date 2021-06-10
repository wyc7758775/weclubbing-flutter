// import 'package:flutter/material.dart';
//
//
// import 'swipe_cell_nested_action.dart';
// import 'swipe_cell_types.dart';
//
// /// 滑动单元格按钮
// class DSSwipeCellAction {
//   /// 构造
//   const DSSwipeCellAction({
//     this.text,
//     this.textWidget,
//     this.icon,
//     this.iconWidget,
//     this.paddingToBoundary = 16,
//     this.closeOnTap = true,
//     this.forceAlignmentToBoundary = false,
//     this.widthSpace = 80,
//     this.nestedAction,
//     required this.onPress,
//     this.containerStyles,
//     this.contentStyles,
//     this.textStyles,
//     this.child,
//   });
//
//   /// 标题
//   final String? text;
//
//   /// 标题组件
//   final String? textWidget;
//
//   /// 图标
//   final IconData? icon;
//
//   /// 图标组件
//   final Widget? iconWidget;
//
//   /// 点击这个按钮的时候，是否关闭actions 默认为true
//   final bool closeOnTap;
//
//   /// 标题内容与action button左/右边界的距离，方便自定义，默认为16
//   final double paddingToBoundary;
//
//   /// When you have just one button,if it is on leading/trailing,set this param to true will
//   /// make the content inside button [Alignment.centerRight] / [Alignment.centerLeft]
//   final bool forceAlignmentToBoundary;
//
//   /// 当处于打开状态下这个按钮所占的宽度
//   final double widthSpace;
//
//   /// 嵌套按钮
//   final DSSwipeCellNestedAction? nestedAction;
//
//   /// 点击事件回调
//   final Function(DSSwipeCellActionHandler) onPress;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 内层样式
//   final DSViewStyles? contentStyles;
//
//   /// 文字样式
//   final DSTextViewStyles? textStyles;
//
//   /// 子项
//   final Widget? child;
// }
