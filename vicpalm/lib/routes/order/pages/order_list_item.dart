import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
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

  final _orderController = OrderController();

  ///
  OrderItem({Key? key, required this.order, required this.listController})
      : super(key: key);

  ///
  final OrderInfoEntity order;

  ///
  final DSListController<OrderInfoEntity> listController;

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
          _buildAddress(),
          buildOptions()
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
        child: DSTouchable(
          onPress: () {
            Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
                arguments: order.storeCode);
          },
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
        ));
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
    final String price = Util.getPriceInFen2yuan(items.price.toString());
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
    final String total = Util.getPriceInFen2yuan(order.totalPrice.toString());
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

  /// 核销地址
  Widget _buildAddress() {
    if (order.addressType != 'merchant') {
      return const SizedBox();
    }
    final String companyName = order.onshelfStore.name;
    final String address = order.address;
    final String lat = order.lat.toString();
    final String lng = order.lng.toString();
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
      child: DSTouchable(
        onPress: () async {
          Get.toNamed<dynamic>(CompanyPageKeys.merchantNavigation, parameters: {
            "name": companyName,
            "lat": lat,
            "lng": lng,
            "address": address
          });
        },
        child: Row(
          verticalDirection: VerticalDirection.up,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Icon(
              Icons.location_on_outlined,
              color: DSColors.primaryColor,
              size: 20,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('核销地址', style: TextStyle(color: Colors.black)),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: 250,
                  child: Text(address,
                      overflow: TextOverflow.ellipsis,
                      softWrap: false,
                      style: const TextStyle(color: Colors.black)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 底部主要功能按钮button
  /// todo: 这里有待封装
  Widget buildOptions() {
    final String couponCode = _orderController.getCouponCodes(order);
    final Map<String, Widget> userButtons = {
      'emptyView': const SizedBox(
        width: 80,
      ),
      'imUser': const DSButton(
          type: DSButtonType.primary, size: DSButtonSize.medium, text: '联系卖家'),
      'imMerchant': const DSButton(size: DSButtonSize.medium, text: '联系商家'),
      'delete': DSButton(
          onPress: () async {
            DSDialog.show(
                titleText: '删除该订单',
                messageText: '删除该订单后不会留存有记录',
                onConfirm: () async {
                  final loadingFn = DSToast.show(type: DSToastType.loading);
                  try {
                    await _orderController.delete(order);
                  } catch (error, stackTrace) {
                    Logger().debug(
                      'deleteOrder',
                      error: error,
                      stackTrace: stackTrace,
                    );
                  } finally {
                    listController.refresh();
                    await loadingFn();
                  }
                });
            // await Future<void>.delayed(const Duration(seconds: 1));
          },
          size: DSButtonSize.medium,
          text: '删除'),
      'pay': const DSButton(
          type: DSButtonType.primary, size: DSButtonSize.medium, text: '立即支付'),
      'cancel': DSButton(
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
                    listController.refresh();
                    await loadingFn();
                  }
                });
          },
          size: DSButtonSize.medium,
          text: '取消订单'),
      'showQr': DSButton(
          onPress: () {
            _orderController.qrShow(couponCode);
          },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '出示券码'),
      'affirmReceipt': DSButton(
          onPress: () async {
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
                    listController.refresh();
                    await loadingFn();
                  }
                });
          },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '确认收货'),
      'evidence': const DSButton(
          type: DSButtonType.primary, size: DSButtonSize.medium, text: '上传凭证'),
      'damage': const DSText(data: '退款将被扣除违约金'),
      'payment': const Expanded(
        child: Text(
          '该定金商品不可退款',
          textAlign: TextAlign.right,
          style: TextStyle(color: Colors.red),
        ),
      ),
    };
    final OrderInfoItems orderItems = order.items[0];
    List<String> target = _orderItemController.getUserButtons(
        status: order.status,
        typeCode: orderItems.typeCode,
        addressType: order.addressType,
        isSigned: order.isSigned,
        trackingNumberExist: order.trackingNumberExist,
        returnAble: orderItems.returnAble,
        damagePrice: orderItems.damagePrice,
        onshelfStoreCode: order.onshelfStoreCode ?? '',
        storeCode: order.storeCode);
    // 虚拟商品文字的表述 为了不让其位置过于居右，所以在只有一个按钮的时候，在给加一个空按钮
    // 目的是为了按钮位置的平衡
    final extraButtons = ['damage', 'payment'];
    if (target.length < 2 && !extraButtons.contains(target[0])) {
      target.add('emptyView');
    }

    List<Widget> tempList = []; // 占位符
    userButtons.forEach((key, value) {
      if (target.contains(key)) {
        tempList.add(value);
      }
    });

    return SizedBox(
      height: 50,
      child: Row(
        children: [
          Expanded(child: Container()),
          Expanded(
              child: Row(
            // crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: tempList,
          )),
        ],
      ),
    );
  }
}
