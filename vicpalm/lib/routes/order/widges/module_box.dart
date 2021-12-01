import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 订单详情模块的容器
class ModuleBox extends StatelessWidget {
  ///
  const ModuleBox({Key? key, required this.child}) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final wbSpace = context.wbSize.s12;
    return Container(
      margin: EdgeInsets.only(left: wbSpace, right: wbSpace, bottom: wbSpace),
      padding: EdgeInsets.symmetric(horizontal: wbSpace, vertical: wbSpace),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(wbSpace)),
        color: context.color_white,
      ),
      child: child,
    );
  }
}
