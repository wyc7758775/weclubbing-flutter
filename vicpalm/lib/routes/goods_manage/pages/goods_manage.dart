import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_manage_list.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 商品管理
@GetXRouteGetPage(
  name: GoodsManagePageKeys.goodsMange,
  binding: GoodsManageBinding,
  middlewares: [
    MustSignIn,
  ],
)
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

  ///
  GoodsManagePage({Key? key}) : super(key: key) {
    final dynamic pageTypeParams = Get.parameters['pageType'] ?? '商品管理';
    _currentPageType = pageTypeParams as String;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: DSColors.color_F8,
        appBar: _currentPageType == '货源管理'
            ? DSNavBar(title: Text(_currentPageType,
            style: const TextStyle(
                color: CustomTheme.naviBarTitleColor, //设置字体颜色
                fontSize: CustomTheme.fontSize18,
                fontFamily: CustomTheme.fontFamily //设置字体大小ß
            )))
            : AppBar(
                backgroundColor: DSColors.white,
                centerTitle: true,
                elevation: 0,
                leading: BackButton(
                  color: DSColors.color_27292B,
                ),
                title: TabBar(
                  tabs: _appBarList,
                  isScrollable: true,
                  labelColor: DSColors.primaryColor,
                  indicatorColor: DSColors.primaryColor,
                  indicatorPadding:
                  const EdgeInsets.symmetric(horizontal: 16),
                  unselectedLabelColor: DSColors.black,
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
