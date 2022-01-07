import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/self_team/self_team_sell_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/self_team_sell_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/badge/badge.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 我的团队 - 销售列表 - 销售订单列表
class SellBySelfTeamSellList extends StatefulWidget {
  ///
  const SellBySelfTeamSellList({Key? key}) : super(key: key);

  @override
  _SellBySelfTeamSellListState createState() => _SellBySelfTeamSellListState();
}

class _SellBySelfTeamSellListState extends State<SellBySelfTeamSellList>
    with AutomaticKeepAliveClientMixin {
  ///
  final _sellBySelfTeamPageController =
      Get.find<SellBySelfTeamPageController>();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        _headerBuild(),
        _buildDSList(),
      ],
    );
  }

  Widget _buildDSList() {
    return Expanded(
      child: DSList<BusinessTeamOrderListList>.list(
        listController: _sellBySelfTeamPageController.listController,
        requestNetworkData: (int index) async {
          return _sellBySelfTeamPageController.getSellList(index, 20);
        },
        itemBuilder: _itemBuilder,
      ),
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

  Widget _headerBuild() {
    return Container(
      padding: EdgeInsets.all(
        context.wbSize.s12,
      ),
      color: context.color_white,
      child: Column(
        children: [
          _buildStatusBar(),
          SizedBox(
            height: context.wbSize.s8,
          ),
          _buildTableTitle(),
        ],
      ),
    );
  }

  Widget _buildStatusBar() {
    final _activeColor = context.color_primary;
    final _defaultColor = context.color_f1f2f5;
    final _activeTextColor = context.color_white;
    final _defaultTextColor = context.color_27292b;
    return Obx(
      () => Row(
        children: [
          DSTouchable(
            onPress: () {
              _sellBySelfTeamPageController.switchTag('0');
            },
            child: DSBadge(
              content: '进行中',
              color: _sellBySelfTeamPageController.isFinish == '0'
                  ? _activeColor
                  : _defaultColor,
              textStyle: context.t13.fw400.copyWith(
                color: _sellBySelfTeamPageController.isFinish == '0'
                    ? _activeTextColor
                    : _defaultTextColor,
              ),
            ),
          ),
          SizedBox(
            width: context.wbSize.s12,
          ),
          DSTouchable(
            onPress: () {
              _sellBySelfTeamPageController.switchTag('1');
            },
            child: DSBadge(
              content: '已完成',
              color: _sellBySelfTeamPageController.isFinish == '1'
                  ? _activeColor
                  : _defaultColor,
              textStyle: context.t13.fw400.copyWith(
                color: _sellBySelfTeamPageController.isFinish == '1'
                    ? _activeTextColor
                    : _defaultTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableTitle() {
    final fontStyle = context.t13.color_858c96(context).fw400;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 164,
          child: Text(
            '商品名称',
            style: fontStyle,
          ),
        ),
        SizedBox(
          width: 130,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                '价格',
                style: fontStyle,
              ),
              Text(
                '数量',
                style: fontStyle,
              ),
              Text(
                '提成',
                style: fontStyle,
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
