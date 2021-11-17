import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 订单详情 - 地址
class OrderDetailAddress extends StatelessWidget {
  ///
  OrderDetailAddress(
      {Key? key, required this.orderDetailEntity, required this.orderBelongTo})
      : super(key: key);

  ///
  final OrderInfoEntity orderDetailEntity;

  ///
  final OrderBelongToType orderBelongTo;

  ///
  final _orderController = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    if (orderDetailEntity.items!.isEmpty) {
      return const SizedBox();
    }
    // todo: 等待封装,或者转化思路
    final String currentTypeCode =
        Util.getGoodsTypeText(orderDetailEntity.items![0].typeCode ?? '');
    bool isShowUserInfo = orderDetailEntity.addressType == 'merchant' &&
            orderDetailEntity.status! > 1 ||
        currentTypeCode == 'VirtualProduct' ||
        orderBelongTo == OrderBelongToType.business;

    final double height = isShowUserInfo ? 0 : 15;
    return Stack(
      children: [
        Container(
          height: height,
          color: DSColors.primaryColor,
        ),
        _buildAddress()
      ],
    );
  }

  Widget _buildAddress() {
    String currentType =
        Util.getGoodsTypeText(orderDetailEntity.items![0].typeCode ?? '');
    bool isOnline = orderDetailEntity.items![0].typeCode == 'logistics' &&
        orderDetailEntity.addressType == 'user';
    if (currentType == 'VirtualProduct' || !isOnline) {
      return _buildSeriveAddress();
    }
    return _buildLogisticsAddress();
  }

  /// 物流地址
  Widget _buildLogisticsAddress() {
    Map<String, String> data = _orderController.getAddressByEntityLogistics();
    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: DSColors.primaryColor,
                  size: 20,
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DSText(
                        data: "${data['name']} ${data['phone']}",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: DSColors.black),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                              child: DSText(
                            data: data['addr'],
                            style:
                                TextStyle(fontSize: 12, color: DSColors.black),
                          ))
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: 45,
            child: Center(
              child: DSTouchable(
                onPress: () {
                  Clipboard.setData(ClipboardData(
                      text:
                          '${data['name']} ${data['phone']} ${data['addr']}'));
                  DSToast.show(text: "复制成功");
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.library_add_outlined,
                      color: DSColors.primaryColor,
                      size: 25,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    DSText(
                      data: "一键复制",
                      style:
                          TextStyle(fontSize: 14, color: DSColors.primaryColor),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 核销地址
  Widget _buildSeriveAddress() {
    Map<String, String> entityData =
        _orderController.getAddressByEntityLogistics();
    Map<String, String> virtualAddress =
        _orderController.getAddressByVirtualLogistics();

    String currentGoodsType =
        Util.getGoodsTypeText(orderDetailEntity.items![0].typeCode ?? '');
    Map<String, String> currentData =
        currentGoodsType == 'VirtualProduct' ? virtualAddress : entityData;
    String finalName = currentGoodsType == 'VirtualProduct' ? '活动地址' : '核销地址';
    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Row(
        children: [
          Icon(
            Icons.location_on_outlined,
            color: DSColors.primaryColor,
            size: 20,
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  finalName,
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
                      data: currentData['addr'],
                      style: TextStyle(fontSize: 12, color: DSColors.black),
                    )),
                    DSTouchable(
                        onPress: () {
                          Get.toNamed<dynamic>(
                              CompanyPageKeys.merchantNavigation,
                              parameters: {
                                "name": '导航地址',
                                "lat": currentData['lat'].toString(),
                                "lng": currentData['lng'].toString(),
                                "address": currentData['addr'].toString()
                              });
                        },
                        child: const Text('导航'))
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
