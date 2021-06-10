// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
//
// import 'dropdown_menu_controller.dart';
//
// import 'dropdown_header_styles.dart';
//
// ///对齐方式
// enum DSDropdownHeaderAlign {
//   ///文字扩展，图标居右
//   expanded,
//
//   ///居中
//   center
// }
//
// ///下拉菜单
// class DSDropdownHeader extends StatefulWidget {
//   ///下拉菜单
//   const DSDropdownHeader({
//     Key? key,
//     required this.items,
//     required this.controller,
//     required this.stackKey,
//     this.styles,
//     this.align = DSDropdownHeaderAlign.center,
//     this.onItemTap,
//   }) : super(key: key);
//
//   ///下拉菜单样式
//   final DSDropdownHeaderStyles? styles;
//
//   ///控制器
//   final DSDropdownMenuController? controller;
//
//   ///选项点击
//   final Function(int)? onItemTap;
//
//   ///菜单项
//   final List<DSDropDownHeaderItem>? items;
//
//   ///外层stack的key，用于计算打开菜单的高度
//   final GlobalKey? stackKey;
//
//   ///选项文字对齐方式
//   final DSDropdownHeaderAlign align;
//
//   DSDropdownHeaderStyles get _styles => styles ?? DSDropdownHeaderStyles();
//
//   @override
//   State<StatefulWidget> createState() {
//     return _DSDropdownHeaderState();
//   }
// }
//
// class _DSDropdownHeaderState extends State<DSDropdownHeader>
//     with SingleTickerProviderStateMixin {
//   ///是否显示菜单
//   bool _isShowDropDownItemWidget = false;
//
//   ///屏幕宽
//   double? _screenWidth;
//
//   ///菜单数量
//   int? _menuCount;
//
//   ///
//   final GlobalKey _keyDropDownHeader = GlobalKey();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     ///监听器里的值改变回调
//     widget.controller!.addListener(_onController);
//   }
//
//   void _onController() {
//     if (mounted) {
//       setState(() {});
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     _screenWidth = MediaQuery.of(context).size.width;
//     _menuCount = (widget.items!).length;
//
//     final gridView = Expanded(
//       child: GridView.count(
//         physics: const NeverScrollableScrollPhysics(),
//         crossAxisCount: _menuCount ?? 0,
//         childAspectRatio: (_screenWidth! / _menuCount!) /
//             widget._styles.getContainerStyles().height!,
//         padding: EdgeInsets.all(0),
//         children: widget.items!.map<Widget>((item) {
//           return _menu(item);
//         }).toList(),
//       ),
//     );
//
//     return DSView(
//         key: _keyDropDownHeader,
//         styles: widget._styles.getContainerStyles(),
//         children: [gridView]);
//   }
//
//   dispose() {
//     super.dispose();
//   }
//
//   Widget _menu(DSDropDownHeaderItem item) {
//     int index = widget.items!.indexOf(item);
//     int menuIndex = widget.controller!.menuIndex;
//     _isShowDropDownItemWidget = index == menuIndex && widget.controller!.isShow;
//
//     return GestureDetector(
//       onTap: () {
//         ///计算高度
//
//         final RenderBox overlay =
//             widget.stackKey!.currentContext!.findRenderObject() as RenderBox;
//
//         final RenderBox dropDownItemRenderBox =
//             _keyDropDownHeader.currentContext!.findRenderObject() as RenderBox;
//
//         final position =
//             dropDownItemRenderBox.localToGlobal(Offset.zero, ancestor: overlay);
//         final size = dropDownItemRenderBox.size;
//
//         widget.controller!.dropDownHeaderHeight = size.height + position.dy;
//         widget.controller!.positionY = position.dy;
//         widget.controller!.headerHeight = overlay.localToGlobal(Offset.zero).dy;
//
//         if (index == menuIndex) {
//           if (widget.controller!.isShow) {
//             widget.controller!.hide();
//           } else {
//             widget.controller!.show(index);
//           }
//         } else {
//           if (widget.controller!.isShow) {
//             widget.controller!.hide(isShowHideAnimation: false);
//           }
//           widget.controller!.show(index);
//         }
//
//         if (widget.onItemTap != null) {
//           widget.onItemTap!(index);
//         }
//
//         setState(() {});
//       },
//       child: DSView(
//         styles: DSViewStyles(
//           alignItems: DSViewStylesAlignItems.center,
//         ),
//         children: [
//           DSView(
//             styles: widget._styles.getItemStyles(widget.align),
//             children: [
//               DSView(
//                 styles: DSViewStyles(
//                     flex: widget.align == DSDropdownHeaderAlign.expanded
//                         ? 1
//                         : null,
//                     justifyContent: DSViewStylesJustifyContent.center),
//                 children: [
//                   DSTextView(
//                     text: item.title,
//                     styles: widget._styles
//                         .getLabelStyles(_isShowDropDownItemWidget),
//                   )
//                 ],
//               ),
//               DSIcon(
//                 _isShowDropDownItemWidget
//                     ? item.iconData ?? DSIcons.arrowUp
//                     : item.iconData ?? DSIcons.arrowDown,
//                 color: _isShowDropDownItemWidget
//                     ? widget._styles.activeTheme.iconSelectedColor
//                     : widget._styles.activeTheme.iconColor,
//                 size: widget._styles.activeTheme.iconSize,
//                 styles: DSViewStyles(
//                     marginLeft: widget.align == DSDropdownHeaderAlign.center
//                         ? widget._styles.activeTheme.spacing
//                         : 0,
//                     marginRight: 10),
//               )
//             ],
//           ),
//           if (index != widget.items!.length - 1)
//             DSView(
//               styles: widget._styles.getDividerStyles(),
//             )
//         ],
//       ),
//     );
//   }
// }
//
// ///菜单展示项
// class DSDropDownHeaderItem {
//   ///标题
//   final String title;
//
//   ///自定义图标
//   final IconData? iconData;
//
//   ///构建
//   DSDropDownHeaderItem(this.title, {this.iconData});
// }
