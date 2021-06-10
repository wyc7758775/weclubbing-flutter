// import 'package:flutter/cupertino.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
//
// import 'package:styled_widget/styled_widget.dart';
//
//
//
// /// 加载圆圈
// class DSLoadingSpinner extends StatelessWidget {
//   /// 初始化
//   const DSLoadingSpinner({
//     Key? key,
//     this.value,
//     this.size = 10,
//     this.valueColor,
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
//   /// 渲染
//   @override
//   Widget build(BuildContext context) {
//     return DSActivityIndicator(
//       radius: size,
//       progress: value ?? 1.0,
//       color: valueColor,
//     ).constrained(width: size, height: size);
//   }
// }
