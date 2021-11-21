import 'package:com_weclubbing_vicpalm/widgets/extended_nested_scroll_view/src/extended_nested_scroll_view.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';

/// 名片详情 - 商品列表
class BusinessCardProduct extends StatelessWidget {
  ///
  const BusinessCardProduct({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

  ///
  Widget _buildBody(BuildContext context) {
    return Container(width: 300, height: 600, color: Colors.grey);
  }
}
