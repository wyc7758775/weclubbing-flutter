import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
class BottomShell {
  ///
  static void show({required List<BottomShellItem> items}) {
    Get.bottomSheet<dynamic>(
      BottomShellView(
        items: items,
      ),
    );
  }
}

///
class BottomShellView extends StatefulWidget {
  ///
  const BottomShellView({Key? key, required this.items}) : super(key: key);

  ///
  final List<BottomShellItem> items;

  @override
  _BottomShellViewState createState() => _BottomShellViewState();
}

class _BottomShellViewState extends State<BottomShellView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.items.length * 45 +
          MediaQueryData.fromWindow(window).padding.bottom,
      padding: EdgeInsets.only(
          bottom: MediaQueryData.fromWindow(window).padding.bottom),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        children: widget.items.map((item) {
          return DSTouchable(
              onPress: item.tap,
              child: Container(
                height: 45,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                    border:
                        Border(bottom: BorderSide(color: DSColors.color_E5))),
                child: Row(
                  mainAxisAlignment:
                      item.axisAlignment ?? MainAxisAlignment.center,
                  children: [
                    if (item.icon != null) item.icon!,
                    Text(
                      item.title,
                      style: TextStyle(color: DSColors.black3),
                    ),
                  ],
                ),
              ));
        }).toList(),
      ),
    );
  }
}

///
class BottomShellItem {
  /// 标题
  String title;

  /// 图标
  Widget? icon;

  /// 点击
  Function()? tap;

  /// 对齐
  MainAxisAlignment? axisAlignment;

  ///
  BottomShellItem({
    required this.title,
    this.icon,
    this.tap,
    this.axisAlignment,
  });
}
