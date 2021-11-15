import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// 订单详情 - 备注
/// todo： 备注这里返回的数据格式似乎有点不一样呀
class OrderDetailMemo extends StatelessWidget {
  ///
  const OrderDetailMemo({Key? key, required this.orderDetailEntity})
      : super(key: key);

  ///
  final OrderInfoEntity orderDetailEntity;

  @override
  Widget build(BuildContext context) {
    if (orderDetailEntity.customerOrderMemo!.isEmpty) {
      return const SizedBox();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 45,
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_F8)),
            ),
            child: Row(
              children: [
                DSText(
                  data: "备注",
                  style: TextStyle(color: DSColors.black, fontSize: 16),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              orderDetailEntity.customerOrderMemo!,
              textAlign: TextAlign.left,
              style: const TextStyle(color: Colors.black),
            ),
          )
        ],
      ),
    );
  }
}
