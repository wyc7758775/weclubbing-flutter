import 'package:back_to_desktop/back_to_desktop.dart';
import 'package:military_training/routes/home/bindings/home_binding.dart';
import 'package:military_training/routes/home/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:military_training/routes/home/pages/tab_home.dart';
import 'package:military_training/routes/home/pages/tab_mine.dart';
import 'package:military_training/routes/home/pages/tab_msg.dart';
import 'package:military_training/routes/home/pages/tab_study.dart';

export 'package:military_training/routes/home/bindings/home_binding.dart';
export 'package:military_training/routes/home/constants/page_keys.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';
import 'package:get/get.dart';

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
  final _currentIndex = 0.obs;

  TabController? _tabController;

  final titles = [
    {"title": "首页", "icon": Icons.home_outlined},
    {"title": "消息", "icon": Icons.library_books},
    {"title": "学习", "icon": Icons.menu_book_outlined},
    {"title": "我的", "icon": Icons.person_outlined},
  ];

  final views = [
    const TabHome(),
    const TabMsg(),
    const TabStudy(),
    const TabMine()
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: titles.length, vsync: this);
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _handlePop,
      child: Scaffold(
        body: getContent(),
        bottomNavigationBar: getBottomNavigationBar(),
      ),
    );
  }

  Widget getContent() {
    return TabBarView(
      controller: _tabController,
      children: views,
    );
  }

  Widget getBottomNavigationBar() {
    return Obx(() {
      return BottomNavigationBar(
        items: titles.asMap().keys.map((index) {
          return BottomNavigationBarItem(
            icon: Icon(
              titles[index]["icon"] as IconData,
              color: context.color_black_40,
            ),
            label: titles[index]["title"].toString(),
          );
        }).toList(),
        currentIndex: _currentIndex.value,
        fixedColor: context.color_primary,
        onTap: (int index) {
          setState(() {
            _currentIndex(index);
          });
        },
      );
    });
  }

  /// 安卓物理按键返回
  Future<bool> _handlePop() async {
    BackToDesktop.backToDesktop();
    return false;
  }
}
