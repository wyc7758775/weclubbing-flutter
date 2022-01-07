import 'package:back_to_desktop/back_to_desktop.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/commons/styles/my_icon.dart';
import 'package:military_training/routes/home/bindings/home_binding.dart';
import 'package:military_training/routes/home/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:military_training/routes/home/pages/tab_home.dart';
import 'package:military_training/routes/home/pages/tab_mine.dart';
import 'package:military_training/routes/home/pages/tab_msg.dart';
import 'package:military_training/routes/home/pages/tab_study.dart';
import 'package:military_training/routes/user/controllers/user_controller.dart';
import 'package:military_training/routes/user/pages/login.dart';
import 'package:military_training/widgets/page_widget.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';
import 'package:get/get.dart';
import 'package:military_training/widgets/navigator_ex.dart';

export 'package:military_training/routes/home/bindings/home_binding.dart';
export 'package:military_training/routes/home/constants/page_keys.dart';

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
    {
      "title": "首页",
      "icon": MyIcon.icon_home_outline,
      "icon_p": MyIcon.icon_home
    },
    {"title": "消息", "icon": MyIcon.icon_msg_outline, "icon_p": MyIcon.icon_msg},
    {
      "title": "学习",
      "icon": MyIcon.icon_learn_outline,
      "icon_p": MyIcon.icon_learn
    },
    {
      "title": "我的",
      "icon": MyIcon.icon_mine_outline,
      "icon_p": MyIcon.icon_mine
    },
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
    _tabController!.addListener(() {
      _currentIndex(_tabController!.index);
    });
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.color_white;
    return PageWidget(
      showAppBar: false,
      onWillPop: _handlePop,
      body: getContent(),
      onStart: () {
        Future.delayed(const Duration(seconds: 1), () {
          if (!UserController.instance.isLogin) {
            const Navigator().pushRoute<dynamic>(context, const Login());
          }
        });
      },
      onResume: () {
        Future.delayed(const Duration(seconds: 1), () {
          if (!UserController.instance.isLogin) {
            const Navigator().pushRoute<dynamic>(context, const Login());
          }
        });
      },
      bottomNavigationBar: getBottomNavigationBar(),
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
        showUnselectedLabels: true,
        unselectedItemColor:
            Theme.of(context).textTheme.bodyText1?.color, //DSColors.title,
        selectedItemColor: DSColors.primaryColor,
        items: titles.asMap().keys.map((index) {
          return BottomNavigationBarItem(
            icon: _currentIndex.value == index
                ? Icon(
                    titles[index]["icon_p"] as IconData,
                  )
                : Icon(
                    titles[index]["icon"] as IconData,
                  ),
            label: titles[index]["title"].toString(),
          );
        }).toList(),
        currentIndex: _currentIndex.value,
        onTap: (int index) {
          setState(() {
            _currentIndex(index);
            _tabController!.index = index;
          });
        },
      );
    });
  }

  /// 安卓物理按键返回
  void _handlePop() {
    BackToDesktop.backToDesktop();
  }
}
