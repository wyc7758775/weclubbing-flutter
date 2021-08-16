import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/home/bindings/home_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 主页界面
@GetXRouteGetPage(name: HomePageKeys.home, binding: HomeBinding)
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

///
class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  /// 控制器
  final _homeController = Get.find<HomeController>();

  /// 标签控制器
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: _homeController.tabBarList.length, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          // Obx(
          //   () =>
          TabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(),
        children: _homeController.tabBarViewList,
      ),
      // ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: _homeController.currentIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: Colors.black,
          items: _homeController.tabBarList,
          onTap: _handleBottomNavigationBarTap,
        ),
      ),
      floatingActionButtonLocation: CustomFloatingActionButtonLocation(
          FloatingActionButtonLocation.startDocked, -20, -100),
      floatingActionButton: Container(
        width: 80,
        height: 60,
        padding: const EdgeInsets.only(left: 20),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
              topRight: Radius.circular(30), bottomRight: Radius.circular(30)),
          color: DSColors.white.withOpacity(0.7),
        ),
        child: Obx(() {
          final int userRole = Get.find<UserController>().userRole;
          return DSTouchable(
            onPress: () {
              if (userRole == 0) {
                Get.find<UserController>().userRole = 1;
              } else {
                Get.find<UserController>().userRole = 0;
              }
            },
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(30)),
                  color: DSColors.primaryColor,
                  border: Border.all(color: DSColors.white)),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      userRole == 1 ? Icons.shopping_bag : Icons.home,
                      color: DSColors.white,
                      size: 30,
                    ),
                    DSText(
                      data: userRole == 1 ? "经营模式" : "购物环境",
                      style: TextStyle(color: DSColors.white, fontSize: 10),
                    )
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  ///
  void _handleBottomNavigationBarTap(int index) {
    _tabController.animateTo(index);
    _homeController.currentIndex = index;
  }
}

///
class CustomFloatingActionButtonLocation extends FloatingActionButtonLocation {
  FloatingActionButtonLocation location;
  double offsetX; // X方向的偏移量
  double offsetY; // Y方向的偏移量
  CustomFloatingActionButtonLocation(this.location, this.offsetX, this.offsetY);

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    Offset offset = location.getOffset(scaffoldGeometry);
    return Offset(offset.dx + offsetX, offset.dy + offsetY);
  }
}
