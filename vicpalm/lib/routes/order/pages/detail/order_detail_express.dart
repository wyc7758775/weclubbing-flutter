import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/module_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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
    // if (!isShowExpress()) {
    //   return const SizedBox();
    // }
    // if (_orderController.orerLogisticsEntity.xList.isEmpty) {
    //   return const SizedBox();
    // }

    String detail = '暂无物流信息';
    bool isNavLogistics = false;
    if (_orderController.orerLogisticsEntity.xList.isNotEmpty) {
      detail = _orderController.orerLogisticsEntity.xList[0].description ?? '';
      isNavLogistics = true;
    }
    return ModuleBox(
      child: DSTouchable(
        onPress: () {
          if (isNavLogistics) {
            Get.toNamed<dynamic>(OrderPageKeys.orderLogistics);
          }
        },
        child: SizedBox(
          child: Row(
            children: [
              Icon(
                Icons.local_shipping_outlined,
                size: context.wbSize.iconSize20,
                color: context.color_primary,
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: DSText(
                    data: detail,
                    style: context.t13.fw500.color_27292b(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Icon(
                Icons.keyboard_arrow_right,
                size: context.wbSize.iconSize20,
                color: context.color_black_50,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
