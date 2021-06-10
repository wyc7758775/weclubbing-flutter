// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:weclubbing/commons/controllers/theme_controller.dart';
// import 'package:weclubbing/commons/theme/theme_components.dart';
//
//
// import 'package:get/get.dart' as getx;
//
//
// import 'checkbox_styles.dart';
//
// ///复选框形状
// enum DSCheckboxShape {
//   ///圆形
//   circle,
//
//   ///方形
//   square,
// }
//
// ///复选框方向
// enum DSCheckboxDirection {
//   /// 文字在左
//   left,
//
//   /// 文字在右
//   right,
// }
//
// ///复选框
// class DSCheckbox extends StatefulWidget {
//   ///复选框
//   DSCheckbox(
//       {Key? key,
//       this.styles,
//       this.onPress,
//       this.text,
//       this.check = false,
//       this.disable = true,
//       this.labelDisabled = true,
//       this.onChange,
//       this.checkedIcon,
//       this.normalIcon,
//       this.checkboxDirection = DSCheckboxDirection.left,
//       this.shape = DSCheckboxShape.circle})
//       : super(key: key);
//
//   /// 样式
//   final DSCheckboxStyles? styles;
//
//   /// 点击后回调
//   final VoidCallback? onPress;
//
//   /// 复选框文字
//   final String? text;
//
//   /// 是否可用
//   final bool? disable;
//
//   /// 文字是否可点击
//   final bool? labelDisabled;
//
//   /// 是否选中
//   bool? check;
//
//   /// 选中回调
//   Function(bool?)? onChange;
//
//   ///选中图标
//   DSIcon? checkedIcon;
//
//   ///未选中图标
//   DSIcon? normalIcon;
//
//   ///图标形状 ，圆形，方形
//   DSCheckboxShape? shape;
//
//   ///文字方向
//   DSCheckboxDirection? checkboxDirection;
//
//   DSCheckboxStyles get _styles => styles ?? DSCheckboxStyles();
//
//   @override
//   State<StatefulWidget> createState() {
//     return DSCheckBoxState();
//   }
// }
//
// ///复选框State
// class DSCheckBoxState extends State<DSCheckbox> {
//   @override
//   Widget build(BuildContext context) {
//     DSIcon? icon;
//
//     List<Widget> children = [];
//
//     if (widget.check ?? false) {
//       icon = widget.checkedIcon ??
//           DSIcon(
//             widget.shape == DSCheckboxShape.circle
//                 ? DSIcons.checked
//                 : DSIcons.success,
//             size: widget._styles.activeTheme.iconSize,
//             color: (widget.disable ?? true)
//                 ? widget._styles.activeTheme.checkedColor
//                 : widget._styles.activeTheme.disableColor,
//           );
//     } else {
//       icon = widget.normalIcon ??
//           DSIcon(
//             widget.shape == DSCheckboxShape.circle
//                 ? DSIcons.circle
//                 : DSIcons.cross,
//             size: widget._styles.activeTheme.iconSize,
//             color: (widget.disable ?? true)
//                 ? widget._styles.activeTheme.normalColor
//                 : widget._styles.activeTheme.disableColor,
//           );
//     }
//
//     children.add(icon);
//     children.add(DSTouchable(
//       onPress: () {
//         if (widget.labelDisabled ?? true) {
//           _click();
//         }
//       },
//       child: DSView(
//         styles: DSViewStyles(
//           marginLeft: widget.checkboxDirection == DSCheckboxDirection.left
//               ? widget._styles.activeTheme.spacing
//               : 0,
//           marginRight: widget.checkboxDirection == DSCheckboxDirection.right
//               ? widget._styles.activeTheme.spacing
//               : 0,
//         ),
//         children: [
//           DSTextView(
//             text: widget.text,
//             styles: widget._styles.getLabelStyles(widget.disable!),
//           )
//         ],
//       ),
//     ));
//
//     if ((widget.checkboxDirection ?? DSCheckboxDirection.left) ==
//         DSCheckboxDirection.right) {
//       var temp = children[0];
//       children[0] = children[1];
//       children[1] = temp;
//     }
//
//     return DSTouchable(
//       onPress: _click,
//       child: DSView(
//         styles: widget._styles.getContainerStyles(),
//         children: children,
//       ),
//     );
//   }
//
//   void _click() {
//     if (!(widget.disable ?? true)) {
//       return;
//     }
//     widget.check = !(widget.check ?? false);
//     if (widget.onChange != null) {
//       widget.onChange!(widget.check);
//     }
//     setState(() {});
//   }
// }
