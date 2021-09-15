// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_design/widgets/tab_bar/tab_bar.dart';
// import 'package:weclubbing_design/widgets/tab_bar/tab_bar_item.dart';
// import 'package:weclubbing_design_example/constants/page_keys.dart';
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTabBarExample)
// class TabBarExample extends StatefulWidget {
//   @override
//   _TabBarExampleState createState() => _TabBarExampleState();
// }
//
// class _TabBarExampleState extends State<TabBarExample>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//
//   int index = 0;
//
//   @override
//   void initState() {
//     _tabController = TabController(length: getTabs().length, vsync: this);
//     super.initState();
//   }
//
//   List<DSTabBarItem> getTabs() {
//     final List<String> titles = ["文本1", "文本2", "文本3", "文本4", "文本5"];
//     final List<DSTabBarItem> tabs = [];
//     for (int i = 0; i < titles.length; i++) {
//       tabs.add(DSTabBarItem(
//         iconWidget: Container(
//           height: 50,
//           width: 50,
//           decoration: BoxDecoration(
//               color: i == index ? Colors.blue : Colors.black,
//               borderRadius: const BorderRadius.all(Radius.circular(5.0))),
//         ),
//         text: titles[i],
//       ));
//     }
//     return tabs;
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('标签栏'),
//       ),
//       body: _content(),
//     );
//   }
//
//   Widget _content() {
//     return Column(
//       children: [
//         const Center(
//           child: Text(
//             '基础用法',
//             style: TextStyle(fontSize: 18),
//           ),
//         ),
//         DSTabBar(
//           controller: _tabController,
//           onPress: (i) {
//             index = i;
//             setState(() {});
//           },
//           children: getTabs(),
//         ),
//         const Center(
//           child: Text(
//             '设置背景颜色',
//             style: TextStyle(fontSize: 18),
//           ),
//         ),
//         DSTabBar(
//           controller: _tabController,
//           backgroundColor: Colors.green,
//           activeColor: Colors.blue,
//           inactiveColor: Colors.black,
//           onPress: (i) {
//             index = i;
//             //点击触发更新组件颜色
//             setState(() {});
//           },
//           children: getTabs(),
//         ),
//         const Center(
//           child: DSText(
//             data: '徽标  设置badge为true，并添加徽标子集map<int,string> int下标  String徽标内容',
//             style: TextStyle(fontSize: 18),
//           ),
//         ),
//         Container(
//           height: 20,
//         ),
//         DSTabBar(
//           controller: _tabController,
//           activeColor: Colors.blue,
//           inactiveColor: Colors.black,
//           badge: true,
//           map: const {0: '8', 1: '68', 2: '99+'},
//           onPress: (i) {
//             index = i;
//             setState(() {});
//           },
//           children: getTabs(),
//         ),
//       ],
//     );
//   }
// }
