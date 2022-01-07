import 'package:com_weclubbing_vicpalm/routes/card/bindings/self_team_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/sell_by_self_team_product_list.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/sell_by_self_team_sell_list.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
export 'package:com_weclubbing_vicpalm/routes/card/bindings/self_team_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

///
class SellBySelfTeamProps {
  ///
  SellBySelfTeamProps({
    required this.storeCode,
    required this.userCode,
    required this.index,
  });

  ///
  final String storeCode;

  ///
  final String userCode;

  /// 初始化tab 的index
  final int index;
}

@GetXRouteGetPage(
  name: CardPageKeys.sellListByTeam,
  binding: SelfTeamBindings,
)

/// 销售列表 by mine team
/// 关联商品列表
/// 销售订单列表
class SellBySelfTeam extends StatefulWidget {
  ///
  const SellBySelfTeam({
    Key? key,
  }) : super(key: key);

  @override
  _SellBySelfTeamState createState() => _SellBySelfTeamState();
}

class _SellBySelfTeamState extends State<SellBySelfTeam>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  /// 标签控制器
  late TabController _tabController;

  /// 标签页列表
  final List<Widget> _tabBarViewList = [
    const SellBySelfTeamProductList(),
    const SellBySelfTeamSellList(),
  ];

  /// 标头
  final _tabBarList = <Widget>[
    const DSTabBarTab(
      text: '关联商品',
    ),
    const DSTabBarTab(
      text: '销售列表',
    ),
  ];

  @override
  void initState() {
    super.initState();
    final props = Get.arguments as SellBySelfTeamProps;
    _tabController = TabController(
      initialIndex: props.index,
      length: _tabBarList.length,
      vsync: this,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return PageWidget(
      titleLabel: '销售列表',
      body: Column(
        children: [
          Container(
            color: context.color_white,
            child: DSTabBar(
              controller: _tabController,
              tabs: _tabBarList,
            ),
          ),
          Expanded(
            child: DSTabBarView(
              controller: _tabController,
              children: _tabBarViewList,
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
