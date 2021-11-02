import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/submit_order_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/goods/bindings/submit_order_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';

///  提交订单页
@GetXRouteGetPage(name: GoodsPageKeys.submitOrder, binding: SubmitOrderBindings)
class SubmitOrder extends StatelessWidget {
  /// 构造
  const SubmitOrder({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        backgroundColor: DSColors.color_F8,
        titleLabel: '填写订单',
        body: content());
  }

  ///  内容
  Widget content() {
    return Container();
  }
}
