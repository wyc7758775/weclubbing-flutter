import 'package:back_to_desktop/back_to_desktop.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/home/bindings/home_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_icons_page.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/home/widgets/floating_port/floating_port.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/user_tab_page.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/home/bindings/home_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';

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
  final _floatingPortDuration = const Duration(milliseconds: 250);
  late AnimationController _floatingPortAnimationController;
  late Animation<double> _floatingPortAnimation;
  late FloatingPortNotifier _floatingPortOffsetNotifier;

  Offset? _floatingPortInitOffset;

  /// 标签控制器
  late TabController _tabController;

  /// 标签页列表
  final List<Widget> _tabBarViewList = [
    const HomeTabPage(),
    const IMHomeTabPage(),
    const UserHomeTabPage(),
    if (!kReleaseMode) const HomeTabIconsPage(),
  ];

  /// 标签栏列表
  final _tabBarList = <Widget>[
    Obx(() {
      final _userController = Get.find<UserController>();
      final _isMerchantMode = _userController.isMerchantMode;
      const _workbenchTab = DSTabBarTab(
        text: '名片',
        icon: DSIcon(icon: Iconfont.iconIDcar, size: 24),
        iconMargin: EdgeInsets.only(bottom: 2.0),
      );
      const _userTab = DSTabBarTab(
        text: '首页',
        icon: DSIcon(icon: Iconfont.iconHome, size: 24),
        iconMargin: EdgeInsets.only(bottom: 2.0),
      );
      return _isMerchantMode ? _workbenchTab : _userTab;
    }),
    const DSTabBarTab(
      text: '消息',
      icon: DSIcon(icon: Iconfont.iconMessage, size: 24),
      iconMargin: EdgeInsets.only(bottom: 2.0),
    ),
    Obx(() {
      final _userController = Get.find<UserController>();
      final _isMerchantMode = _userController.isMerchantMode;
      const _workbenchTab = DSTabBarTab(
        text: '工作台',
        icon: DSIcon(icon: Iconfont.iconWorkbench, size: 24),
        iconMargin: EdgeInsets.only(bottom: 2.0),
      );
      const _userTab = DSTabBarTab(
        text: '我的',
        icon: DSIcon(icon: Iconfont.iconMine, size: 24),
        iconMargin: EdgeInsets.only(bottom: 2.0),
      );
      return _isMerchantMode ? _workbenchTab : _userTab;
    }),
    if (!kReleaseMode)
      const DSTabBarTab(
        text: '图标',
        icon: DSIcon(icon: Iconfont.iconMessage, size: 24),
        iconMargin: EdgeInsets.only(bottom: 2.0),
      ),
  ];

  ///
  int _index = 0;

  @override
  void initState() {
    _floatingPortAnimationController =
        AnimationController(duration: _floatingPortDuration, vsync: this);
    _floatingPortAnimation =
        Tween(begin: 0.0, end: 1.0).animate(_floatingPortAnimationController);
    _tabController = TabController(length: _tabBarList.length, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _query = MediaQuery.of(context);
    final _safe = MediaQuery.of(context).padding.bottom;
    final _height = _query.size.height;
    if (_floatingPortInitOffset == null) {
      _floatingPortInitOffset =
          Offset(0, _height - (_safe + 64 + 24 + 28) - 56);
      _floatingPortOffsetNotifier =
          FloatingPortNotifier(_floatingPortInitOffset!);
    }
    return WillPopScope(
      onWillPop: _handlePop,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Stack(
          alignment: Alignment.bottomLeft,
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
                  unselectedLabelStyle: CustomTheme.subheadline
                      .copyWith(color: CustomTheme.black2),
                ),
                child: DSTabBar(
                  controller: _tabController,
                  tabs: _tabBarList,
                  indicatorWeight: 0,
                  onTap: _handleTabBarTap,
                ),
              ),
            ),
            HomeFloatingPortBackground(
              offsetNotifier: _floatingPortOffsetNotifier,
              animation: _floatingPortAnimation,
              animationController: _floatingPortAnimationController,
            ),
            HomeFloatingPort(
              initOffset: _floatingPortInitOffset,
              offsetNotifier: _floatingPortOffsetNotifier,
              animation: _floatingPortAnimation,
              animationController: _floatingPortAnimationController,
              onChanging: () {
                _tabController.animateTo(0);
              },
            ),
          ],
        ),
      ),
    );
  }

  ///
  void _handleTabBarTap(int index) {
    if (index != _index) {
      _index = index;
    }
  }

  /// 安卓物理按键返回
  Future<bool> _handlePop() async {
    BackToDesktop.backToDesktop();
    return false;
  }
}
