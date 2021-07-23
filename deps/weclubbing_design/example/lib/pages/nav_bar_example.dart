import 'package:flutter/material.dart';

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
      // body: CustomScrollView(
      body: EasyRefresh.custom(
        // body: EasyRefresh(
        onRefresh: () async {},
        onLoad: () async {},
        // child: CustomScrollView(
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
            actions: [
              DSIcon(icon: DSIcons.shrink),
              Icon(DSIcons.ellipsis),
              DSText(data: '操作1'),
              Text('操作2'),
            ],
            toolbarInactiveTextColor: Colors.white,
            toolbarActiveTextColor: Colors.black,
            toolbarInactiveIconColor: Colors.white,
            toolbarActiveIconColor: Colors.black,
          ),
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              height: 200,
              color: Colors.green,
            ),
          ),
          SliverToBoxAdapter(
            child: const DSNavBar(
              titleText: 'NavBar 导航栏',
              primary: false,
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(width: double.infinity, height: 2000),
          ),
        ],
        // ),
      ),
    );
  }
}
