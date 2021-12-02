import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_detail_after_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_action_after.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/price_row.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/product_item.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 订单详情 - 商品详情
class OrderDetailProduct extends StatelessWidget {
  ///
  OrderDetailProduct(
      {Key? key, required this.orderDetailEntity, required this.orderBelongTo})
      : super(key: key);

  ///
  final OrderInfoEntity orderDetailEntity;

  ///
  final _orderController = Get.find<OrderController>();

  /// 订单详情 售后控制器
  final _orderDetailAfter = Get.find<OrderDetailAfterController>();

  ///
  final OrderBelongToType orderBelongTo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMerchantInfo(),
          _buildBacthBaseInfo(),
          SizedBox(
            height: Get.context!.wbSize.s24,
          ),
          _buildOderPriceInfo()
        ],
      ),
    );
  }

  /// 商家管理
  Widget _buildMerchantInfo() {
    Map<String, String> merchantInfo =
        _orderController.getMerchantInfo(orderBelongTo);
    if (merchantInfo['merchantIcon'] == '') {
      return const SizedBox(
        height: 32,
        child: Center(
          child: Text('数据异常'),
        ),
      );
    }
    return SizedBox(
      height: 50,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(6)),
            child: Image.network(
              merchantInfo['merchantIcon'] ?? '',
              width: 18,
              height: 18,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: DSText(
                data: merchantInfo['merchantName'],
                style: TextStyle(fontSize: 13, color: DSColors.black),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBacthBaseInfo() {
    return OrderProductItem(
      orderInstance: _orderController.orderInfoEntity,
      buttons: _buildProductButton,
    );
    List<Widget> tempBaseInfo = [];
    if (_orderController.orderInfoEntity.items!.isEmpty) {
      return const SizedBox();
    }
    for (int i = 0; i < _orderController.orderInfoEntity.items!.length; i++) {
      tempBaseInfo.add(
          _buildOrderBaseInfo(_orderController.orderInfoEntity.items![i], i));
    }
    return Column(
      children: tempBaseInfo,
    );
  }

  /// 商品基本信息
  Widget _buildOrderBaseInfo(OrderInfoItems orderItem, int index) {
    final String fileJson = orderItem.eventFileUrls![0];
    final Map<String, dynamic> file =
        json.decode(fileJson) as Map<String, dynamic>;
    final String eventImage = file['illustration'][0] as String;

    final String price = Util.getPriceInFen2yuan(orderItem.price.toString());
    final String skuName = orderItem.skuName ?? '';
    return Container(
      padding: const EdgeInsets.only(bottom: 20),
      child: DSTouchable(
        onPress: () {
          Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage, parameters: {
            "code": orderItem.eventCode.toString(),
            'image': eventImage
          });
        },
        child: IntrinsicHeight(
          child: Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                child: Image.network(
                  eventImage,
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                  child: Container(
                margin: const EdgeInsets.only(left: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                                child: DSText(
                              data: orderItem.eventTitle,
                              style: TextStyle(
                                  fontSize: 13, color: DSColors.black3),
                            )),
                            const SizedBox(
                              width: 40,
                            ),
                            DSText(
                              data: "￥$price",
                              style: TextStyle(
                                  fontSize: 13, color: DSColors.black3),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: DSText(
                                data: skuName,
                                style: TextStyle(
                                    fontSize: 12, color: DSColors.black9),
                              ),
                            ),
                            DSText(
                              data: "X${orderItem.num}",
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.black9),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TagTypeGoods(
                          typeCode: orderDetailEntity.items?.first.typeCode,
                          addressType: orderDetailEntity.addressType,
                          goodsPay:
                              orderDetailEntity.items?.first.eventTypeCode,
                        ),
                        _buildProductButton(orderItem, index),
                      ],
                    )
                  ],
                ),
              ))
            ],
          ),
        ),
      ),
    );
  }

  ///  商品按钮
  Widget _buildProductButton(OrderInfoItems orderItem, int index) {
    OrderDetailProductButton tempButton = _orderController
        .getDetailProductButton(orderDetailEntity, orderItem, orderBelongTo);
    if (tempButton == OrderDetailProductButton.after) {
      return DSButton(
        onPress: () {
          Get.toNamed<dynamic>(OrderPageKeys.orderAfterAction,
              arguments: OrderAfterActiveProps(
                  orderInfo: orderDetailEntity, index: index));
        },
        type: DSButtonType.primary,
        text: '发起售后',
      );
    } else if (tempButton == OrderDetailProductButton.cancle) {
      return DSButton(
        onPress: () {
          _orderDetailAfter.cancelAfter();
        },
        type: DSButtonType.primary,
        text: '取消申请',
      );
    }
    return const SizedBox();
  }

  /// 订单的价格数据
  Widget _buildOderPriceInfo() {
    final String totalPrice = _orderController.getTotalPrice();
    final String carriage = _orderController.getCarriagePrice();
    final String orderTotalPrice =
        _orderController.getFinalPrice()['orderTotalPrice'] ?? '';
    final String payTotalPrice =
        _orderController.getFinalPrice()['payTotalPrice'] ?? '';
    final String discountsCoupons = _orderController.getDiscountsCoupons();
    final String vipCoupons = _orderController.getVipCoupons();
    final String balance = _orderController.getBalance();
    final double spacing = Get.context!.wbSize.s12;
    return Column(
      children: [
        Container(
          padding: EdgeInsets.only(bottom: DSCommonStyles.spacingSm),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: DSColors.color_F8)),
          ),
          // height: 105,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              PriceRow(
                name: '商品总价',
                value: totalPrice,
                isShowLine: false,
              ),
              SizedBox(
                height: spacing,
              ),
              PriceRow(name: '商品运费', value: carriage, isShowUnit: true),
              SizedBox(
                height: spacing,
              ),
              PriceRow(name: '分享优惠', value: discountsCoupons),
              SizedBox(
                height: spacing,
              ),
              PriceRow(name: '使用券', value: vipCoupons),
              SizedBox(
                height: spacing,
              ),
              PriceRow(name: '预充值抵扣', value: balance),
            ],
          ),
        ),
        SizedBox(
          height: 90,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '实付金额',
                    style: Get.context!.t14.fw500.color_27292b(Get.context!),
                  ),
                  Row(
                    children: [
                      Text(
                        '￥',
                        style:
                            Get.context!.t12.fw500.color_27292b(Get.context!),
                      ),
                      Text(
                        payTotalPrice,
                        style:
                            Get.context!.t14.fw500.color_27292b(Get.context!),
                      ),
                    ],
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '订单总额',
                    style: Get.context!.t14.fw500.color_27292b(Get.context!),
                  ),
                  Row(
                    children: [
                      Text(
                        '￥',
                        style:
                            Get.context!.t12.fw500.color_27292b(Get.context!),
                      ),
                      Text(
                        orderTotalPrice,
                        style:
                            Get.context!.t14.fw500.color_27292b(Get.context!),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
}
