import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_manage_list.dart';
import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商品管理
@GetXRouteGetPage(
    name: GoodsManagePageKeys.goodsMange, binding: GoodsManageBinding)
class GoodsManagePage extends GetView<dynamic> {
  final List<Tab> _appBarList = <Tab>[
    const Tab(
      text: "自卖商品",
    ),
    const Tab(
      text: "代理商品",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: DSColors.color_F8,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: DSColors.white,
          centerTitle: true,
          leading: BackButton(
            color: DSColors.color_27292B,
          ),
          title: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Padding(
              // color: Colors.red,
              padding: const EdgeInsets.all(0),
              child: TabBar(
                tabs: _appBarList,
                isScrollable: true,
                labelColor: DSColors.primaryColor,
                indicatorColor: DSColors.primaryColor,
                indicatorPadding: const EdgeInsets.symmetric(horizontal: 16),
                unselectedLabelColor: DSColors.black,
              ),
            ),
          ),
        ),
        body: TabBarView(children: [
          GoodsManageList(),
          const DSText(
            data: '代理商品',
          )
        ]),
      ),
    );
  }
}
