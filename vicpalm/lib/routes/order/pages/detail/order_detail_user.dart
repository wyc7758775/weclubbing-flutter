import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/module_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///
class OrderDetailUserInfo extends StatelessWidget {
  ///
  const OrderDetailUserInfo(
      {Key? key, required this.orderDetailEntity, required this.orderBelongTo})
      : super(key: key);

  ///
  final OrderInfoEntity orderDetailEntity;

  /// 当前widget属于商家还是用户
  final OrderBelongToType orderBelongTo;

  @override
  Widget build(BuildContext context) {
    if (orderDetailEntity.items!.isEmpty) {
      return const SizedBox();
    }
    final String currentTypeCode =
        Util.getGoodsTypeText(orderDetailEntity.items![0].typeCode ?? '');
    Map<String, String> phones = {
      'EntityProduct': orderDetailEntity.user?.phone ?? '',
      'VirtualProduct': orderDetailEntity.phone ?? ''
    };
    Map<String, String> linkmans = {
      'EntityProduct': orderDetailEntity.user?.nickname ?? '',
      'VirtualProduct': orderDetailEntity.linkman ?? ''
    };
    String phone = phones[currentTypeCode].toString();
    String linkman = linkmans[currentTypeCode].toString();

    bool isShowUserInfo = orderDetailEntity.addressType == 'merchant' &&
            (orderDetailEntity.status ?? 0) > 1 ||
        currentTypeCode == 'VirtualProduct' ||
        orderBelongTo == OrderBelongToType.business;

    if (!isShowUserInfo) {
      return const SizedBox();
    }
    return ModuleBox(
      child: Column(
        children: [
          Row(
            children: [
              DSText(
                data: "订单用户",
                style: Get.context!.t14.color_27292b(context).fw500,
              ),
            ],
          ),
          SizedBox(
            height: Get.context!.wbSize.s4,
          ),
          Container(
            padding: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              border: Border(
                  bottom:
                      BorderSide(width: 0.5, color: Get.context!.color_f1f2f5)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                              child: Text('$linkman $phone',
                                  style: Get.context!.t13.fw500
                                      .color_27292b(context)))
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          Container(
              padding: EdgeInsets.only(top: Get.context!.wbSize.s12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  DSTouchable(
                    onPress: () {
                      launch("tel://$phone");
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_phone,
                          color: context.color_primary,
                          size: context.wbSize.iconSize20,
                        ),
                        SizedBox(
                          width: context.wbSize.s8,
                        ),
                        DSText(
                          data: "电话联系",
                          style: context.t14.fw500.color_primary(context),
                        )
                      ],
                    ),
                  ),
                  DSTouchable(
                    onPress: () {
                      Clipboard.setData(ClipboardData(text: phone));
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
                          width: context.wbSize.s8,
                        ),
                        DSText(
                          data: "一键复制",
                          style: context.t14.fw500.color_primary(context),
                        )
                      ],
                    ),
                  )
                ],
              ))
        ],
      ),
    );
  }
}
