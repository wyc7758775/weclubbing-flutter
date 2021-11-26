import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_status_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_adress.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_after.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_express.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_memo.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_order_message.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_user.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_action.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_agent.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'order_detail_after_address.dart';
import 'order_detail_product.dart';

export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';

/// 订单详情路由参数
class OrderDetailProps {
  ///
  OrderDetailProps(
      {required this.code,
      required this.listController,
      required this.orderBelongType});

  /// 订单code
  final String code;

  /// 当前的列表控制器
  final DSListController<OrderInfoEntity> listController;

  /// 当前订单属别
  final OrderBelongToType orderBelongType;
}

@GetXRouteGetPage(name: OrderPageKeys.orderDetail, binding: OrderListBinding)

/// 订单详情
class OrderDetails extends GetView<dynamic> {
  ///
  OrderDetails({Key? key}) : super(key: key);

  ///
  final _orderController = Get.find<OrderController>();

  /// orderItem 控制器
  final _orderItemController = Get.put(OrderItemController());

  ///用户控制器
  final _userController = Get.find<UserController>();

  final _props = Get.arguments as OrderDetailProps;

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
        await _orderController.getOrderInfo(_props.code);
        return const DSLoaderEvent.done();
      }, builder: (BuildContext context) {
        return _buildContainer(context);
      }),
    );
  }

  Widget _buildContainer(BuildContext context) {
    return SafeArea(
        child: Obx(
      () => Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              // onRefresh: _refresh,
              onRefresh: _orderController.refresh,
              child: SingleChildScrollView(
                child: Stack(
                  children: [
                    getOrderState(context),
                    Column(
                      children: [
                        const SizedBox(height: 100),
                        OrderDetailUserInfo(
                          orderDetailEntity: _orderController.orderInfoEntity,
                          orderBelongTo: _props.orderBelongType,
                        ), // 用户信息
                        OrderDetailAddress(
                          orderDetailEntity: _orderController.orderInfoEntity,
                          orderBelongTo: _props.orderBelongType,
                        ), // 地址 - 核销地址 / 用户地址
                        OrderDetailExpress(
                            orderDetailEntity:
                                _orderController.orderInfoEntity),
                        _buildCouponCode(), // 消费券码
                        _buildVirtualCode(), // 虚拟串号
                        _buildOrderUser(),
                        OrderDetailAfterAddress(),
                        _buildAfter(),
                        _buildAgent(), // 代销
                        OrderDetailProduct(
                          orderDetailEntity: _orderController.orderInfoEntity,
                          orderBelongTo: _props.orderBelongType,
                        ), // 商品信息
                        OrderDetailMemo(
                            orderDetailEntity:
                                _orderController.orderInfoEntity), // 备注
                        OrderDetailOrderMessage(
                            orderDetailEntity:
                                _orderController.orderInfoEntity) // 订单信息
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          getAction(),
        ],
      ),
    ));
  }
  //
  // Future<void> _refresh() async {
  //   await _orderController.getOrderInfo(_props.code.toString());
  // }

  Widget _buildAgent() {
    if (!_orderItemController.isShowAgentInfo(
        _orderController.orderInfoEntity, _props.orderBelongType)) {
      final wbSize = Get.context!.wbSize;
      return Container(
        margin: EdgeInsets.only(
            left: wbSize.s12, right: wbSize.s12, bottom: wbSize.s12),
        padding: EdgeInsets.symmetric(horizontal: wbSize.s12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(wbSize.s12)),
          color: Colors.white,
        ),
        child: OrderAgent(
            orderBelongTo: _props.orderBelongType,
            order: _orderController.orderInfoEntity),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  /// 消费券码
  Widget _buildCouponCode() {
    if (!_orderController.isShowCouponCode()) {
      return const SizedBox();
    }
    final String couponCode = _orderController.getCouponCodes();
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
          ),
          SizedBox(
            width: Get.context!.wbSize.s8,
          ),
          DSTouchable(
            onPress: () {
              _orderController.qrShow(couponCode);
            },
            child: Icon(
              Icons.qr_code,
              color: DSColors.primaryColor,
              size: 25,
            ),
          )
        ],
      ),
    );
  }

  /// 虚拟串号
  Widget _buildVirtualCode() {
    if (_props.orderBelongType == OrderBelongToType.business) {
      return const SizedBox();
    }
    final String code = _orderController.getExpressCode();
    if ((_orderController.orderInfoEntity.items != null) &&
        Util.getGoodsTypeText(
                _orderController.orderInfoEntity.items![0].typeCode ?? '') !=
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

  /// 下单的商家信息
  Widget _buildOrderUser() {
    if (_orderController.orderInfoEntity.addressType != 'merchant') {
      return const SizedBox();
    }
    Map<String, String> data = _props.orderBelongType == OrderBelongToType.user
        ? _orderController.getLinkMan(_orderController.orderInfoEntity)
        : _orderController.getLinkManInUser(_orderController.orderInfoEntity);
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
                  data['merchantName'] ?? '',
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
                      data: data['phone'] ?? '',
                      style: TextStyle(fontSize: 12, color: DSColors.black),
                    )),
                  ],
                ),
              ],
            ),
          ),
          DSTouchable(
            onPress: () {
              launch("tel://${data['phone']}");
            },
            child: Icon(
              Icons.local_phone,
              color: DSColors.primaryColor,
              size: 25,
            ),
          )
        ],
      ),
    );
  }

  /// todo: 这里写得太垃圾。等重构完状态的显示问题再进行处理吧
  Widget _buildReplenishText(String? replenishText, int endPayTime) {
    if (replenishText == 'status1') {
      final String tipText = _props.orderBelongType == OrderBelongToType.user
          ? '你还未支付，此订单将在 '
          : '买家还未支付，此订单将在 ';
      return Row(
        children: [
          Text(tipText,
              style: TextStyle(color: DSColors.black26, fontSize: 14)),
          DSCountdown(
            duration: Duration(milliseconds: endPayTime),
            onChange: (value) {},
            builder: (value) {
              return Text(
                Util.getEndTimeText(endPayTime,
                    hasUnitType: DateUnitType.hours),
                style: TextStyle(color: DSColors.white, fontSize: 14),
              );
            },
          ),
          Text(' 后自动取消',
              style: TextStyle(color: DSColors.black26, fontSize: 14)),
        ],
      );
    } else if (replenishText == 'status2ByService') {
      return Row(
        children: [
          Text('自动核销截止倒计时：',
              style: TextStyle(color: DSColors.black26, fontSize: 14)),
          DSCountdown(
            duration: Duration(
                milliseconds: _orderController.orderInfoEntity.dueTime ?? 0),
            onChange: (value) {},
            builder: (value) {
              return Text(
                Util.getEndTimeText(
                    _orderController.orderInfoEntity.dueTime ?? 0,
                    hasUnitType: DateUnitType.day),
                style: TextStyle(color: DSColors.white, fontSize: 14),
              );
            },
          )
        ],
      );
    } else {
      return DSText(
        data: replenishText ?? '',
        style: TextStyle(fontSize: 12, color: DSColors.white),
      );
    }
  }

  /// 售后相关
  Widget _buildAfter() {
    return OrderDetailAfter(
        orderBelongTo: _props.orderBelongType,
        orderDetailEntity: _orderController.orderInfoEntity);
  }

  /// 订单状态
  Widget getOrderState(BuildContext context) {
    var order = _orderController.orderInfoEntity;
    if (order.items!.isEmpty) {
      return const SizedBox();
    }
    final OrderInfoItems orderItems = order.items![0];
    Map<String, Object> orderStatusText =
        _orderItemController.getOrderStatusText(
            status: order.status ?? 0,
            afterSaleStatus: order.items?.first.afterSale?.status ?? 0,
            afterSale: order.items?.first.afterSale,
            addressType: order.addressType ?? '',
            endPayTime: order.endPayTime,
            isSigned: order.isSigned,
            dueTime: order.dueTime,
            onshelfStoreCode: order.onshelfStoreCode,
            merchantCode: _userController.userInfo.merchantCode,
            storeCode: order.storeCode,
            trackingNumberExist: order.trackingNumberExist,
            typeCode: orderItems.typeCode ?? '',
            orderType: _props.orderBelongType);

    final String tagText = orderStatusText['tagText'].toString();
    final String replenishText = orderStatusText['replenishText'].toString();

    return Stack(
      children: [
        DSImage.asset(
          'assets/images/order/statusBg.png',
          height: 120,
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.contain,
        ),
        Container(
          height: 120,
          padding: const EdgeInsets.only(left: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    tagText,
                    style: context.t16.color_white(context),
                  )
                ],
              ),
              SizedBox(
                height: context.wbSize.s8,
              ),
              Row(
                children: [
                  _buildReplenishText(replenishText, order.endPayTime!)
                ],
              ),
            ],
          ),
        )
      ],
    );
  }

  /// 获取操作
  Widget getAction() {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        color: DSColors.white,
        height: 50,
        child: Column(
          children: [
            const DSDivider(),
            Obx(() => OrderAction(
                  order: _orderController.orderInfoEntity,
                  listController: _props.listController,
                  orderBelongTo: _props.orderBelongType,
                  isShowAfterAfter: true,
                  routerKey: OrderActionRouteKeys.orderDetail,
                ))
          ],
        ));
  }
}
