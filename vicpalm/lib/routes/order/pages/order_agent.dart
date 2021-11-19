import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_status_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 代销 还是 代理的区别
class OrderAgent extends StatelessWidget {
  /// 构造器
  OrderAgent({Key? key, required this.order, required this.orderBelongTo})
      : super(key: key);

  /// 你猜
  final OrderInfoEntity order;

  ///
  final OrderBelongToType orderBelongTo;

  /// orderItem 控制器
  final _orderItemController = Get.find<OrderItemController>();

  /// 用户信息控制器
  final _userController = Get.find<UserController>();

  /// 是否显示 代理 - 代销
  bool isShowAgentInfo() {
    return !_orderItemController.hasAgentStore(
            onshelfStoreCode: order.onshelfStoreCode ?? '',
            storeCode: order.storeCode ?? '') &&
        orderBelongTo == OrderBelongToType.user &&
        (order.store != null || order.onshelfStore != null);
  }

  @override
  Widget build(BuildContext context) {
    if (isShowAgentInfo()) {
      return const SizedBox();
    }
    bool isChannelBool = _orderItemController.isChannel(
        storeCode: order.storeCode ?? '',
        merchantCode: _userController.userInfo.merchantCode ?? '');
    bool isAgentStoreBool = _orderItemController.isAgentStore(
        onshelfStoreCode: order.onshelfStoreCode ?? '',
        merchantCode: _userController.userInfo.merchantCode ?? '');
    String name = '';
    String value = '';
    Color boxColor = const Color(0xfffff8f2);
    Color textColor = const Color(0xffFF6F00);
    String currentStoreCode = order.storeCode ?? '';
    if (!isChannelBool && isAgentStoreBool && order.store != null) {
      name = '代销';
      value = order.store?.name ?? '';
      currentStoreCode = order.store?.code ?? '';
    } else if (isChannelBool &&
        !isAgentStoreBool &&
        order.onshelfStore != null) {
      name = '代理';
      value = order.onshelfStore?.name ?? '';
      boxColor = const Color(0x0D2E6DFF);
      textColor = const Color(0xff2E6DFF);
      currentStoreCode = order.onshelfStore?.code ?? '';
    }
    if (name == '') {
      return const SizedBox();
    }
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Container(
            color: boxColor,
            child: Text(
              name,
              style: TextStyle(color: textColor),
            ),
          ),
          SizedBox(
            width: DSCommonStyles.spacingXs,
          ),
          DSTouchable(
              onPress: () => {
                    Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
                        arguments: currentStoreCode)
                  },
              child: Text(
                value,
                style: const TextStyle(color: Colors.black),
              ))
        ],
      ),
    );
  }
}
