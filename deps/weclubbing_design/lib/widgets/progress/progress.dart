// import 'package:flutter/material.dart';
//
//
//
// /// 进度条
// class DSProgress extends StatefulWidget {
//   /// 进度条
//   DSProgress({
//     Key? key,
//     this.value = 0,
//     this.inActive = true,
//     this.showLabel = false,
//     this.styles,
//     this.text,
//   }) : super(key: key);
//
//   /// 显示文字
//   String? text;
//
//   /// 当前进度
//   double value;
//
//   /// 是否禁用
//   bool inActive;
//
//   /// 是否显示进度
//   bool showLabel;
//
//   /// 进度条样式
//   DSProgressStyles? styles;
//
//   DSProgressStyles get _styles => styles ?? DSProgressStyles();
//
//   @override
//   _DSProgressState createState() => _DSProgressState();
// }
//
// class _DSProgressState extends State<DSProgress> {
//   double width = 0;
//   double height = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(builder: (context, container) {
//       width = container.maxWidth;
//
//       final double value = widget.value / 100;
//
//       double sliderWidth = 60;
//       double sliderHeight = 30;
//
//       double barHeight = 10;
//
//       if (sliderHeight > barHeight) {
//         height = sliderHeight;
//       } else {
//         height = barHeight;
//       }
//
//       return Container(
//         width: width,
//         height: height,
//         child: Stack(
//           alignment: AlignmentDirectional.center,
//           children: [
//             Positioned(
//               left: 0,
//               right: 0,
//               child: DSView(
//                 styles: widget._styles.getTrackStyles(),
//               ),
//             ),
//             Positioned(
//               left: 0,
//               child: DSView(
//                 styles: widget._styles.getProgressStyles(
//                     widget.inActive, value * (width - sliderWidth)),
//               ),
//             ),
//             Positioned(
//               left: value * (width - sliderWidth),
//               child: DSView(
//                 styles: widget._styles.getLabelContainerStyles(widget.inActive),
//                 children: [
//                   DSTextView(
//                     styles: widget._styles.getLabelStyles(),
//                     text: widget.text ?? "${widget.value}%",
//                   )
//                 ],
//               ),
//             ),
//           ],
//         ),
//       );
//     });
//   }
// }
