import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// 订单详情 - 商品详情
class OrderDetailProduct extends StatelessWidget {
  ///
  OrderDetailProduct({Key? key, required this.orderDetailEntity})
      : super(key: key);

  ///
  final OrderInfoEntity orderDetailEntity;

  ///
  final _orderController = Get.find<OrderController>();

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
          _buildOderPriceInfo()
        ],
      ),
    );
  }

  /// 商家管理
  Widget _buildMerchantInfo() {
    Map<String, String> merchantInfo = _orderController.getMerchantInfo();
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
    List<Widget> tempBaseInfo = [];
    for (var element in _orderController.orderInfoEntity.items) {
      tempBaseInfo.add(_buildOrderBaseInfo(element));
    }
    return Column(
      children: tempBaseInfo,
    );
  }

  /// 商品基本信息
  Widget _buildOrderBaseInfo(OrderInfoItems orderItem) {
    final String fileJson = orderItem.eventFileUrls[0];
    final Map<String, dynamic> file =
        json.decode(fileJson) as Map<String, dynamic>;
    final String eventImage = file['illustration'][0] as String;

    final String price = Util.getPriceInFen2yuan(orderItem.price.toString());
    final String skuName = orderItem.skuName;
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
                  width: 100,
                  height: 100,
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
                    TagTypeGoods(
                      typeCode: orderDetailEntity.items[0].typeCode,
                      addressType: orderDetailEntity.addressType,
                      goodsPay: orderDetailEntity.items[0].eventTypeCode,
                    ),
                  ],
                ),
              ))
            ],
          ),
        ),
      ),
    );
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
              _buildRow('商品总价', totalPrice),
              SizedBox(
                height: DSCommonStyles.spacingXs,
              ),
              _buildRow('商品运费', carriage, carriage == '免邮'),
              SizedBox(
                height: DSCommonStyles.spacingXs,
              ),
              _buildRow('分享优惠', discountsCoupons),
              SizedBox(
                height: DSCommonStyles.spacingXs,
              ),
              _buildRow('使用券', vipCoupons),
              SizedBox(
                height: DSCommonStyles.spacingXs,
              ),
              _buildRow('预充值抵扣', balance),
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
                  DSText(
                    data: "实付金额",
                    style: TextStyle(fontSize: 14, color: DSColors.black3),
                  ),
                  DSText(
                    data: "￥$payTotalPrice",
                    style: TextStyle(fontSize: 14, color: DSColors.black3),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSText(
                    data: "订单总额",
                    style: TextStyle(fontSize: 14, color: DSColors.black3),
                  ),
                  DSText(
                    data: "￥$orderTotalPrice",
                    style: TextStyle(fontSize: 14, color: DSColors.black3),
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }

  /// 公共组件
  Widget _buildRow(String name, String value, [bool isShowUnit = false]) {
    final String data = isShowUnit ? value : '-￥$value';
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        DSText(
          data: name,
          style: TextStyle(fontSize: 12, color: DSColors.black9),
        ),
        DSText(
          data: data,
          style: TextStyle(fontSize: 12, color: DSColors.black9),
        ),
      ],
    );
  }
}
