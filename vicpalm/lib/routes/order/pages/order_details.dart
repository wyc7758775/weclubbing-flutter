import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_item_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_detail_adress.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_detail_express.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_detail_memo.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_detail_order_message.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_detail_user.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'order_detail_product.dart';

export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';

@GetXRouteGetPage(name: OrderPageKeys.orderDetail, binding: OrderListBinding)

/// 订单详情
class OrderDetails extends GetView<dynamic> {
  ///
  OrderDetails({Key? key}) : super(key: key);

  ///
  final _orderController = Get.find<OrderController>();

  /// orderitem 控制器
  final _orderItemController = Get.put(OrderItemController());

  ///用户控制器
  final _userController = UserController();

  @override
  void initState() {}

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "订单详情",
      action: [
        DSTouchable(
            child: Icon(
          Icons.headset_mic_outlined,
          size: 25,
          color: DSColors.black3,
        ))
      ],
      body: DSLoader(request: () async {
        await _orderController.getOrderInfo(Get.parameters['code'].toString());
        return const DSLoaderEvent.done();
      }, builder: (BuildContext context) {
        return _buildContainer();
      }),
    );
  }

  Widget _buildContainer() {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    getOrderState(),
                    OrderDetailUserInfo(
                        orderDetailEntity:
                            _orderController.orderInfoEntity), // 用户信息
                    OrderDetailAddress(
                        orderDetailEntity: _orderController
                            .orderInfoEntity), // 地址 - 核销地址 / 用户地址
                    OrderDetailExpress(
                        orderDetailEntity: _orderController.orderInfoEntity),
                    _buildCouponCode(), // 消费券码
                    _buildVirtualCode(), // 虚拟串号
                    OrderDetailProduct(
                        orderDetailEntity:
                            _orderController.orderInfoEntity), // 商品信息
                    OrderDetailMemo(
                        orderDetailEntity:
                            _orderController.orderInfoEntity), // 备注
                    OrderDetailOrderMessage(
                        orderDetailEntity:
                            _orderController.orderInfoEntity) // 订单信息
                  ],
                ),
              ),
            ),
          ),
          getAction(),
        ],
      ),
    );
  }

  Future<void> _refresh() async {
    await Future.delayed(
        const Duration(
          seconds: 2,
        ), () {
      return true;
    });
  }

  /// 消费券码
  Widget _buildCouponCode() {
    if (!_orderController.isShowCouponCode()) {
      return const SizedBox();
    }
    final String couponCode = _orderController.getCouponCodes();
    return DSTouchable(
        onPress: () {
          DSDialog.show(
              titleText: '消费二维码',
              cancelText: null,
              contentWidget: QrImage(
                data: couponCode,
                padding: EdgeInsets.zero,
              ));
        },
        child: Container(
          margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            color: DSColors.white,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '消费券码',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: DSColors.black),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(couponCode)
                  ],
                ),
              )
            ],
          ),
        ));
  }

  /// 虚拟串号
  Widget _buildVirtualCode() {
    final String code = _orderController.getExpressCode();
    if (Util.getGoodsTypeText(
            _orderController.orderInfoEntity.items[0].typeCode) !=
        'VirtualProduct') {
      return const SizedBox();
    }
    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '串号',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: DSColors.black),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                        child: DSText(
                      data: code,
                      style: TextStyle(fontSize: 12, color: DSColors.black),
                    )),
                    DSTouchable(
                        onPress: () {
                          Clipboard.setData(ClipboardData(text: code));
                          DSToast.show(text: "复制成功");
                        },
                        child: const Text('复制'))
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 订单状态
  Widget getOrderState() {
    var order = _orderController.orderInfoEntity;
    final OrderInfoItems orderItems = order.items[0];
    Map<String, Object> orderStatusText =
        _orderItemController.getOrderStatusText(
            status: order.status,
            addressType: order.addressType,
            endPayTime: order.endPayTime.toDouble(),
            isSigned: order.isSigned,
            dueTime: order.dueTime,
            onshelfStoreCode: order.onshelfStoreCode,
            merchantCode: _userController.userInfo.merchantCode,
            storeCode: order.storeCode,
            trackingNumberExist: order.trackingNumberExist,
            typeCode: orderItems.typeCode);

    return Container(
      height: 100,
      padding: const EdgeInsets.only(left: 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            DSColors.primaryColor,
            DSColors.primaryColor,
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              DSText(
                data: orderStatusText['tagText'].toString(),
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: DSColors.white),
              )
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            children: [
              DSText(
                data: orderStatusText['replenishText'].toString(),
                style: TextStyle(fontSize: 12, color: DSColors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 获取操作
  Widget getAction() {
    return Container(
      color: DSColors.white,
      padding: EdgeInsets.symmetric(horizontal: 12),
      height: 50,
      child: Row(
        children: [
          Expanded(child: Container()),
          Expanded(
              child: Row(
            children: [
              Expanded(
                  child: DSTouchable(
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    border: Border.all(color: DSColors.black3),
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                  ),
                  child: Center(
                    child: DSText(
                      data: "删除订单",
                      style: TextStyle(fontSize: 12, color: DSColors.black3),
                    ),
                  ),
                ),
              )),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                  child: DSTouchable(
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    border: Border.all(color: DSColors.black3),
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                  ),
                  child: Center(
                    child: DSText(
                      data: "联系卖家",
                      style: TextStyle(fontSize: 12, color: DSColors.black3),
                    ),
                  ),
                ),
              )),
            ],
          )),
        ],
      ),
    );
  }
}
