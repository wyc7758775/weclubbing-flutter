import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/home/bindings/home_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';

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
    );
  }

  ///
  void _handleBottomNavigationBarTap(int index) {
    _tabController.animateTo(index);
    _homeController.currentIndex = index;
  }
}
