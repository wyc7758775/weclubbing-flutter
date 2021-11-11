import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_batch_pay.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/service.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

import 'order_list_item.dart';

///
class OrderListPay extends StatefulWidget {
  ///
  const OrderListPay({Key? key}) : super(key: key);

  @override
  _OrderListPayState createState() => _OrderListPayState();
}

class _OrderListPayState extends State<OrderListPay>
    with AutomaticKeepAliveClientMixin, OrderService {
  ///
  final payGoodSListController = DSListController<OrderInfoEntity>();

  /// 订单支付模块
  final _orderBatchPayController = Get.put(OrderBatchPayController());

  @override
  void dispose() {
    _orderBatchPayController.initData();
    super.dispose();
  }

  /// 获取订单列表数据
  Future<DSListRequestNetworkResult<OrderInfoEntity>> getOrderList(
      int index) async {
    List<OrderInfoEntity>? result;
    if (index == 1) {
      print('初始化支付订单');
      _orderBatchPayController.initData();
    }
    try {
      String statuses = '[1]';
      String? status;
      String? statusCode;

      result =
          await getAllOrderList("$index", '', statuses, status, statusCode);
    } catch (error, stackTrace) {
      Logger().debug(
        'getOrderList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DSListRequestNetworkResult<OrderInfoEntity>(
        data: result, noMore: result == null || result.isEmpty);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        Expanded(
            child: SizeCacheWidget(
                child: DSList<OrderInfoEntity>.list(
          listController: payGoodSListController,
          padding: EdgeInsets.symmetric(
            horizontal: DSCommonStyles.spacingSm,
            vertical: DSCommonStyles.spacingSm,
          ),
          requestNetworkData: (int index) async => getOrderList(index),
          itemBuilder: (item, index) => FrameSeparateWidget(
              index: index,
              child: DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(OrderPageKeys.orderDetail, arguments: {
                    'code': item.code,
                    'callback': payGoodSListController
                  });
                },
                child: OrderItem(
                    isShowRadio: true,
                    order: item,
                    listController: payGoodSListController),
              )),
        ))),
        _buildBatchPay(context)
      ],
    );
  }

  /// 跳转批量支付
  Widget _buildBatchPay(BuildContext context) {
    final double safeBottom = MediaQuery.of(context).padding.bottom;
    return Obx(() {
      return _orderBatchPayController.orderAwaitPayPrice == 0
          ? const SizedBox()
          : Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(boxShadow: [
                BoxShadow(color: DSColors.black12, blurRadius: 20.0)
              ], color: Colors.white),
              padding: EdgeInsets.fromLTRB(12, 12, 12, safeBottom),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildPrice(),
                  SizedBox(
                    width: DSCommonStyles.spacingXs,
                  ),
                  DSButton(
                      onPress: () {
                        Get.toNamed<dynamic>(
                          OrderPageKeys.orderBatchPay,
                        );
                      },
                      text: '立即支付',
                      type: DSButtonType.primary)
                ],
              ));
    });
  }

  /// 总体价格
  Widget _buildPrice() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('价格¥'),
        Obx(() => DSText(
              data: Util.getPriceInFen2yuan(
                  _orderBatchPayController.orderAwaitPayPrice.toString()),
            ))
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
