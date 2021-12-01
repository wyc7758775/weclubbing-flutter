import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 订单详情模块的容器
class ModuleBox extends StatelessWidget {
  ///
  const ModuleBox({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final wbWidth = context.wbSize.s12;
    return Container(
      margin: EdgeInsets.only(left: wbWidth, right: 12, bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: context.color_white,
      ),
    );
  }
}
