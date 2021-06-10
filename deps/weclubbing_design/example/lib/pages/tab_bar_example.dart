// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// /// 样式
// mixin TabBarExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTabBarExample)
// class TabBarExample extends StatefulWidget {
//   @override
//   _TabBarExampleState createState() => _TabBarExampleState();
// }
//
// ///
// class _TabBarExampleState extends State<TabBarExample>
//     with TabBarExampleStyles, TickerProviderStateMixin {
//   late TabController _tabController;
//   late TabController _scrollTabController;
//   final _tabs = const [
//     DSTabBarItem(
//       icon: DSIcons.search,
//       text: 'Tab0',
//     ),
//     DSTabBarItem(
//       icon: DSIcons.managerO,
//       text: 'Tab1',
//       dot: true,
//     ),
//     DSTabBarItem(
//       icon: DSIcons.managerO,
//       text: 'Tab2',
//       badge: "99+",
//     ),
//   ];
//
//   final _scrollTabs = const [
//     DSTabBarItem(
//       icon: DSIcons.search,
//       text: 'Tab0',
//     ),
//     DSTabBarItem(
//       icon: DSIcons.managerO,
//       text: 'Tab1',
//     ),
//     DSTabBarItem(
//       icon: DSIcons.managerO,
//       text: 'Tab2',
//     ),
//     DSTabBarItem(
//       icon: DSIcons.managerO,
//       text: 'Tab3',
//     ),
//     DSTabBarItem(
//       icon: DSIcons.managerO,
//       text: 'Tab4',
//     ),
//     DSTabBarItem(
//       icon: DSIcons.managerO,
//       text: 'Tab5',
//     ),
//     DSTabBarItem(
//       icon: DSIcons.managerO,
//       text: 'Tab6',
//     ),
//     DSTabBarItem(
//       icon: DSIcons.managerO,
//       text: 'Tab7',
//     ),
//   ];
//
//   @override
//   void initState() {
//     _tabController = TabController(length: _tabs.length, vsync: this);
//     _scrollTabController =
//         TabController(length: _scrollTabs.length, vsync: this);
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     // Called when this object is removed from the tree permanently.
//     _tabController.dispose();
//     _scrollTabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'TabBar 标签栏',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.containerStyles,
//           children: renderExample(),
//         ),
//       ),
//       bottomNavigationBar: DSTabBar(
//         controller: _tabController,
//         scrollspy: false,
//         safeAreaInsetBottom: true,
//         children: _tabs,
//       ),
//     );
//   }
//
//   int _pessd() {
//     print('aa');
//     return 1;
//   }
//
//   ///
//   List<Widget> renderExample() {
//     return [
//       const DSCellGroup(
//         border: false,
//         title: '线条',
//         children: [],
//       ),
//       DSTabBar(
//         controller: _tabController,
//         scrollspy: false,
//         children: _tabs,
//       ),
//       DSTabBar(
//         controller: _tabController,
//         indicatorSize: TabBarIndicatorSize.tab,
//         scrollspy: false,
//         onPress: (int a) {
//           print("a=${a}");
//         },
//         children: _tabs,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '背景、指示器颜色',
//         children: [],
//       ),
//       DSTabBar(
//         controller: _tabController,
//         scrollspy: false,
//         activeColor: Colors.blue,
//         inactiveColor: Colors.red,
//         children: _tabs,
//       ),
//       DSTabBar(
//         controller: _tabController,
//         indicatorSize: TabBarIndicatorSize.tab,
//         backgroundColor: Colors.black12,
//         scrollspy: false,
//         children: _tabs,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '背景、指示器颜色',
//         children: [],
//       ),
//       DSTabBar(
//         controller: _tabController,
//         scrollspy: false,
//         activeColor: Colors.blue,
//         inactiveColor: Colors.red,
//         children: _tabs,
//       ),
//       DSTabBar(
//         controller: _tabController,
//         indicatorSize: TabBarIndicatorSize.tab,
//         backgroundColor: Colors.black12,
//         scrollspy: false,
//         children: _tabs,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '气泡',
//         children: [],
//       ),
//       DSTabBar(
//         controller: _tabController,
//         scrollspy: false,
//         bubble: true,
//         children: _tabs,
//       ),
//       DSTabBar(
//         controller: _tabController,
//         indicatorSize: TabBarIndicatorSize.label,
//         scrollspy: false,
//         bubble: true,
//         children: _tabs,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '滚动',
//         children: [],
//       ),
//       DSTabBar(
//         controller: _scrollTabController,
//         children: _scrollTabs,
//       ),
//       DSTabBar(
//         controller: _scrollTabController,
//         bubble: true,
//         children: _scrollTabs,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '自定义指示器',
//         children: [],
//       ),
//       DSTabBar(
//         controller: _scrollTabController,
//         indicatorWidth: 23,
//         indicatorHeight: 23,
//         children: _scrollTabs,
//       ),
//       DSTabBar(
//         controller: _scrollTabController,
//         indicatorWidth: 30,
//         indicatorHeight: 50,
//         indicatorBubbleRadius: 15,
//         bubble: true,
//         children: _scrollTabs,
//       ),
//     ];
//   }
// }
