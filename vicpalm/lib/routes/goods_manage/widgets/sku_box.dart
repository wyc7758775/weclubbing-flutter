import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/sku_input.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// sku的容器
// ignore: must_be_immutable
class SkuBox extends StatelessWidget {
  /// child
  List<SKUField> children;

  ///
  SkuBox({Key? key, this.children = const <SKUField>[]}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) {
      return const SizedBox.shrink();
    }
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        runSpacing: 8,
        alignment: WrapAlignment.spaceBetween,
        children: children,
      ),
    );
  }
}
