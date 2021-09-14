// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_design/widgets/tab_view/tab_view.dart';
// import 'package:weclubbing_design/widgets/tab_view/tab_view_item.dart';
// import 'package:weclubbing_design_example/constants/page_keys.dart';
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTabViewExample)
// class TabViewExample extends StatefulWidget {
//   @override
//   _TabViewExampleState createState() => _TabViewExampleState();
// }
//
// ///
// class _TabViewExampleState extends State<TabViewExample>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   late TabController _scrollTabController;
//   late TabController _bubbleController;
//
//   final _tabs = [
//     const DSTabViewItem(
//       text: 'aa',
//     ),
//     const DSTabViewItem(
//       text: 'bb',
//     ),
//     const DSTabViewItem(
//       text: 'cc',
//     ),
//     const DSTabViewItem(
//       text: 'dd',
//     ),
//     const DSTabViewItem(
//       text: 'ee',
//     ),
//     const DSTabViewItem(
//       text: 'ff',
//     ),
//   ];
//   final _tabsView = [
//     Column(
//       children: [
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         )
//       ],
//     ),
//     Column(
//       children: [
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         )
//       ],
//     ),
//     Column(
//       children: [
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         )
//       ],
//     ),
//     Column(
//       children: [
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         )
//       ],
//     ),
//     Column(
//       children: [
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         )
//       ],
//     ),
//     Column(
//       children: [
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         ),
//         Row(
//           children: const [DSButton(text: '1'), DSButton(text: '1')],
//         )
//       ],
//     ),
//   ];
//
//   final _tabs1 = const [
//     DSTabViewItem(
//       text: 'aa',
//       textStyle: TextStyle(color: Colors.black, fontSize: 25),
//     ),
//     DSTabViewItem(
//       text: 'aa',
//       textStyle: TextStyle(color: Colors.black, fontSize: 25),
//     ),
//     DSTabViewItem(
//       text: 'aa',
//       textStyle: TextStyle(color: Colors.black, fontSize: 25),
//     ),
//     DSTabViewItem(
//       text: 'aaaaaaaa',
//       textStyle: TextStyle(color: Colors.black, fontSize: 25),
//     ),
//     DSTabViewItem(
//       text: 'aaaaaaaa',
//       textStyle: TextStyle(color: Colors.black, fontSize: 25),
//     ),
//     DSTabViewItem(
//       text: 'aaaaaaaa',
//       textStyle: TextStyle(color: Colors.black, fontSize: 25),
//     ),
//     DSTabViewItem(
//       text: 'aaaaaaaa',
//       textStyle: TextStyle(color: Colors.black, fontSize: 25),
//     ),
//     DSTabViewItem(
//       text: 'aaaaaaaa',
//       textStyle: TextStyle(color: Colors.black, fontSize: 25),
//     ),
//   ];
//
//   final _bubble = const [
//     DSTabViewItem(
//       text: '胶囊标签',
//       textStyle: TextStyle(color: Colors.black, fontSize: 20),
//     ),
//     DSTabViewItem(
//       text: '胶囊标签',
//       textStyle: TextStyle(color: Colors.white54, fontSize: 20),
//     ),
//     DSTabViewItem(
//       text: '胶囊标签',
//       textStyle: TextStyle(color: Colors.black, fontSize: 20),
//     ),
//   ];
//
//   @override
//   void initState() {
//     _tabController = TabController(length: _tabs1.length, vsync: this);
//     _scrollTabController = TabController(length: _tabs.length, vsync: this);
//     _bubbleController = TabController(length: _bubble.length, vsync: this);
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     // Called when this object is removed from the tree permanently.
//     _tabController.dispose();
//     _scrollTabController.dispose();
//     _bubbleController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('标签页'),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const Text('基础样式固定数目'),
//             DSTabView(
//               controller: _scrollTabController,
//               onPress: (a) {
//                 // print(a);
//               },
//               children: _tabs,
//             ),
//             const Text('可滚动,自定义文字样式'),
//             DSTabView(
//               onPress: (int a) {
//                 _pessd(a);
//               },
//               controller: _tabController,
//               scroll: true,
//               children: _tabs1,
//             ),
//             const Text('自定义右侧组件'),
//             DSTabView(
//               controller: _tabController,
//               scroll: true,
//               rightText: '更多',
//               rightOnPress: () {
//                 // print('右侧被点击');
//               },
//               children: _tabs1,
//             ),
//             const Text('右侧组件可点击'),
//             DSTabView(
//               enableRightArrows: true,
//               controller: _tabController,
//               scroll: true,
//               onPress: (a) {
//                 // print(a);
//               },
//               rightOnPress: () {
//                 // print('箭头被点击');
//               },
//               children: _tabs1,
//             ),
//             const DSButton(text: '把我撑开'),
//             const Text('錨点tab，选中标题可定点对应内容区域'),
//             DSTabView(
//               controller: _scrollTabController,
//               indicatorColor: Colors.red,
//               content: _tabsView,
//               children: _tabs,
//             ),
//             const Text('胶囊tab颜色,字体自定义'),
//             Container(
//               height: 10,
//             ),
//             DSTabView(
//               indicatorColor: Colors.red,
//               controller: _bubbleController,
//               bubble: true,
//               children: _bubble,
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: DSTabView(
//         controller: _scrollTabController,
//         children: _tabs,
//       ),
//     );
//   }
//
//   void _pessd(int a) {
//     // print(a);
//   }
// }
