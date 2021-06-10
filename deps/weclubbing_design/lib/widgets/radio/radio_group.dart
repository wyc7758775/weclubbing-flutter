// import 'package:flutter/material.dart';
// import 'radio_group_styles.dart';
// import 'radio_styles.dart';
// import 'radio_theme.dart';
// import '../view/view_styles_types.dart';
//
//
// import 'radio.dart';
//
// ///复选框组方向
// enum DSRadioGroupDirection {
//   ///横向
//   horizontal,
//
//   ///纵向
//   vertical,
// }
//
// ///复选框组
// class DSRadioGroup extends StatefulWidget {
//   ///复选框组
//   DSRadioGroup({
//     Key? key,
//     this.styles,
//     this.checkedIcon,
//     this.normalIcon,
//     this.direction = DSRadioGroupDirection.vertical,
//     this.disabled = true,
//     this.labelDisabled = true,
//     this.optionList,
//     this.onChange,
//     this.colNum = 1,
//     this.shape = DSRadioShape.circle,
//     this.radioDirection = DSRadioDirection.left,
//   })  : assert(optionList != null),
//         assert(optionList is List<String>),
//         assert((optionList ?? []).length > 0),
//         super(key: key);
//
//   ///选中图标
//   DSIcon? checkedIcon;
//
//   ///未选中图标
//   DSIcon? normalIcon;
//
//   ///单选框方向
//   DSRadioGroupDirection direction;
//
//   ///是否可用
//   bool? disabled;
//
//   /// 文字是否可点击
//   final bool? labelDisabled;
//
//   ///选项文字
//   List<String>? optionList;
//
//   ///复选框选中状态改变回调
//   Function(bool?)? onChange;
//
//   ///每行显示数量
//   int? colNum;
//
//   ///图标形状 ，圆形，方形
//   DSRadioShape? shape;
//
//   ///文字方向
//   DSRadioDirection? radioDirection;
//
//   ///外部样式
//   DSRadioGroupStyles? styles;
//
//   DSRadioGroupStyles get _styles => styles ?? DSRadioGroupStyles();
//
//   @override
//   State<StatefulWidget> createState() {
//     return DSRadioGroupState();
//   }
// }
//
// ///复选框组State
// class DSRadioGroupState extends State<DSRadioGroup> {
//   ///选中索引
//   int _select = -1;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     List<Widget> list = [];
//     List<Widget> rowList = [];
//     for (var i = 0; i < (widget.optionList ?? []).length; i++) {
//       final String item = (widget.optionList ?? [])[i];
//       final double marginRight = widget._styles.activeTheme.optionSpacing!;
//       final double marginBottom = widget._styles.activeTheme.optionSpacing!;
//       list.add(DSView(
//         styles: DSViewStyles(
//             marginRight: marginRight,
//             marginBottom: marginBottom,
//             flexDirection: DSViewStylesFlexDirection.row,
//             justifyContentSize: DSViewStylesJustifyContentSize.min),
//         children: [
//           DSRadio(
//             text: item,
//             disable: widget.disabled,
//             labelDisable: widget.labelDisabled,
//             checked: i == _select,
//             checkedIcon: widget.checkedIcon,
//             normalIcon: widget.normalIcon,
//             shape: widget.shape,
//             radioDirection: widget.radioDirection,
//             styles: DSRadioStyles(
//                 theme: DSRadioTheme(
//               checkedColor: widget._styles.activeTheme.checkedColor,
//               normalColor: widget._styles.activeTheme.normalColor,
//               labelColor: widget._styles.activeTheme.labelColor,
//               iconSize: widget._styles.activeTheme.iconSize,
//               disableColor: widget._styles.activeTheme.disableColor,
//               spacing: widget._styles.activeTheme.spacing,
//               labelSize: widget._styles.activeTheme.labelSize,
//             )),
//             onChange: (checked) {
//               _select = i;
//               setState(() {});
//             },
//           )
//         ],
//       ));
//
//       if (widget.colNum != 1 && i == ((widget.colNum ?? 0) - 1)) {
//         rowList.add(DSView(
//           styles: widget._styles.getOptionStyles(),
//           children: list,
//         ));
//         list = [];
//       }
//     }
//
//     if (list.length > 0 && widget.colNum != 1) {
//       rowList.add(DSView(
//         styles: widget._styles.getOptionStyles(),
//         children: list,
//       ));
//     }
//
//     return DSView(
//       styles: widget._styles
//           .getContainerStyles(widget.direction, widget.colNum ?? 0),
//       children: widget.colNum == 1 ? list : rowList,
//     );
//   }
// }
