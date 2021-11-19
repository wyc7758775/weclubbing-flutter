import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepare_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
// json
import 'dart:convert';

import 'live_push_products_page.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端-预播管理
class LivePushTabBarProductsclass extends StatefulWidget {
  ///
  const LivePushTabBarProductsclass({Key? key}) : super(key: key);

  @override
  _LivePushTabBarProductsclassState createState() =>
      _LivePushTabBarProductsclassState();
}

class _LivePushTabBarProductsclassState
    extends State<LivePushTabBarProductsclass>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  /// 标签控制器
  late TabController _tabController;

  ///
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
        length: _livePushController.tabBarList.length, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _getContent();
  }

  Widget _getContent() {
    return Container(
      height: 500,
      color: Colors.white,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Container(
              width: 375,
              height: 50,
              child: Padding(
                padding: const EdgeInsets.only(left: CustomTheme.space16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "商品列表",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    )
                  ],
                ),
              ),
            ),
            DSTabBarTheme.merge(
              data: DSTabBarThemeData(
                indicatorColor: CustomTheme.primary,
                labelColor: CustomTheme.primary,
                unselectedLabelColor: CustomTheme.black.withOpacity(0.7),
              ),
              child: DSTabBar(
                controller: _tabController,
                tabs: _livePushController.tabBarList,
                indicatorWeight: 6,
                onTap: _handleTabBarTap,
              ),
            ),
            Expanded(
              child: DSTabBarView(
                controller: _tabController,
                children: _livePushController.tabBarViewList,
              ),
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
}
