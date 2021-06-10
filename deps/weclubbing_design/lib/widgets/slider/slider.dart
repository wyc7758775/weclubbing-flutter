// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import 'slider_styles.dart';
//
// ///滑块
// class DSSlider extends StatefulWidget {
//   ///滑块
//   DSSlider(
//       {Key? key,
//       this.value = 0,
//       this.disabled = true,
//       this.max = 100,
//       this.min = 0,
//       this.step = 0,
//       this.showLabel = false,
//       this.drag,
//       this.change,
//       this.dragStart,
//       this.dragEnd,
//       this.styles})
//       : assert(min < max),
//         super(key: key);
//
//   ///当前进度
//   double value;
//
//   /// 是否禁用
//   bool disabled;
//
//   /// 最大值
//   double max;
//
//   /// 最小值
//   double min;
//
//   /// 步长
//   int step;
//
//   ///是否显示进度
//   bool showLabel;
//
//   ///拖动进度条时触发
//   Function(double? value)? drag;
//
//   ///进度值改变后触发
//   Function(double? value)? change;
//
//   ///开始拖动时触发
//   Function(double? value)? dragStart;
//
//   ///结束拖动时触发
//   Function(double? value)? dragEnd;
//
//   ///自定义主题
//   DSSliderStyles? styles;
//
//   DSSliderStyles get _styles => styles ?? DSSliderStyles();
//
//   @override
//   State<StatefulWidget> createState() => _DSSliderState();
// }
//
// class _DSSliderState extends State<DSSlider> {
//   double width = 0;
//   double height = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(builder: (context, container) {
//       width = widget._styles.getContainerStyles().width ?? container.maxWidth;
//       height = widget._styles.getContainerStyles().height ??
//           widget._styles.getSliderStyles().height!;
//
//       final Color activeColor = widget.disabled
//           ? widget._styles.activeTheme.activeColor!
//           : widget._styles.activeTheme.activeColor!.withOpacity(0.5);
//       final Color inActiveColor = widget.disabled
//           ? widget._styles.activeTheme.inActiveColor!
//           : widget._styles.activeTheme.disableColor;
//
//       final double value =
//           (widget.value - widget.min) / (widget.max - widget.min) * 100;
//
//       double sliderWidth = widget._styles.getSliderStyles().width!;
//       double sliderHeight = widget._styles.getSliderStyles().height!;
//
//       DSViewStyles _sliderStyle = widget._styles.getSliderStyles();
//
//       return GestureDetector(
//         onTapDown: (pos) {
//           _change(pos.localPosition);
//           if (widget.dragStart != null) {
//             widget.dragStart!(widget.value);
//           }
//         },
//         onHorizontalDragEnd: (pos) {
//           if (widget.dragEnd != null) {
//             widget.dragEnd!(widget.value);
//           }
//         },
// //        onTapUp: (pos) {
// //        },
//         onHorizontalDragUpdate: (pos) {
//           _change(pos.localPosition);
//           if (widget.drag != null) {
//             widget.drag!(widget.value);
//           }
//           if (widget.change != null) {
//             widget.change!(widget.value);
//           }
//         },
//         child: Container(
//           width: width,
//           height: height,
//           child: Stack(
//             alignment: AlignmentDirectional.centerStart,
//             children: [
//               Positioned(
//                   left: sliderWidth / 2,
//                   right: sliderWidth / 2,
//                   top: (height - widget._styles.activeTheme.barHeight) / 2,
//                   child: DSView(
//                     styles: DSViewStyles(
//                       borderRadius: widget._styles.activeTheme.barHeight / 2,
//                       backgroundColor: inActiveColor,
//                       width: width - sliderWidth,
//                       height: widget._styles.activeTheme.barHeight,
//                     ),
//                   )),
//               Positioned(
//                   left: sliderWidth / 2,
//                   width: value / 100 * (width - sliderWidth),
//                   top: (height - widget._styles.activeTheme.barHeight) / 2,
//                   child: DSView(
//                     styles: DSViewStyles(
//                       borderRadius: widget._styles.activeTheme.barHeight / 2,
//                       backgroundColor: activeColor,
//                       width: value / 100 * (width - sliderWidth),
//                       height: widget._styles.activeTheme.barHeight,
//                     ),
//                   )),
//               Positioned(
//                   top: (height - sliderHeight) / 2,
//                   left: value / 100 * (width - sliderWidth),
//                   child: DSView(
//                     styles: _sliderStyle,
//                     children: [
//                       if (widget.showLabel)
//                         DSTextView(
//                           text: widget.value.toString(),
//                           styles: widget._styles.getLabelStyles(),
//                         )
//                       else
//                         DSView()
//                     ],
//                   )),
//             ],
//           ),
//         ),
//       );
//     });
//   }
//
//   void _change(Offset localPosition) {
//     if (!widget.disabled) {
//       return;
//     }
//     final double dx = localPosition.dx;
//     double value = dx / width * (widget.max - widget.min);
//
//     if (widget.step != 0) {
//       double cha = value + widget.min - widget.value;
//       if (cha > 0) {
//         if (cha < widget.step / 2) {
//           return;
//         } else {
//           value = widget.value + widget.step;
//         }
//       } else {
//         if (-cha < widget.step / 2) {
//           return;
//         } else {
//           value = widget.value - widget.step;
//         }
//       }
//     }
//
//     widget.value = widget.min + value;
//     widget.value = double.parse(widget.value.toStringAsFixed(2));
//     if (widget.value > widget.max) {
//       widget.value = widget.max;
//     }
//     if (widget.value < widget.min) {
//       widget.value = widget.min;
//     }
//     setState(() {});
//   }
// }
