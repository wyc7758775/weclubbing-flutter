import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/self_team/self_team_sell_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/self_team_product_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
class SellBySelfTeamProductList extends StatefulWidget {
  ///
  const SellBySelfTeamProductList({Key? key}) : super(key: key);

  @override
  _SellBySelfTeamProductListState createState() =>
      _SellBySelfTeamProductListState();
}

class _SellBySelfTeamProductListState extends State<SellBySelfTeamProductList>
    with AutomaticKeepAliveClientMixin {
  ///
  final sellBySelfTeamPageController = Get.find<SellBySelfTeamPageController>();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return DSList<BusinessTeamProductListList>.waterfallFlow(
      requestNetworkData: (int index) async {
        return sellBySelfTeamPageController.getProductList(index, 20);
      },
      waterfallFlowMainAxisSpacing: context.wbSize.s8,
      waterfallFlowCrossAxisCount: 3,
      itemBuilder: _itemBuilder,
      padding: EdgeInsets.only(
        top: context.wbSize.s12,
      ),
    );
  }

  Widget _itemBuilder(BusinessTeamProductListList item, int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: context.wbSize.s4),
      decoration: BoxDecoration(
        color: context.color_white,
        borderRadius: BorderRadius.circular(
          context.wbSize.radius12,
        ),
      ),
      child: SelfTeamProduct(
        item: item,
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
