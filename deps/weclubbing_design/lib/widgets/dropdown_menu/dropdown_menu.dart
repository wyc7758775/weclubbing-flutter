// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import 'dropdown_menu_option_styles.dart';
//
// import 'dropdown_header.dart';
// import 'dropdown_header_styles.dart';
// import 'dropdown_menu_controller.dart';
// import 'dropdown_menu_popup.dart';
//
// ///下拉菜单组合
// class DSDropdownMenu extends StatefulWidget {
//   ///菜单内容列表
//   List<DSDropdownMenuItem>? itemList;
//
//   ///内容组件
//   Widget? child;
//
//   ///点击选项回调
//   Function(int)? optionClick;
//
//   ///控制类
//   DSDropdownMenuController? controller;
//
//   ///组合样式
//   DSDropdownHeaderStyles? headerStyles;
//
//   /// 菜单展示回调
//   final Function(bool isShow, int index)? dropdownMenuChanging;
//
//   /// 菜单展示完毕
//   final Function(bool isShow, int index)? dropdownMenuChanged;
//
//   /// 选项样式
//   DSDropdownMenuOptionStyles? optionStyles;
//
//   ///构造函数
//   DSDropdownMenu(
//       {Key? key,
//       this.itemList,
//       this.child,
//       this.dropdownMenuChanged,
//       this.dropdownMenuChanging,
//       this.controller,
//       this.headerStyles,
//       this.optionStyles})
//       : super(key: key);
//
//   DSDropdownHeaderStyles get _styles =>
//       headerStyles ?? DSDropdownHeaderStyles();
//
//   @override
//   State<StatefulWidget> createState() => _DSDropdownMenuState();
// }
//
// class _DSDropdownMenuState extends State<DSDropdownMenu> {
//   final GlobalKey _globalKey = GlobalKey();
//
//   DSDropdownMenuController _dropdownMenuController = DSDropdownMenuController();
//
//   int optionSelected = -1;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     if (widget.controller != null) {
//       _dropdownMenuController = widget.controller!;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       key: _globalKey,
//       children: [
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             DSDropdownHeader(
//               items: (widget.itemList ?? []).map<DSDropDownHeaderItem>((item) {
//                 return DSDropDownHeaderItem(item.title);
//               }).toList(),
//               stackKey: _globalKey,
//               controller: _dropdownMenuController,
//               styles: widget._styles,
//             ),
//             Expanded(
//                 child: SingleChildScrollView(child: widget.child ?? DSView()))
//           ],
//         ),
//         DSDropdownMenuPopup(
//             useOverlay: true,
//             controller: _dropdownMenuController,
//             animationMilliseconds: 300,
//             dropdownMenuChanging: widget.dropdownMenuChanging,
//             dropdownMenuChanged: widget.dropdownMenuChanged,
//             optionStyles: widget.optionStyles,
//             menus: (widget.itemList ?? []).map((item) {
//               return DSDropdownMenuPopupBuilder(
//                 dropDownWidget: item.menu,
//                 options: item.options,
//                 optionClick: item.optionClick,
//               );
//             }).toList())
//       ],
//     );
//   }
// }
//
// ///菜单内容
// class DSDropdownMenuItem {
//   /// 标题
//   String title;
//
//   /// 选项列表
//   List<String>? options;
//
//   /// 点击选项回调
//   Function(int)? optionClick;
//
//   /// 展示菜单
//   Widget? menu;
//
//   ///构造
//   DSDropdownMenuItem(
//       {required this.title, this.optionClick, this.options, this.menu});
// }
