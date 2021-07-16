import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/home_tab_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/address_book_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/my_card_page.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/pages/setting_page.dart';
import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 主页名片标签页
@GetXRouteGetPage(name: CardPageKeys.card, binding: HomeTabBinding)
class CardHomeTabPage extends GetView<UserController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  late TabController _tabController;

  final List<Tab> _appBarList = <Tab>[
    const Tab(
      text: "我的名片",
    ),
    const Tab(
      text: "通讯录",
    ),
  ];

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: DSColors.white,
          title: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Padding(
              padding: const EdgeInsets.all(0),
              child: Row(
                children: [
                  Expanded(
                    flex: 0,
                    child: DSTouchable(
                      onPress: () {
                        Get.toNamed<dynamic>(CardPageKeys.browsingRecords);
                      },
                      onLongPress: (){
                        Get.toNamed<dynamic>(SettingPageKeys.setting);
                      },
                      child: Icon(
                        Icons.access_time,
                        color: DSColors.black,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      // color: Colors.red,
                      child: TabBar(
                        tabs: _appBarList,
                        isScrollable: true,
                        labelColor: DSColors.color_5ABDFF,
                        indicatorColor: DSColors.color_5ABDFF,
                        unselectedLabelColor: DSColors.black,
                        // controller: _tabController,
                        // indicatorWeight: 0,
                        // indicatorSize: TabBarIndicatorSize.tab,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 0,
                    child: Row(
                      children: [
                        Icon(
                          Icons.search,
                          color: DSColors.black,
                        ),
                        SizedBox(
                          width: 17,
                        ),
                        Icon(
                          Icons.add_circle_outline,
                          color: DSColors.black,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            MyCartPage(),
            AddressBookPage(),
          ],
        ),
      ),
    );
  }
}
