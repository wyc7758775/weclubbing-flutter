import 'package:flutter/material.dart';

/// 切换企业的列表
class SwitchMerchantList extends StatelessWidget {
  /// 初始化
  const SwitchMerchantList({
    Key? key,
    required this.isShowMerchantScreen,
  }) : super(key: key);

  /// 是否展示切换企业的视窗
  final bool isShowMerchantScreen;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [buildTitle(), buildScreen()],
    );
  }

  /// 顶部的title 和高级管理 普通管理的类别tag
  Widget buildTitle() {
    return Container();
  }

  /// 下面企业的列表
  Widget buildScreen() {
    return Container();
  }
}
