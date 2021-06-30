import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/routes/home/bindings/home_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';

import 'package:com_weclubbing_vicpalm/routes/home/pages/home_page/bottom_tab_first.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_page/bottom_tab_workbench.dart';

/// 主页界面
@GetXRouteGetPage(name: HomePageKeys.home, binding: HomeBinding)
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

///
class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  ///
  late TabController _tabController;

  ///
  int _currentIndex = 0;

  final List<Widget> tabBarViewList = [
    HomePageBottomTabFirst(),
    HomePageBottomTabWorkbench(),
  ];

  ///
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  ///
  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  ///
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(),
        children: tabBarViewList,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.black,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(label: '首页', icon: Icon(Icons.home)),
          BottomNavigationBarItem(
              label: '工作台', icon: Icon(Icons.perm_identity)),
        ],
        onTap: _handleBottomNavigationBarTap,
      ),
    );
  }

  ///
  void _handleBottomNavigationBarTap(int index) {
    _tabController.animateTo(index);
    setState(() {
      _currentIndex = index;
    });
  }
}
