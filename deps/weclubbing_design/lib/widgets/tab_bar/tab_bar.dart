import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 标签栏
class DSTabBar extends StatelessWidget implements PreferredSizeWidget {
  /// 构造
  DSTabBar({
    Key? key,
    this.controller,
    this.indicatorColor,
    this.indicatorWidth,
    this.indicatorHeight,
    this.backgroundColor,
    this.border = true,
    this.activeColor,
    this.inactiveColor,
    this.safeAreaInsetBottom = false,
    this.onPress,
    this.badge = false,
    this.map,
    required this.children,
  }) : super(key: key);

  /// 控制器
  final TabController? controller;

  /// 指示器颜色
  final Color? indicatorColor;

  /// 指示器宽度
  final double? indicatorWidth;

  /// 指示器高度
  final double? indicatorHeight;

  /// 标签栏背景色
  final Color? backgroundColor;

  /// 是否显示外边框
  final bool border;

  /// 选中标签的颜色
  final Color? activeColor;

  /// 未选中标签的颜色
  final Color? inactiveColor;

  /// 是否开启底部安全区适配
  final bool safeAreaInsetBottom;

  ///是否显示徽标
  final bool badge;

  ///徽标集 下标+值
  final Map<int, String>? map;

  /// 点击
  final ValueChanged<int>? onPress;

  /// 子集
  List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final List<Widget> myChildren = [];
    if (badge) {
      for (int i = 0; i < children.length; i++) {
        final Widget value = DSBadge(
          content: map?[i] ?? '',
          child: children[i],
        );
        myChildren.add(value);
      }
    }

    if (backgroundColor != null) {
      return PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Material(
          color: backgroundColor,
          child: Container(
            padding: const EdgeInsets.all(10.0),
            child: TabBar(
              indicatorWeight: 0.01,
              controller: controller,
              labelColor: activeColor ?? Colors.black,
              unselectedLabelColor:
                  inactiveColor ?? Theme.of(context).accentColor,
              onTap: onPress,
              tabs: children,
            ),
          ),
        ),
      );
    }

    return TabBar(
      indicatorWeight: 0.01,
      controller: controller,
      labelColor: activeColor ?? Colors.black,
      unselectedLabelColor: inactiveColor ?? Theme.of(context).accentColor,
      onTap: onPress,
      tabs: badge ? myChildren : children,
    );
  }

  // /// 获取标签集
  // List<DSTabBarItem> get _tabs {
  //   final List<DSTabBarItem> value = [];
  //   for (final item in children) {
  //     if (item is DSTabBarItem) {
  //       value.add(item);
  //     }
  //   }
  //   return value;
  // }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => throw UnimplementedError();
}
