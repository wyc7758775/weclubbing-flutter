import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/merchant_clerk.dart';
import 'package:flutter/material.dart';

///  直播间商品视图
class LiveProductsView extends StatelessWidget {
  ///
  const LiveProductsView({Key? key, required this.merchantList, this.type})
      : super(key: key);

  ///  商家列表
  final List<MerchantClerk> merchantList;

  ///  分类
  final EventTypesEntity? type;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12), topRight: Radius.circular(12))),
      child: merchantList.isNotEmpty
          ? Container(width: 100, height: 100, color: DSColors.red)
          : Container(width: 100, height: 100, color: DSColors.black),
    );
  }
}
