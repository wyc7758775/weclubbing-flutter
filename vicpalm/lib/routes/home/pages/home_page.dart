import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/home/bindings/home_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

// import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_text_font_page.dart';
// import 'package:com_weclubbing_vicpalm/routes/sign/pages/sign_in_wechat.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_iconfont_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/user_tab_page.dart';

/// 主页界面
@GetXRouteGetPage(name: HomePageKeys.home, binding: HomeBinding)
class HomePage extends StatefulWidget {
  /// 构造
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

///
class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  /// 控制器
  final _homeController = Get.find<HomeController>();

  /// 标签控制器
  late TabController _tabController;

  /// 标签页列表
  final List<Widget> _tabBarViewList = [
    const HomeTabPage(),
    const CardHomeTabPage(),
    const IMHomeTabPage(),
    const UserHomeTabPage(),
    const HomeTabIconfontPage(),
    // const HomeTabTextFontPage(),
    // const SignInWechatPage(),
  ];

  /// 标签栏列表
  final _tabBarList = <DSTabBarTab>[
    const DSTabBarTab(
      text: '首页',
      icon: DSIcon(icon: Iconfont.iconHome, size: 24),
      iconMargin: EdgeInsets.only(bottom: 2.0),
    ),
    const DSTabBarTab(
      text: '名片',
      icon: DSIcon(icon: Iconfont.iconIDcar, size: 24),
      iconMargin: EdgeInsets.only(bottom: 2.0),
    ),
    const DSTabBarTab(
      text: '消息',
      icon: DSIcon(icon: Iconfont.iconMessage, size: 24),
      iconMargin: EdgeInsets.only(bottom: 2.0),
    ),
    const DSTabBarTab(
      text: '我的',
      icon: DSIcon(icon: Iconfont.iconMine, size: 24),
      iconMargin: EdgeInsets.only(bottom: 2.0),
    ),
    const DSTabBarTab(
      text: '图标',
      icon: DSIcon(icon: Iconfont.iconWorkbench, size: 24),
      iconMargin: EdgeInsets.only(bottom: 2.0),
    ),
    // const DSTabBarTab(text: '字体', icon: Icon(Icons.home)),
    // const DSTabBarTab(text: '登录', icon: Icon(Icons.home)),
  ];

  ///
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabBarList.length, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          DSTabBarView(
            controller: _tabController,
            physics: const NeverScrollableScrollPhysics(),
            children: _tabBarViewList,
          ),
          Container(
            margin: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
            decoration: BoxDecoration(
              color: CustomTheme.white,
              borderRadius: BorderRadius.circular(32),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x29000000),
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            clipBehavior: Clip.hardEdge,
            child: DSTabBarTheme.merge(
              data: DSTabBarThemeData(
                indicatorColor: CustomTheme.white,
                labelColor: CustomTheme.primary,
                labelStyle: CustomTheme.subheadline
                    .copyWith(color: CustomTheme.primary),
                unselectedLabelColor: CustomTheme.black2,
                unselectedLabelStyle:
                    CustomTheme.subheadline.copyWith(color: CustomTheme.black2),
              ),
              child: DSTabBar(
                controller: _tabController,
                tabs: _tabBarList,
                indicatorWeight: 0,
                onTap: _handleTabBarTap,
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: Obx(
      //   () => BottomNavigationBar(
      //     currentIndex: currentIndex,
      //     type: BottomNavigationBarType.fixed,
      //     selectedItemColor: Theme.of(context).primaryColor,
      //     unselectedItemColor: Colors.black,
      //     items: tabBarList,
      //     onTap: _handleTabBarTap,
      //   ),
      // ),
      // floatingActionButtonLocation: CustomFloatingActionButtonLocation(
      //     FloatingActionButtonLocation.startDocked, -20, -100),
      // floatingActionButton: Container(
      //   width: 80,
      //   height: 60,
      //   padding: const EdgeInsets.only(left: 20),
      //   decoration: BoxDecoration(
      //     borderRadius: const BorderRadius.only(
      //         topRight: Radius.circular(30), bottomRight: Radius.circular(30)),
      //     color: DSColors.white.withOpacity(0.7),
      //   ),
      //   child: Obx(() {
      //     final int userRole = Get.find<UserController>().userRole;
      //     return DSTouchable(
      //       onPress: () {
      //         if (userRole == 0) {
      //           Get.find<UserController>().userRole = 1;
      //         } else {
      //           Get.find<UserController>().userRole = 0;
      //         }
      //       },
      //       child: Container(
      //         width: 60,
      //         height: 60,
      //         decoration: BoxDecoration(
      //             borderRadius: const BorderRadius.all(Radius.circular(30)),
      //             color: DSColors.primaryColor,
      //             border: Border.all(color: DSColors.white)),
      //         child: Center(
      //           child: Column(
      //             mainAxisAlignment: MainAxisAlignment.center,
      //             children: [
      //               Icon(
      //                 userRole == 1 ? Icons.shopping_bag : Icons.home,
      //                 color: DSColors.white,
      //                 size: 30,
      //               ),
      //               DSText(
      //                 data: userRole == 1 ? "经营模式" : "购物环境",
      //                 style: TextStyle(color: DSColors.white, fontSize: 10),
      //               )
      //             ],
      //           ),
      //         ),
      //       ),
      //     );
      //   }),
      // ),
    );
  }

  ///
  void _handleTabBarTap(int index) {
    if (index != _index) {
      _index = index;
    }
  }
}

///
// class CustomFloatingActionButtonLocation extends FloatingActionButtonLocation {
//   FloatingActionButtonLocation location;
//   double offsetX; // X方向的偏移量
//   double offsetY; // Y方向的偏移量
//   CustomFloatingActionButtonLocation(this.location, this.offsetX, this.offsetY);
//
//   @override
//   Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
//     Offset offset = location.getOffset(scaffoldGeometry);
//     return Offset(offset.dx + offsetX, offset.dy + offsetY);
//   }
// }
