import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/module_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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

    return ModuleBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_F8)),
            ),
            padding: EdgeInsets.only(bottom: context.wbSize.s12),
            child: Row(
              children: [
                DSText(
                  data: "备注",
                  style: context.t14.fw500.color_27292b(context),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: context.wbSize.s12),
            child: Text(
              orderDetailEntity.customerOrderMemo ?? '没有填写备注',
              textAlign: TextAlign.left,
              style: const TextStyle(color: Colors.black),
            ),
          )
        ],
      ),
    );
  }
}
