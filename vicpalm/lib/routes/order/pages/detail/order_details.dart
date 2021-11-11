import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_item_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_adress.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_express.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_memo.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_order_message.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_detail_user.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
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

  /// orderItem 控制器
  final _orderItemController = Get.put(OrderItemController());

  ///用户控制器
  final _userController = UserController();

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
        await _orderController.getOrderInfo(Get.arguments['code'].toString());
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
                    _buildOrderUser(),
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
    await _orderController.getOrderInfo(Get.arguments['code'].toString());
  }

  /// 消费券码
  Widget _buildCouponCode() {
    if (!_orderController.isShowCouponCode()) {
      return const SizedBox();
    }
    final String couponCode = _orderController.getCouponCodes();
    return DSTouchable(
        onPress: () {
          _orderController.qrShow(couponCode);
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
    Map<String, String> data =
        _orderController.getLinkMan(_orderController.orderInfoEntity);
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

  Widget _buildReplenishText(String? replenishText, int endPayTime) {
    if (replenishText == 'status1') {
      return Row(
        children: [
          Text('你还未支付，此订单将在 ',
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
    } else {
      return DSText(
        data: replenishText ?? '',
        style: TextStyle(fontSize: 12, color: DSColors.white),
      );
    }
  }

  /// 订单状态
  Widget getOrderState() {
    var order = _orderController.orderInfoEntity;
    if (order.items!.isEmpty) {
      return const SizedBox();
    }
    final OrderInfoItems orderItems = order.items![0];
    Map<String, Object> orderStatusText =
        _orderItemController.getOrderStatusText(
            status: order.status ?? 0,
            addressType: order.addressType ?? '',
            endPayTime: order.endPayTime,
            isSigned: order.isSigned,
            dueTime: order.dueTime,
            onshelfStoreCode: order.onshelfStoreCode,
            merchantCode: _userController.userInfo.merchantCode,
            storeCode: order.storeCode,
            trackingNumberExist: order.trackingNumberExist,
            typeCode: orderItems.typeCode ?? '');

    final String tagText = orderStatusText['tagText'].toString();
    final String replenishText = orderStatusText['replenishText'].toString();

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
                data: tagText,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: DSColors.white),
              )
            ],
          ),
          SizedBox(
            height: DSCommonStyles.spacingXs,
          ),
          Row(
            children: [_buildReplenishText(replenishText, order.endPayTime!)],
          ),
        ],
      ),
    );
  }

  /// 获取操作
  Widget getAction() {
    var order = _orderController.orderInfoEntity;
    if (order.items!.isEmpty) {
      return const SizedBox();
    }

    final OrderInfoItems orderItems =
        _orderController.orderInfoEntity.items![0];

    final String couponCode = _orderController.getCouponCodes();
    final Map<OrderButtonInUser, Widget> userButtons = {
      OrderButtonInUser.emptyView: const SizedBox(
        width: 80,
      ),
      OrderButtonInUser.imUser: const DSButton(
          type: DSButtonType.primary, size: DSButtonSize.medium, text: '联系卖家'),
      OrderButtonInUser.imMerchant:
          const DSButton(size: DSButtonSize.medium, text: '联系商家'),
      OrderButtonInUser.delete: DSButton(
          onPress: () {
            // todo: 做到这里
            _orderController.delete(order);
            DSDialog.show(
                titleText: '删除该订单',
                messageText: '删除该订单后不会留存有记录',
                onConfirm: () async {
                  final loadingFn = DSToast.show(type: DSToastType.loading);
                  try {
                    await _orderController.delete(order);
                    Get.arguments['callback'].refresh();
                    Get.back(result: '做完这些就返回上一页');
                  } catch (error, stackTrace) {
                    Logger().debug(
                      'deleteOrder',
                      error: error,
                      stackTrace: stackTrace,
                    );
                  } finally {
                    // listController.refresh();
                    await loadingFn();
                  }
                });
          },
          size: DSButtonSize.medium,
          text: '删除'),
      OrderButtonInUser.pay: const DSButton(
          type: DSButtonType.primary, size: DSButtonSize.medium, text: '立即支付'),
      OrderButtonInUser.cancel: DSButton(
          onPress: () {
            DSDialog.show(
                titleText: '取消该订单',
                messageText: '取消该订单后不会留存有记录',
                onConfirm: () async {
                  final loadingFn = DSToast.show(type: DSToastType.loading);
                  try {
                    await _orderController.cancel(order);
                  } catch (error, stackTrace) {
                    Logger().debug(
                      'deleteOrder',
                      error: error,
                      stackTrace: stackTrace,
                    );
                  } finally {
                    Get.arguments['callback'].refresh();
                    Get.back(result: '做完这些就返回上一页');
                    await loadingFn();
                  }
                });
          },
          size: DSButtonSize.medium,
          text: '取消订单'),
      OrderButtonInUser.showQr: DSButton(
          onPress: () {
            _orderController.qrShow(couponCode);
          },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '出示券码'),
      OrderButtonInUser.affirmReceipt: DSButton(
          onPress: () {
            DSDialog.show(
                titleText: '确认收货',
                messageText: '确认收货后将会自动完成订单',
                onConfirm: () async {
                  final loadingFn = DSToast.show(type: DSToastType.loading);
                  try {
                    await _orderController.receipt(order);
                  } catch (error, stackTrace) {
                    Logger().debug(
                      'deleteOrder',
                      error: error,
                      stackTrace: stackTrace,
                    );
                  } finally {
                    _refresh();
                    Get.arguments['callback'].refresh();
                    await loadingFn();
                  }
                });
          },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '确认收货'),
      OrderButtonInUser.evidence: const DSButton(
          type: DSButtonType.primary, size: DSButtonSize.medium, text: '上传凭证'),
      OrderButtonInUser.damage: const DSText(data: '退款将被扣除违约金'),
      OrderButtonInUser.payment: const Expanded(
        child: Text(
          '该定金商品不可退款',
          textAlign: TextAlign.right,
          style: TextStyle(color: Colors.red),
        ),
      ),
    };
    List<OrderButtonInUser> target = _orderItemController.getUserButtons(
        // Get.arguments['orderBelongTo'] as OrderBelongToType,
        OrderBelongToType.user,
        status: order.status!,
        typeCode: orderItems.typeCode ?? '',
        addressType: order.addressType ?? '',
        isSigned: order.isSigned ?? 0,
        trackingNumberExist: order.trackingNumberExist ?? false,
        returnAble: orderItems.returnAble ?? 0,
        damagePrice: orderItems.damagePrice ?? 0,
        onshelfStoreCode: order.onshelfStoreCode ?? '',
        storeCode: order.storeCode ?? '',
        merchantCode: order.storeCode ?? '');
    final extraButtons = [OrderButtonInUser.damage, OrderButtonInUser.payment];
    if (target.length < 2 && !extraButtons.contains(target[0])) {
      target.add(OrderButtonInUser.emptyView);
    }

    List<Widget> tempList = []; // 占位符
    userButtons.forEach((key, value) {
      if (target.contains(key)) {
        tempList.add(value);
      }
    });

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: DSColors.color_E5)),
        color: DSColors.white,
      ),
      height: 50,
      child: Row(
        children: [
          Expanded(child: Container()),
          Expanded(
              child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: tempList,
          )),
        ],
      ),
    );
  }
}
