import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_item_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

///
class OrderItem extends StatelessWidget {
  /// orderitem 控制器
  final _orderItemController = Get.put(OrderItemController());

  ///用户控制器
  final _userController = UserController();

  ///
  OrderItem({Key? key, required this.order}) : super(key: key);

  ///
  final OrderInfoEntity order;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMerchantInfo(),
          _buildGoodsInfo(),
          _buildFinalPrice(),
          _buildOptions()
        ],
      ),
    );
  }

  /// 头部企业信息和订单已完成情况
  Widget _buildMerchantInfo() {
    final String companyImage = order.onshelfStore.bgUrls[0];
    final String companyName = order.onshelfStore.name;
    final OrderInfoItems orderItems = order.items[0];

    final String orderStatusText = _orderItemController
        .getOrderStatusText(
            status: order.status,
            addressType: order.addressType,
            endPayTime: order.endPayTime.toDouble(),
            isSigned: order.isSigned,
            dueTime: order.dueTime,
            onshelfStoreCode: order.onshelfStoreCode,
            merchantCode: _userController.userInfo.merchantCode,
            storeCode: order.storeCode,
            trackingNumberExist: order.trackingNumberExist,
            typeCode: orderItems.typeCode)['tagText']
        .toString();

    return SizedBox(
      height: 50,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(6)),
            child: Image.network(
              companyImage,
              width: 20,
              height: 20,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: DSText(
                data: companyName,
                style: TextStyle(fontSize: 15, color: DSColors.black),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          DSText(
            data: orderStatusText,
            style: TextStyle(color: DSColors.black9, fontSize: 14),
          ),
        ],
      ),
    );
  }

  /// 订单商品信息
  Widget _buildGoodsInfo() {
    final OrderInfoItems items = order.items[0];
    final Map _goodsImages = json.decode(
      items.productFileUrls[0].toString(),
    ) as Map;
    final List images = _goodsImages["illustration"] as List;
    final String goodsImage = images[0].toString();
    final String goodsName = items.productName;
    final String goodsSku = items.skuName;
    final String num = items.num.toString();
    final String price = (items.price / 100).toDouble().toString();
    return IntrinsicHeight(
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            child: Image.network(
              goodsImage,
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
                          data: goodsName,
                          style:
                              TextStyle(fontSize: 14, color: DSColors.black3),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )),
                        SizedBox(
                          width: DSCommonStyles.spacingSm,
                        ),
                        DSText(
                          data: "￥$price",
                          style:
                              TextStyle(fontSize: 14, color: DSColors.black3),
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
                            data: goodsSku,
                            overflow: TextOverflow.ellipsis,
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black9),
                          ),
                        ),
                        SizedBox(
                          width: DSCommonStyles.spacingSm,
                        ),
                        DSText(
                          data: "X$num",
                          style:
                              TextStyle(fontSize: 14, color: DSColors.black9),
                        ),
                      ],
                    ),
                  ],
                ),
                TagTypeGoods(
                  typeCode: order.items[0].typeCode,
                  addressType: order.addressType,
                  goodsPay: order.items[0].eventTypeCode,
                ),
              ],
            ),
          ))
        ],
      ),
    );
  }

  /// 价格 件数 总结
  Widget _buildFinalPrice() {
    final OrderInfoItems items = order.items[0];
    final String subtotal = (items.totalPrice / 100).toDouble().toString();
    final String total = (order.totalPrice / 100).toDouble().toString();
    final String count = order.count.toString();
    final String carriage = order.carriage == 0
        ? "包邮"
        : (order.carriage / 100).toDouble().toString();
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.5),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: DSColors.color_E5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          DSText(
            data: "共$count件",
            style: TextStyle(fontSize: 14, color: DSColors.black9),
          ),
          const SizedBox(
            width: 10,
          ),
          DSText(
            data: "运费：$carriage",
            style: TextStyle(fontSize: 14, color: DSColors.black9),
          ),
          const SizedBox(
            width: 10,
          ),
          Row(
            children: [
              DSText(
                data: "需付：",
                style: TextStyle(fontSize: 14, color: DSColors.black9),
              ),
              DSText(
                data: "￥$total",
                style: TextStyle(fontSize: 16, color: DSColors.color_FF6300),
              )
            ],
          )
        ],
      ),
    );
  }

  /// 底部主要功能按钮button
  Widget _buildOptions() {
    return SizedBox(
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
                    border: Border.all(color: DSColors.primaryColor),
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                  ),
                  child: Center(
                    child: DSText(
                      data: "联系卖家",
                      style:
                          TextStyle(fontSize: 12, color: DSColors.primaryColor),
                    ),
                  ),
                ),
              )),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: order.status == 3
                    ? Container(
                        height: 30,
                        decoration: BoxDecoration(
                          border: Border.all(color: DSColors.black9),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(15)),
                        ),
                        child: Center(
                          child: DSText(
                            data: "删除",
                            style:
                                TextStyle(fontSize: 12, color: DSColors.black9),
                          ),
                        ),
                      )
                    : Container(),
              ),
            ],
          )),
        ],
      ),
    );
  }
}
