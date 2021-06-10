// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart' as getx;
// import 'dropdown_menu_controller.dart';
// import 'dropdown_menu_option_styles.dart';
//
// import 'dropdown_menu_option.dart';
//
// ///菜单构造类
// class DSDropdownMenuPopupBuilder {
//   ///展示组件
//   final Widget? dropDownWidget;
//
//   ///菜单选项列表
//   final List<String>? options;
//
//   ///点击选项回调
//   final Function(int)? optionClick;
//
//   ///选中索引
//   int optionSelected = -1;
//
//   ///构造类
//   DSDropdownMenuPopupBuilder(
//       {this.dropDownWidget, this.options, this.optionClick});
// }
//
// ///dropdownMenu
// class DSDropdownMenuPopup extends StatefulWidget {
//   /// 控制类
//   final DSDropdownMenuController? controller;
//
//   /// 展示组件数组
//   final List<DSDropdownMenuPopupBuilder>? menus;
//
//   /// 动画执行时间
//   final int animationMilliseconds;
//
//   /// 菜单展示回调
//   final Function(bool isShow, int index)? dropdownMenuChanging;
//
//   /// 菜单展示完毕
//   final Function(bool isShow, int index)? dropdownMenuChanged;
//
//   /// 是否显示遮罩层
//   final bool useOverlay;
//
//   /// 选项样式
//   final DSDropdownMenuOptionStyles? optionStyles;
//
//   ///
//   const DSDropdownMenuPopup({
//     Key? key,
//     @required this.controller,
//     @required this.menus,
//     this.animationMilliseconds = 500,
//     this.useOverlay = false,
//     this.dropdownMenuChanging,
//     this.dropdownMenuChanged,
//     this.optionStyles,
//   }) : super(key: key);
//
//   @override
//   _DSDropDownMenuPopupState createState() => _DSDropDownMenuPopupState();
// }
//
// class _DSDropDownMenuPopupState extends State<DSDropdownMenuPopup>
//     with SingleTickerProviderStateMixin {
//   bool _isShowDropDownItemWidget = false;
//   bool _isShowMask = false;
//   bool _isControllerDisposed = false;
//   Animation<double>? _animation;
//   AnimationController? _controller;
//
//   double? _maskColorOpacity;
//
//   Color maskColor = const Color.fromRGBO(0, 0, 0, 0.5);
//
//   double _dropDownHeight = 300;
//
//   int? _currentMenuIndex;
//
//   OverlayState? _overlayState;
//   OverlayEntry? _overlayEntry;
//
//   final GlobalKey _contentKey = GlobalKey();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     _overlayState = getx.Get.key.currentState!.overlay;
//
//     widget.controller!.addListener(_onController);
//     _controller = AnimationController(
//         duration: Duration(milliseconds: widget.animationMilliseconds),
//         vsync: this);
//   }
//
//   ///变化值监听
//   void _onController() {
//     _showDropDownItemWidget();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     _controller!.duration =
//         Duration(milliseconds: widget.animationMilliseconds);
//     return _buildDropDownWidget();
//   }
//
//   dispose() {
//     _animation?.removeListener(_animationListener);
//     _animation?.removeStatusListener(_animationStatusListener);
//     widget.controller?.removeListener(_onController);
//     _controller?.dispose();
//     _isControllerDisposed = true;
//     super.dispose();
//   }
//
//   ///展示与收起动画
//   void _showDropDownItemWidget() {
//     _currentMenuIndex = widget.controller!.menuIndex;
//     if ((_currentMenuIndex ?? 0) >= widget.menus!.length ||
//         widget.menus![_currentMenuIndex ?? 0] == null) {
//       return;
//     }
//
//     _isShowDropDownItemWidget = !_isShowDropDownItemWidget;
//     if (widget.dropdownMenuChanging != null) {
//       widget.dropdownMenuChanging!(
//           _isShowDropDownItemWidget, _currentMenuIndex ?? 0);
//     }
//     if (!_isShowMask) {
//       _isShowMask = true;
//     }
//
//     _animation?.removeListener(_animationListener);
//     _animation?.removeStatusListener(_animationStatusListener);
//     _animation = Tween(begin: 0.0, end: 1.0).animate(_controller!)
//       ..addListener(_animationListener)
//       ..addStatusListener(_animationStatusListener);
//
//     if (_isControllerDisposed) return;
//
//     if (widget.controller!.isShow) {
//       if (widget.useOverlay) {
//         if (_overlayEntry != null) {
//           _overlayEntry!.remove();
//           _overlayEntry = null;
//         }
//         _overlayEntry = OverlayEntry(builder: (BuildContext context) {
//           return Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             height: widget.controller!.headerHeight! +
//                 widget.controller!.positionY!,
//             child: GestureDetector(
//               onTap: () {
//                 widget.controller!.hide();
//               },
//               child: WillPopScope(
//                 onWillPop: () async {
//                   widget.controller!.hide();
//                   return true;
//                 },
//                 child: Material(
//                   color: Colors.transparent,
// //                  color: Colors.red,
//                   child: Container(),
//                 ),
//               ),
//             ),
//           );
//         });
//
//         _overlayState!.insert(_overlayEntry!);
//       }
//
//       _controller!.forward();
//     } else if (widget.controller!.isShowHideAnimation) {
//       if (_overlayEntry != null) {
//         _overlayEntry!.remove();
//         _overlayEntry = null;
//       }
//       _controller!.reverse();
//     } else {
//       _controller!.value = 0;
//     }
//   }
//
//   ///动画监听
//   void _animationStatusListener(AnimationStatus status) {
//     switch (status) {
//       case AnimationStatus.dismissed:
//         _isShowMask = false;
//         if (widget.dropdownMenuChanged != null) {
//           widget.dropdownMenuChanged!(false, _currentMenuIndex ?? 0);
//         }
//         break;
//       case AnimationStatus.forward:
//         // TODO: Handle this case.
//         break;
//       case AnimationStatus.reverse:
//         // TODO: Handle this case.
//         break;
//       case AnimationStatus.completed:
//         if (widget.dropdownMenuChanged != null) {
//           widget.dropdownMenuChanged!(true, _currentMenuIndex ?? 0);
//         }
//         break;
//     }
//   }
//
//   ///遮罩层渐隐动画
//   void _animationListener() {
//     _maskColorOpacity = maskColor.opacity * _animation!.value;
//     setState(() {});
//   }
//
//   Widget _mask() {
//     if (_isShowMask) {
//       return GestureDetector(
//         onTap: () {
//           widget.controller!.hide();
//         },
//         child: Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height,
//           color: maskColor.withOpacity(_maskColorOpacity!),
//         ),
//       );
//     } else {
//       return Container(
//         height: 0,
//       );
//     }
//   }
//
//   Widget _buildDropDownWidget() {
//     final int menuIndex = widget.controller!.menuIndex;
//
//     if (menuIndex >= widget.menus!.length) {
//       return Container();
//     }
//
//     Future.delayed(const Duration(milliseconds: 50), () {
//       _dropDownHeight =
//           _contentKey.currentContext!.findRenderObject()!.paintBounds.height;
//     });
//
//     return Positioned(
//         width: MediaQuery.of(context).size.width,
//         top: widget.controller!.dropDownHeaderHeight,
//         left: 0,
//         child: Column(
//           children: <Widget>[
//             Container(
//               color: Colors.white,
//               width: MediaQuery.of(context).size.width,
//               height:
//                   _animation == null ? 0 : _animation!.value * _dropDownHeight,
//               child: SingleChildScrollView(
//                 child: Column(
//                   key: _contentKey,
//                   children: getMenuPopup(menuIndex),
//                 ),
//               ),
//             ),
//             _mask()
//           ],
//         ));
//   }
//
//   /// 合并options和自定义menu组件
//   List<Widget> getMenuPopup(int menuIndex) {
//     final List<String> options = widget.menus![menuIndex].options ?? [];
//
//     final Widget? menu = widget.menus![menuIndex].dropDownWidget;
//
//     final List<Widget> list = [];
//
//     if (options.isNotEmpty) {
//       for (var i = 0; i < options.length; i++) {
//         final String title = options[i];
//         list.add(DSDropdownMenuOption(
//           title: title,
//           checked: widget.menus![menuIndex].optionSelected == i,
//           styles: widget.optionStyles,
//           clickBack: () {
//             widget.menus![menuIndex].optionSelected = i;
//             setState(() {});
//             if (widget.menus![menuIndex].optionClick != null) {
//               widget.menus![menuIndex].optionClick!(i);
//             }
//           },
//         ));
//       }
//     }
//
//     if (menu != null) {
//       list.add(menu);
//     }
//
//     return list;
//   }
// }
