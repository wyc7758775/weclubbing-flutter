import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/address_book_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/my_card_page.dart';
import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 主页名片标签页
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
          backgroundColor: Colors.white,
          title: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Padding(
              padding: const EdgeInsets.all(0),
              child: Row(
                children: [
                  const Expanded(
                    flex: 0,
                    child: Icon(
                      Icons.add_circle_outline,
                      color: Colors.black,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      // color: Colors.red,
                      child: TabBar(
                        tabs: _appBarList,
                        isScrollable: true,
                        labelColor: const Color(0xFF2E6DFF),
                        indicatorColor: const Color(0xFF2E6DFF),
                        unselectedLabelColor: Colors.black,
                        // controller: _tabController,
                        // indicatorWeight: 0,
                        // indicatorSize: TabBarIndicatorSize.tab,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 0,
                    child: Row(
                      children: const [
                        Icon(
                          Icons.search,
                          color: Colors.black,
                        ),
                        SizedBox(
                          width: 17,
                        ),
                        Icon(
                          Icons.add_circle_outline,
                          color: Colors.black,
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
