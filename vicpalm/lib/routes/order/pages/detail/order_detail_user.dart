import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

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
    return Stack(
      children: [
        Container(
          height: 15,
          color: DSColors.primaryColor,
        ),
        Container(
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
                child: Row(
                  children: [
                    DSText(
                      data: "订单用户",
                      style: TextStyle(color: DSColors.black, fontSize: 14),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: DSColors.color_F8)),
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
                                  child: DSText(
                                data: '$linkman $phone',
                                style: TextStyle(
                                    fontSize: 12, color: DSColors.black),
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
                              color: DSColors.primaryColor,
                              size: 25,
                            ),
                            const SizedBox(
                              width: 6,
                            ),
                            DSText(
                              data: "电话联系",
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.primaryColor),
                            )
                          ],
                        ),
                      ),
                      DSTouchable(
                        onPress: () {
                          Clipboard.setData(
                              const ClipboardData(text: "我是复制内容"));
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
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.primaryColor),
                            )
                          ],
                        ),
                      )
                    ],
                  ))
            ],
          ),
        )
      ],
    );
  }
}
