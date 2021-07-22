// import 'package:flutter/material.dart';
// import 'dropdown_menu_option_styles.dart';
// import '../icon/icon_data.dart';
//
//
//
// ///菜单选项
// class DSDropdownMenuOption extends StatefulWidget {
//   ///构造
//   DSDropdownMenuOption({
//     Key? key,
//     this.title,
//     this.iconData,
//     this.styles,
//     this.checked = false,
//     this.clickBack,
//   }) : super(key: key);
//
//   /// 标题
//   String? title;
//
//   /// 选中图标
//   DSIconData? iconData;
//
//   /// 是否选中
//   bool? checked;
//
//   /// 点击回调
//   Function? clickBack;
//
//   /// 选项样式
//   DSDropdownMenuOptionStyles? styles;
//
//   DSDropdownMenuOptionStyles get _styles =>
//       styles ?? DSDropdownMenuOptionStyles();
//
//   @override
//   _DSDropdownMenuOptionState createState() => _DSDropdownMenuOptionState();
// }
//
// class _DSDropdownMenuOptionState extends State<DSDropdownMenuOption> {
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         if (widget.clickBack != null) {
//           widget.clickBack!();
//         }
//       },
//       child: DSView(
//         styles: widget._styles.getContainerStyles(),
//         children: [
//           DSView(
//             styles: DSViewStyles(flex: 1, marginRight: 10),
//             children: [
//               DSTextView(
//                 text: widget.title,
//                 styles: widget._styles.getLabelStyles(widget.checked ?? false),
//               )
//             ],
//           ),
//           if (widget.checked ?? false)
//             DSIcon(
//               widget.iconData ?? DSIcons.success,
//               size: widget._styles.activeTheme.iconSize,
//               color: widget._styles.activeTheme.iconColor,
//             )
//         ],
//       ),
//     );
//   }
// }
