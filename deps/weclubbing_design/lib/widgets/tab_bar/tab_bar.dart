// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_design/widgets/tab_bar/tab_bar_theme.dart';
//
// /// 标签栏
// class DSTabBar extends StatelessWidget implements PreferredSizeWidget {
//   /// 构造
//   DSTabBar({
//     Key? key,
//     this.controller,
//     this.backgroundColor,
//     this.border = true,
//     this.activeColor,
//     this.inactiveColor,
//     this.safeAreaInsetBottom = false,
//     this.onPress,
//     this.badge = false,
//     this.map,
//     required this.children,
//   }) : super(key: key);
//
//   /// 控制器
//   final TabController? controller;
//
//   /// 标签栏背景色
//   final Color? backgroundColor;
//
//   /// 是否显示外边框
//   final bool border;
//
//   /// 选中标签的颜色
//   final Color? activeColor;
//
//   /// 未选中标签的颜色
//   final Color? inactiveColor;
//
//   /// 是否开启底部安全区适配
//   final bool safeAreaInsetBottom;
//
//   ///是否显示徽标
//   final bool badge;
//
//   ///徽标集 下标+值
//   final Map<int, String>? map;
//
//   /// 点击
//   final ValueChanged<int>? onPress;
//
//   /// 子集
//   List<Widget> children;
//
//   @override
//   Widget build(BuildContext context) {
//     final tabBarTheme = DSTabBarTheme.of(context);
//     final List<Widget> myChildren = [];
//     if (badge) {
//       for (int i = 0; i < children.length; i++) {
//         final Widget value = DSBadge(
//           color: tabBarTheme.badgeColor,
//           content: map?[i] ?? '',
//           child: children[i],
//         );
//         myChildren.add(value);
//       }
//     }
//
//     if (backgroundColor != null) {
//       return PreferredSize(
//         preferredSize: const Size.fromHeight(48),
//         child: Material(
//           color: backgroundColor,
//           child: Container(
//             padding: const EdgeInsets.all(10.0),
//             child: TabBar(
//               indicatorWeight: 0.01,
//               controller: controller,
//               labelColor: activeColor ?? tabBarTheme.textActiveColor,
//               unselectedLabelColor:
//                   inactiveColor ?? tabBarTheme.textInactiveColor,
//               onTap: onPress,
//               tabs: children,
//             ),
//           ),
//         ),
//       );
//     }
//
//     return TabBar(
//       indicatorWeight: 0.01,
//       controller: controller,
//       labelColor: activeColor ?? tabBarTheme.textActiveColor,
//       unselectedLabelColor: inactiveColor ?? tabBarTheme.textInactiveColor,
//       onTap: onPress,
//       tabs: badge ? myChildren : children,
//     );
//   }
//
//   @override
//   // TODO: implement preferredSize
//   Size get preferredSize => throw UnimplementedError();
// }
