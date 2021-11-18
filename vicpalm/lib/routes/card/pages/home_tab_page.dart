import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/home_tab_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/home_tab_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/address_book_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/my_card_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/test/test.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/pages/setting_page.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart' as getx;

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/home_tab_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// 主页名片标签页
@GetXRouteGetPage(name: CardPageKeys.card, binding: HomeTabBinding)
class CardHomeTabPage extends StatefulWidget {
  ///
  const CardHomeTabPage({Key? key}) : super(key: key);

  @override
  _CardHomeTabPageState createState() => _CardHomeTabPageState();
}

class _CardHomeTabPageState extends State<CardHomeTabPage>
    with AutomaticKeepAliveClientMixin, SingleTickerProviderStateMixin {
  @override
  bool get wantKeepAlive => true;

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 名片控制器
  final _homeTabController = Get.put(HomeTabController());

  /// 切换控制器
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
    )..addListener(() {});
  }

  final List<Tab> _appBarList = <Tab>[
    const Tab(
      text: "我的名片",
    ),
    const Tab(
      text: "通讯录",
    ),
  ];

  /// 弹出窗口
  Widget buildDsPopoverButtonView() {
    return DSButtonTheme.merge(
      data: const DSButtonThemeData(
        buttonNormalTypeBackgroundColor: Colors.transparent,
        buttonMediumSizePaddingVertical: 0,
        buttonMediumSizePaddingHorizontal: 0,
      ),
      child: DSPopoverButton(
        popoverBoxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5.0,
          )
        ],
        popoverBuilder: (context) {
          return DSPopoverActions(
            children: <Widget>[
              DSPopoverAction(
                // icon: .add,
                text: '成为合伙人',
                onPress: _homeTabController.jumpPartner,
              ),
              DSPopoverAction(
                // icon: Icons.add,
                text: '关联企业',
                onPress: _homeTabController.jumpAssociate,
              ),
              DSPopoverAction(
                // icon: Icons.qr_code_scanner,
                text: '扫一扫',
                onPress: () => _homeTabController.jumpScan(),
              ),
            ],
          );
        },
        child: Icon(
          Icons.add_circle_outline,
          color: DSColors.black,
        ),
        // builder: (BuildContext context, Function show) {
        //   return GestureDetector(
        //     onTap: ()=> show(),
        //     child: Icon(
        //       Icons.add_circle_outline,
        //       color: DSColors.black,
        //     ),
        //   );
        // },
      ),
    );
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    super.build(context);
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
                      onLongPress: () {
                        getx.Get.to<dynamic>(test());
                      },
                      onPress: () => _homeTabController.jumpBrowsingRecords(),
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
                        controller: _tabController,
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
                        GestureDetector(
                          onTap: () => _homeTabController.jumpCardSearch(
                            index: _tabController?.index ?? 0,
                          ),
                          child: Icon(
                            Icons.search,
                            color: DSColors.black,
                          ),
                        ),
                        const SizedBox(
                          width: 17,
                        ),
                        buildDsPopoverButtonView(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: const [
            MyCartPage(),
            AddressBookPage(),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
