import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 切换企业的列表
// ignore: must_be_immutable
class SwitchMerchantList extends StatelessWidget {
  /// 初始化
  SwitchMerchantList(
      {Key? key,
      this.isShowMerchantScreen = false,
      this.top = 44,
      required this.refHandle})
      : super(key: key);

  /// 是否展示切换企业的视窗
  final bool isShowMerchantScreen;

  /// 整体距离顶部的距离
  final double top;

  /// 是否弹出切换切换企业的界面
  void Function() refHandle;

  ///
  void handlePress(void Function() show) {
    refHandle();
  }

  @override
  Widget build(BuildContext context) {
    final double currentTop = MediaQuery.of(context).padding.top + 44;

    final Widget tempWidget = isShowMerchantScreen
        ? Positioned(
            top: currentTop, left: 0, child: _buildDropdownMenuButton(context))
        : const SizedBox.shrink();

    return tempWidget;
  }

  /// 顶部的title 和高级管理 普通管理的类别tag
  Widget _buildDropdownMenuButton(BuildContext context) {
    if (isShowMerchantScreen) {
      return DSDropdownMenuButton(
        dropdownMenuBuilder: (_, __) => buildScreen(),
        builder: (_, show) => _buildTitle(show, context),
        activeBuilder: (_, show) => _buildTitle(show, context),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  /// 下面企业的列表
  Widget buildScreen() {
    return Container(
      width: 100,
      height: 400,
      color: Colors.red,
    );
  }

  /// 顶部的title 和高级管理 普通管理的类别tag
  Widget _buildTitle(void Function() show, BuildContext context) {
    return Column(
      children: [
        DSTouchable(
            onPress: show,
            child: Container(
              padding: const EdgeInsets.all(16),
              width: MediaQuery.of(context).size.width,
              // color: DSColors.white,
              color: Colors.red,
              child: Row(
                children: [
                  DSText(
                    data: '日鑫假日大酒店'.trim(),
                    type: DSTextType.title1,
                  ),
                  const SizedBox(width: 7),
                  const Icon(Icons.arrow_drop_down_outlined,
                      color: Colors.black),
                  const SizedBox(width: 16),
                ],
              ),
            ))
      ],
    );
  }
}
