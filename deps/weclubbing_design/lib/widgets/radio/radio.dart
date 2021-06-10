// import 'package:flutter/material.dart';
// import 'radio_styles.dart';
//
//
//
// ///复选框形状
// enum DSRadioShape {
//   ///圆形
//   circle,
//
//   ///方形
//   square,
// }
//
// ///复选框方向
// enum DSRadioDirection {
//   /// 文字在左
//   left,
//
//   /// 文字在右
//   right,
// }
//
// ///单选框
// class DSRadio extends StatefulWidget {
//   ///单选框
//   DSRadio({
//     Key? key,
//     this.styles,
//     this.onPress,
//     this.text,
//     this.disable = true,
//     this.labelDisable,
//     this.checked,
//     this.onChange,
//     this.checkedIcon,
//     this.normalIcon,
//     this.shape,
//     this.radioDirection = DSRadioDirection.left,
//   }) : super(key: key);
//
//   /// 样式
//   final DSRadioStyles? styles;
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
//   final bool? labelDisable;
//
//   /// 是否选中
//   bool? checked;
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
//   DSRadioShape? shape;
//
//   ///文字方向
//   DSRadioDirection? radioDirection;
//
//   DSRadioStyles get _styles => styles ?? DSRadioStyles();
//
//   @override
//   State<StatefulWidget> createState() {
//     return DSRadioState();
//   }
// }
//
// ///单选框state
// class DSRadioState extends State<DSRadio> {
//   @override
//   Widget build(BuildContext context) {
//     DSIcon? icon;
//
//     List<Widget> children = [];
//
//     if (widget.checked ?? false) {
//       icon = widget.checkedIcon ??
//           DSIcon(
//             widget.shape == DSRadioShape.circle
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
//             widget.shape == DSRadioShape.circle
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
//         if (widget.labelDisable ?? true) {
//           _click();
//         }
//       },
//       child: DSView(
//         styles: DSViewStyles(
//           marginLeft: widget.radioDirection == DSRadioDirection.left
//               ? widget._styles.activeTheme.spacing
//               : 0,
//           marginRight: widget.radioDirection == DSRadioDirection.right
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
//     if ((widget.radioDirection ?? DSRadioDirection.left) ==
//         DSRadioDirection.right) {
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
//     widget.checked = true;
//     if (widget.onChange != null) {
//       widget.onChange!(widget.checked);
//     }
//     setState(() {});
//   }
// }
