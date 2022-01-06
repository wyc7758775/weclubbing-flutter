import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/self_team/self_team_sell_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/self_team_sell_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 我的团队 - 销售列表 - 销售订单列表
class SellBySelfTeamSellList extends StatefulWidget {
  ///
  const SellBySelfTeamSellList({Key? key}) : super(key: key);

  @override
  _SellBySelfTeamSellListState createState() => _SellBySelfTeamSellListState();
}

class _SellBySelfTeamSellListState extends State<SellBySelfTeamSellList> {
  ///

  ///
  final _sellBySelfTeamPageController =
      Get.find<SellBySelfTeamPageController>();
  @override
  Widget build(BuildContext context) {
    return DSList<BusinessTeamOrderListList>.list(
      requestNetworkData: (int index) async {
        return _sellBySelfTeamPageController.getSellList(index, 20);
      },
      itemBuilder: _itemBuilder,
    );
  }

  Widget _itemBuilder(BusinessTeamOrderListList item, int index) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: context.wbSize.s4,
      ),
      decoration: BoxDecoration(
        color: context.color_white,
        borderRadius: BorderRadius.circular(
          context.wbSize.radius12,
        ),
      ),
      child: SelfTeamSellItem(
        item: item,
      ),
    );
  }
}
