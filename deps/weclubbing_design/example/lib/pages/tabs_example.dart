import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTabsExample)
class TabsExample extends StatefulWidget {
  @override
  _TabsExampleState createState() => _TabsExampleState();
}

class _TabsExampleState extends State<TabsExample>
    with TickerProviderStateMixin {
  late TabController tabController0;
  late TabController tabController1;
  late TabController tabController2;

  @override
  void initState() {
    super.initState();
    tabController0 = TabController(length: 2, vsync: this);
    tabController1 = TabController(length: 3, vsync: this);
    tabController2 = TabController(length: 8, vsync: this);
  }

  @override
  void dispose() {
    tabController0.dispose();
    tabController1.dispose();
    tabController2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(titleText: '标签栏'),
      body: Column(
        children: <Widget>[
          DSTabBar(
            controller: tabController0,
            indicator: const DSTabBarLineIndicator(),
            tabs: const [
              DSTabBarTab(text: '标签0'),
              DSTabBarTab(text: '标签1'),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DSTabBarCarouselIndicator(controller: tabController0),
          ),
          Expanded(
            child: DSTabBarView(
              controller: tabController0,
              children: <Widget>[
                Column(
                  children: <Widget>[
                    DSTabBar(
                      controller: tabController1,
                      indicator: DSTabBarBoxIndicator(
                        borderSide:
                            BorderSide(width: 10.0, color: Color(0xFF2E6DFF)),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment(0.8, 0.0),
                          colors: [Colors.red, Colors.green],
                        ),
                        boxShadow: [
                          BoxShadow(color: Colors.black, blurRadius: 2)
                        ],
                        size: 100,
                        margin: EdgeInsets.only(bottom: 10),
                      ),
                      tabs: const [
                        DSTabBarTab(text: '标签01'),
                        DSTabBarTab(text: '标签02'),
                        DSTabBarTab(text: '标签03'),
                      ],
                    ),
                    Expanded(
                      child: DSTabBarView(
                        controller: tabController1,
                        children: <Widget>[
                          Column(
                            children: <Widget>[
                              DSTabBar(
                                controller: tabController2,
                                isScrollable: true,
                                indicator: const DSTabBarBubbleIndicator(
                                  indicatorHeight: 24,
                                  indicatorWidth: 80,
                                  indicatorColor: Colors.black12,
                                ),
                                indicatorWeight: 0,
                                tabs: const [
                                  DSTabBarTab(text: '标签001'),
                                  DSTabBarTab(text: '标签002'),
                                  DSTabBarTab(text: '标签003'),
                                  DSTabBarTab(text: '标签004'),
                                  DSTabBarTab(text: '标签005'),
                                  DSTabBarTab(text: '标签006'),
                                  DSTabBarTab(text: '标签007'),
                                  DSTabBarTab(text: '标签008'),
                                ],
                              ),
                              Expanded(
                                child: DSTabBarView(
                                  controller: tabController2,
                                  children: const <Widget>[
                                    _ListWidget('标签001'),
                                    _ListWidget('标签002'),
                                    _ListWidget('标签003'),
                                    _ListWidget('标签004'),
                                    _ListWidget('标签005'),
                                    _ListWidget('标签006'),
                                    _ListWidget('标签007'),
                                    _ListWidget('标签008'),
                                  ],

                                  /// if link is true and current tabbarview over scroll,
                                  /// it will check and scroll ancestor or child tabbarView.
                                  link: true,

                                  /// cache page count
                                  /// default is 0.
                                  /// if cacheExtent is 1, it has two pages in cache
                                  /// null is infinity, it will cache all pages
                                  cacheExtent: 1,
                                ),
                              )
                            ],
                          ),
                          const _ListWidget('标签1'),
                          const _ListWidget('标签2'),
                        ],
                      ),
                    )
                  ],
                ),
                const _ListWidget('标签1')
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _ListWidget extends StatelessWidget {
  const _ListWidget(this.tabKey, {this.scrollDirection = Axis.vertical});

  final String tabKey;
  final Axis scrollDirection;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (BuildContext c, int i) {
        return Container(
            alignment: Alignment.center,
            height: 60.0,
            child: Text('$tabKey : List$i'));
      },
      itemCount: 100,
      scrollDirection: scrollDirection,
    );
  }
}
