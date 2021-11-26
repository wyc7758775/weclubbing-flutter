import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 订单详情 - 物流控件
class OrderDetailExpress extends StatelessWidget {
  ///
  OrderDetailExpress({Key? key, required this.orderDetailEntity})
      : super(key: key);

  ///
  final OrderInfoEntity orderDetailEntity;

  ///
  final _orderController = Get.find<OrderController>();

  /// 是否显示该模块
  bool isShowExpress() {
    return _orderController.isShowExpress();
  }

  @override
  Widget build(BuildContext context) {
    if (!isShowExpress()) {
      return const SizedBox();
    }
    if (_orderController.orerLogisticsEntity.xList.isEmpty) {
      return const SizedBox();
    }

    String detail = '暂无物流信息';
    bool isNavLogistics = false;
    if (_orderController.orerLogisticsEntity.xList.isNotEmpty) {
      detail = _orderController.orerLogisticsEntity.xList[0].description ?? '';
      isNavLogistics = true;
    }
    return Container(
        height: 55,
        margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: DSColors.white,
        ),
        child: DSTouchable(
          onPress: () {
            if (isNavLogistics) {
              Get.toNamed<dynamic>(OrderPageKeys.orderLogistics);
            }
          },
          child: Row(
            children: [
              Icon(
                Icons.local_shipping_outlined,
                color: DSColors.primaryColor,
                size: 20,
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: DSText(
                    data: detail,
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Icon(
                Icons.keyboard_arrow_right,
                size: 20,
                color: DSColors.color_E5,
              ),
            ],
          ),
        ));
  }
}
