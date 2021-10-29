import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_manage_list.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';

/// 商品管理
@GetXRouteGetPage(
    name: GoodsManagePageKeys.goodsMange, binding: GoodsManageBinding)
// ignore: must_be_immutable
class GoodsManagePage extends GetView<dynamic> {
  final List<Tab> _appBarList = <Tab>[
    const Tab(
      text: "自卖商品",
    ),
    const Tab(
      text: "代理商品",
    ),
  ];

  /// 当前页面的路由
  late String _currentPageType = '商品管理';

  @override
  Widget build(BuildContext context) {
    // 从路由上面获取到的东西
    _currentPageType = Get.parameters["pageType"] ?? '商品管理';

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: DSColors.color_F8,
        appBar: _currentPageType == '货源管理'
            ? AppBar(
                backgroundColor: DSColors.white,
                leading: BackButton(
                  color: DSColors.color_27292B,
                ),
                title: DSText(data: _currentPageType, type: DSTextType.title1))
            : AppBar(
                backgroundColor: DSColors.white,
                centerTitle: true,
                leading: BackButton(
                  color: DSColors.color_27292B,
                ),
                title: PreferredSize(
                  preferredSize: const Size.fromHeight(48),
                  child: TabBar(
                    tabs: _appBarList,
                    isScrollable: true,
                    labelColor: DSColors.primaryColor,
                    indicatorColor: DSColors.primaryColor,
                    indicatorPadding:
                        const EdgeInsets.symmetric(horizontal: 16),
                    unselectedLabelColor: DSColors.black,
                  ),
                ),
              ),
        body: _currentPageType == '货源管理'
            ? const GoodsManageList(
                goodsListType: '货源管理',
              )
            : const TabBarView(children: [
                GoodsManageList(
                  goodsListType: '自卖列表',
                ),
                GoodsManageList(
                  goodsListType: '代理列表',
                ),
              ]),
      ),
    );
  }
}
