import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_detail_after_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 订单详情 - 售后模块
class OrderDetailAfter extends StatelessWidget {
  ///
  OrderDetailAfter(
      {Key? key, required this.orderDetailEntity, required this.orderBelongTo})
      : super(key: key);

  ///
  final OrderInfoEntity orderDetailEntity;

  ///
  final OrderBelongToType orderBelongTo;

  /// 订单详情 售后控制器
  final _orderDetailAfter = Get.find<OrderDetailAfterController>();

  /// 是否显示该模块
  bool isShowExpress() {
    return _orderDetailAfter.isShowAfterSale();
  }

  @override
  Widget build(BuildContext context) {
    if (!isShowExpress()) {
      return const SizedBox();
    }

    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        color: Colors.white,
      ),
      child: Column(
        children: [titleView(), const DSDivider(), afterInfoView()],
      ),
    );
  }

  /// 售后标题
  Widget titleView() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_shipping_outlined,
                color: DSColors.primaryColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              Obx(() => Text(
                    _orderDetailAfter.title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold),
                  )),
            ],
          ),
          const Text('商家已发货')
        ],
      ),
    );
  }

  /// 售后模块
  Widget afterInfoView() {
    return Obx(() => Column(
          children: [
            DSCell(
              title: '退款金额',
              valueWidget: valueText(
                  '¥${Util.getPriceInFen2yuan(_orderDetailAfter.finalPrice.toString())}'),
              // value:
              //     '¥${Util.getPriceInFen2yuan(_orderDetailAfter.finalPrice.toString())}',
            ),
            if (_orderDetailAfter.damagePrice != 0)
              DSCell(
                  title: '违约金',
                  valueWidget: valueText(
                      '¥${Util.getPriceInFen2yuan(_orderDetailAfter.damagePrice.toString())}')),
            DSCell(
                title: '申请时间',
                valueWidget: valueText(_orderDetailAfter.createTime)),
            DSCell(
                title: _orderDetailAfter.reasonTitle,
                valueWidget: valueText(_orderDetailAfter.reason)),
            DSCell(
              title: '退款说明',
              labelWidget:
                  valueText(_orderDetailAfter.describe, TextAlign.left),
            ),
            const DSCell(
              title: '退款凭证',
            )
          ],
        ));
  }

  ///
  Widget valueText(String value, [TextAlign dog = TextAlign.right]) {
    return Text(
      value,
      textAlign: dog,
      style: TextStyle(color: DSColors.black6),
    );
  }
}
