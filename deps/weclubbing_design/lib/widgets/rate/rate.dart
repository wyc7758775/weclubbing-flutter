// import 'package:flutter/material.dart';
//
// import '../icon/icon.dart';
// import '../icon/icons.dart';
// import 'rate_style.dart';
//
// ///评分
// class DSRate extends StatefulWidget {
//   ///评分
//   DSRate(
//       {Key? key,
//       this.max = 5,
//       this.rate = 0,
//       this.selectedImage,
//       this.unSelectedImage,
//       this.disable = true,
//       this.readOnly = false,
//       this.allowHalf = false,
//       this.styles,
//       this.onChange})
//       : assert(rate <= max),
//         super(key: key);
//
//   ///最大数量
//   int max;
//
//   /// 分数
//   double rate;
//
//   ///选中图标
//   Widget? selectedImage;
//
//   ///未选中图标
//   Widget? unSelectedImage;
//
//   ///禁用
//   bool disable;
//
//   ///只读
//   bool readOnly;
//
//   ///是否半星
//   bool allowHalf;
//
//   ///样式
//   DSRateStyles? styles;
//
//   ///监听分数改变
//   Function(double?)? onChange;
//
//   DSRateStyles get _styles => styles ?? DSRateStyles();
//
//   @override
//   _DSRateState createState() => _DSRateState();
// }
//
// class _DSRateState extends State<DSRate> {
//   DSViewStyles get _rowStyle => DSViewStyles(
//       display: DSViewStylesDisplay.flex,
//       flexWrap: DSViewStylesFlexWrap.wrap,
//       justifyContentSize: DSViewStylesJustifyContentSize.min,
//       flexDirection: DSViewStylesFlexDirection.row);
//
//   double totalLength = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     totalLength = widget._styles.activeTheme.size! * widget.max +
//         widget._styles.activeTheme.spacing! * (widget.max - 1);
//     return GestureDetector(
//       onHorizontalDragUpdate: _startDrag,
//       child: DSView(
//         styles: widget._styles.getContainerStyles(),
//         children: [
//           DSView(
//             styles: _rowStyle,
//             children: getUnselectImage(),
//           ),
//           DSView(
//             styles: _rowStyle,
//             children: getSelectImage(),
//           )
//         ],
//       ),
//     );
//   }
//
//   List<Widget> getUnselectImage() {
//     final Widget unSelectImage = widget.unSelectedImage ??
//         DSIcon(
//           DSIcons.starO,
//           size: widget._styles.activeTheme.size,
//           color: widget.disable
//               ? widget._styles.activeTheme.unSelectedColor
//               : widget._styles.activeTheme.disableColor,
//         );
//     final List<Widget> unSelectList = [];
//     for (var index = 0; index < widget.max; index++) {
//       unSelectList.add(GestureDetector(
//         onTapDown: (pos) {
//           changeRate(index, pos.localPosition);
//         },
//         child: DSView(
//           styles: widget._styles.getStartStyles(),
//           children: [unSelectImage],
//         ),
//       ));
//     }
//     return unSelectList;
//   }
//
//   List<Widget> getSelectImage() {
//     int solidCount = widget.rate.floor();
//     double surplusCount = widget.rate - solidCount;
//
//     final Widget selectedImage = widget.selectedImage ??
//         DSIcon(
//           DSIcons.star,
//           size: widget._styles.activeTheme.size,
//           color: widget.disable
//               ? widget._styles.activeTheme.selectedColor
//               : widget._styles.activeTheme.selectedColor!.withOpacity(0.5),
//         );
//
//     final List<Widget> selectedList = [];
//     for (int i = 0; i < solidCount; i++) {
//       selectedList.add(GestureDetector(
//         onTapDown: (pos) {
//           changeRate(i, pos.localPosition);
//         },
//         child: DSView(
//           styles: widget._styles.getStartStyles(),
//           children: [selectedImage],
//         ),
//       ));
//     }
//
//     if (surplusCount > 0) {
//       final Widget surplusStar = GestureDetector(
//         onTap: () {},
//         onTapDown: (pos) {
//           changeRate(widget.rate.floor(), pos.localPosition);
//         },
//         child: DSView(
//             styles: DSViewStyles(
//                 justifyContentSize: DSViewStylesJustifyContentSize.min),
//             children: [
//               ClipRect(
//                 clipper: MyRectClipper(
//                     width: surplusCount * widget._styles.activeTheme.size!),
//                 child: DSView(
//                   styles: widget._styles.getStartStyles(),
//                   children: [selectedImage],
//                 ),
//               )
//             ]),
//       );
//
//       selectedList.add(surplusStar);
//     }
//     return selectedList;
//   }
//
//   void changeRate(int index, Offset loc) {
//     if (!widget.disable || widget.readOnly) {
//       return;
//     }
//     double count = 1;
//     if (widget.allowHalf) {
//       if (loc.dx < widget._styles.activeTheme.size! / 2) {
//         count = 0.5;
//       } else {
//         count = 1;
//       }
//     }
//     widget.rate = double.parse((index + count).toString());
//     if (widget.onChange != null) {
//       widget.onChange!(widget.rate);
//     }
//     setState(() {});
//   }
//
//   void _startDrag(DragUpdateDetails pos) {
//     if (!widget.disable || widget.readOnly) {
//       return;
//     }
//     if (pos.localPosition.dx > totalLength) {
//       return;
//     }
//     widget.rate = pos.localPosition.dx / totalLength * widget.max;
//     if (widget.allowHalf) {
//       widget.rate = widget.rate.floor() +
//           ((widget.rate - widget.rate.floor() > 0.5) ? 1 : 0.5);
//     } else {
//       widget.rate = widget.rate.floor() + 1;
//     }
//     if (widget.onChange != null) {
//       widget.onChange!(widget.rate);
//     }
//     setState(() {});
//   }
// }
//
// ///裁剪
// class MyRectClipper extends CustomClipper<Rect> {
//   final double width;
//
//   ///裁剪
//   MyRectClipper({this.width = 0});
//
//   @override
//   Rect getClip(Size size) {
//     return Rect.fromLTRB(0, 0, width, size.height);
//   }
//
//   @override
//   bool shouldReclip(MyRectClipper oldClipper) {
//     return width != oldClipper.width;
//   }
// }
