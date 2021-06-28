// import 'package:flutter/material.dart';
//
// /// 方向
// enum CheckBoxDirection {
//   /// 左边
//   left,
//
//   /// 右边
//   right,
// }
//
// class DSCheckBox extends StatefulWidget {
//   ///
//   DSCheckBox({
//     Key? key,
//     this.title,
//     this.subTitle,
//     this.direction = CheckBoxDirection.left,
//     this.padding,
//     this.value = false,
//     required this.onChanged,
//     this.mainAxisSize = MainAxisSize.max,
//     this.isDisable = false,
//     this.activeView,
//     this.disableView,
//     this.unActiveView,
//   }) : super(key: key);
//
//   /// 标题
//   Widget? title;
//
//   /// 副标题
//   String? subTitle;
//
//   /// 图标方向
//   CheckBoxDirection? direction;
//
//   /// 边距
//   EdgeInsetsGeometry? padding;
//
//   /// 值
//   bool value;
//
//   /// 点击事件
//   Function(bool?) onChanged;
//
//   /// 主轴应占用多少空间
//   MainAxisSize? mainAxisSize;
//
//   /// 是否禁用
//   bool? isDisable;
//
//   /// 启用icon
//   Widget? activeView;
//
//   /// 未启用icon
//   Widget? unActiveView;
//
//   /// 禁用icon
//   Widget? disableView;
//
//   @override
//   _DSCheckBoxState createState() => _DSCheckBoxState();
// }
//
// class _DSCheckBoxState extends State<DSCheckBox> {
//   ///
//   Widget point() {
//     if (widget.isDisable!) {
//       return widget.disableView ??
//           const Icon(
//             Icons.check_circle_sharp,
//             color: Color(0xFFDADEE2),
//           );
//     }
//
//     return AnimatedSwitcher(
//       duration: const Duration(milliseconds: 300),
//       child: Container(
//         key: UniqueKey(),
//         child: widget.value
//             ? widget.activeView ??
//                 const Icon(
//                   Icons.check_circle_sharp,
//                   color: Color(0xFF2E6DFF),
//                 )
//             : widget.unActiveView ??
//                 const Icon(
//                   Icons.radio_button_unchecked,
//                   color: Colors.grey,
//                 ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         if (!widget.isDisable!) {
//           widget.value = !widget.value;
//           widget.onChanged(widget.value);
//           setState(() {});
//         }
//       },
//       child: Padding(
//         padding: widget.padding ??
//             const EdgeInsets.symmetric(
//               vertical: 14,
//               horizontal: 12,
//             ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           textDirection: widget.direction == CheckBoxDirection.left
//               ? TextDirection.ltr
//               : TextDirection.rtl,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             point(),
//             if (widget.mainAxisSize == MainAxisSize.min)
//               Flexible(
//                 child: Padding(
//                   padding: EdgeInsets.only(
//                     left: widget.direction == CheckBoxDirection.left ? 8 : 0,
//                     right: widget.direction == CheckBoxDirection.right ? 8 : 0,
//                   ),
//                   child: widget.title,
//                 ),
//               )
//             else
//               Expanded(
//                 child: Padding(
//                   padding: EdgeInsets.only(
//                     left: widget.direction == CheckBoxDirection.left ? 8 : 0,
//                     right: widget.direction == CheckBoxDirection.right ? 8 : 0,
//                   ),
//                   child: widget.title,
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
