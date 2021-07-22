import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetNavBarExample,
)
class NavBarExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EasyRefresh.custom(
        onRefresh: () async {},
        onLoad: () async {},
        slivers: [
          DSSliverNavBar(
            titleText: '默认(sliver)',
            showSafeArea: true,
            background: Container(
              width: double.infinity,
              height: 200,
              color: Colors.red,
            ),
          ),
          DSSliverNavBar(
            titleText: '自定义(sliver)',
            background: Container(
              width: double.infinity,
              height: 200,
              color: Colors.blue,
            ),
            toolbarInactiveTextColor: Colors.white,
            toolbarActiveTextColor: Colors.black,
            toolbarInactiveIconColor: Colors.white,
            toolbarActiveIconColor: Colors.black,
          ),
          SliverToBoxAdapter(
            child: const DSNavBar(
              titleText: 'NavBar 导航栏',
              primary: false,
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(width: double.infinity, height: 1000),
          ),
        ],
      ),
    );
  }
}
