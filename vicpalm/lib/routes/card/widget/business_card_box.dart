import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 模块容器
class BusinessCardBox extends StatelessWidget {
  ///
  const BusinessCardBox({
    Key? key,
    required this.child,
    this.color,
  }) : super(key: key);

  ///
  final Widget child;

  ///
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s12),
      child: Container(
        decoration: BoxDecoration(
          color: color ?? Get.context!.color_white,
          borderRadius: BorderRadius.circular(
            context.wbSize.radius12,
          ),
        ),
        clipBehavior: Clip.hardEdge,
        padding: EdgeInsets.symmetric(
            horizontal: Get.context!.wbSize.s12,
            vertical: Get.context!.wbSize.s16),
        child: child,
      ),
    );
  }
}
