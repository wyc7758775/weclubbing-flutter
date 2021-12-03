import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/module_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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

    return _buildAddress(context);
  }

  Widget _buildAddress(BuildContext context) {
    String currentType =
        Util.getGoodsTypeText(orderDetailEntity.items![0].typeCode ?? '');
    bool isOnline = orderDetailEntity.items![0].typeCode == 'logistics' &&
        orderDetailEntity.addressType == 'user';
    if (currentType == 'VirtualProduct' || !isOnline) {
      return _buildSeriveAddress();
    }
    return _buildLogisticsAddress(context);
  }

  /// 物流地址
  Widget _buildLogisticsAddress(BuildContext context) {
    Map<String, String> data = _orderController.getAddressByEntityLogistics();
    return ModuleBox(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: context.wbSize.s12),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(width: 0.5, color: context.color_f1f2f5),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: context.color_primary,
                  size: context.wbSize.iconSize20,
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
                        style: context.t14.fw700.color_27292b(context),
                      ),
                      SizedBox(
                        height: context.wbSize.s10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: DSText(
                              data: data['addr'],
                              style: Get.context!.t13.fw500
                                  .color_27292b(Get.context!),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: context.wbSize.s12,
          ),
          SizedBox(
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
                      color: context.color_primary,
                      size: context.wbSize.iconSize20,
                    ),
                    SizedBox(
                      width: context.wbSize.s6,
                    ),
                    DSText(
                        data: "一键复制",
                        style: context.t14.fw500.color_primary(context))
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
    return ModuleBox(
      child: Row(
        children: [
          Icon(
            Icons.location_on_outlined,
            color: Get.context!.color_primary,
            size: Get.context!.wbSize.iconSize20,
          ),
          SizedBox(
            width: Get.context!.wbSize.s10,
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
                SizedBox(
                  height: Get.context!.wbSize.s8,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        currentData['addr'] ?? '',
                        style:
                            Get.context!.t13.fw500.color_27292b(Get.context!),
                      ),
                    ),
                    SizedBox(
                      width: Get.context!.wbSize.s24,
                    ),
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
