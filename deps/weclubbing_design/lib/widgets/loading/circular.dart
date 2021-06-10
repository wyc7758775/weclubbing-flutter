// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
//
// import 'package:styled_widget/styled_widget.dart';
//
// /// 加载圆圈
// class DSLoadingCircular extends StatelessWidget {
//   /// 初始化
//   const DSLoadingCircular({
//     Key? key,
//     this.value,
//     this.size = 24,
//     this.valueColor,
//     this.backgroundColor,
//     this.strokeWidth,
//   }) : super(key: key);
//
//   /// 进度(0-1)
//   final double? value;
//
//   /// 大小
//   final double size;
//
//   /// 转动圆圈颜色
//   final Color? valueColor;
//
//   /// 圆圈背景颜色
//   final Color? backgroundColor;
//
//   /// 圆圈宽度
//   final double? strokeWidth;
//
//   /// 渲染
//   @override
//   Widget build(BuildContext context) {
//     return CircularProgressIndicator(
//       value: value,
//       valueColor: AlwaysStoppedAnimation(valueColor),
//       backgroundColor: backgroundColor,
//       strokeWidth: strokeWidth ?? 2.0,
//     ).constrained(width: size, height: size);
//   }
// }
