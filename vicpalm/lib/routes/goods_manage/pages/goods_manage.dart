import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_manage_list.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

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
  /// 控制器
  final _goodsManageController = Get.find<GoodsManageController>();

  final List<Tab> _appBarList = <Tab>[
    const Tab(
      text: "自卖商品1",
    ),
    const Tab(
      text: "代理商品",
    ),
  ];

  ///
  GoodsManagePage({Key? key}) : super(key: key) {
    // 默认tabIndex：0，1
    if (Get.arguments != null) {
      final dynamic tabIndex = Get.arguments['tabIndex'];
      if (tabIndex != null) {
        _goodsManageController.initTabIndex = tabIndex as int;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: _goodsManageController.initTabIndex,
      child: Scaffold(
        backgroundColor: DSColors.color_F8,
        appBar: AppBar(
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
        body: const TabBarView(children: [
          GoodsManageList(goodsListType: GoodsListType.shelf),
          GoodsManageList(
            goodsListType: GoodsListType.agent,
          ),
        ]),
      ),
    );
  }
}
