import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_detail_after_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 订单详情 - 退货地址
class OrderDetailAfterAddress extends StatelessWidget {
  ///
  OrderDetailAfterAddress({Key? key}) : super(key: key);

  /// 订单控制器
  final _orderController = Get.find<OrderController>();

  /// 订单详情 售后控制器
  final _orderDetailAfter = Get.find<OrderDetailAfterController>();

  @override
  Widget build(BuildContext context) {
    if (!_orderController.isShowAfterAddress()) {
      return const SizedBox();
    }
    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        color: Colors.white,
      ),
      child: Column(
        children: [_buildLinkInfo(), _buildAddress()],
      ),
    );
  }

  Widget _buildLinkInfo() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
            bottom: BorderSide(width: 0.5, color: Get.context!.color_f1f2f5)),
      ),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              border: Border.all(width: 1, color: DSColors.color_E5),
              borderRadius: const BorderRadius.all(Radius.circular(20)),
            ),
            child: const Text(
              '退',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
            ),
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                            '${_orderDetailAfter.name} ${_orderDetailAfter.phone}',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: DSColors.black)),
                        Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            color: Colors.black12,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: const Text(
                            '退货地址',
                            style: TextStyle(fontSize: 10),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                            child: Text(_orderDetailAfter.address,
                                style: TextStyle(
                                    fontSize: 12, color: DSColors.black)))
                      ],
                    )
                  ],
                )),
          )
        ],
      ),
    );
  }

  Widget _buildAddress() {
    return DSTouchable(
        onPress: () {
          if (_orderDetailAfter.hasLogistics) {
            Get.toNamed<dynamic>(OrderPageKeys.orderLogistics, arguments: {
              'orderLogisticsEntity': _orderDetailAfter.expressList
            });
          }
        },
        child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: DSColors.primaryColor,
                      size: 20,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Obx(
                      () => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 250,
                            child: DSText(
                              data: _orderDetailAfter.detail,
                              style: TextStyle(
                                  color: DSColors.black, fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (_orderDetailAfter.hasLogistics)
                            const SizedBox(
                              height: 4,
                            ),
                          if (_orderDetailAfter.hasLogistics)
                            Text(
                              _orderDetailAfter.time,
                              textAlign: TextAlign.left,
                              style: const TextStyle(
                                  color: Colors.black26, fontSize: 10),
                            )
                        ],
                      ),
                    )
                  ],
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  size: 20,
                  color: DSColors.color_E5,
                ),
              ],
            )));
  }
}
