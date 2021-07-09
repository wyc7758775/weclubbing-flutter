// import 'package:flutter/material.dart';
// import 'package:flutter_easyrefresh/easy_refresh.dart';
// import 'package:com_weclubbing_vicpalm/widgets/bounce_nested_scroll_view/bounce_nested_scroll_view.dart';
// // import 'package:loading_more_list/loading_more_list.dart';
//
// ///
// Future<bool> onRefresh() {
//   print('onRefresh');
//   return Future<bool>.delayed(const Duration(seconds: 1), () {
//     return true;
//   });
// }
//
// ///
// class SecondaryTabView extends StatefulWidget {
//   ///
//   const SecondaryTabView(this.tabKey, this.tc, this.oldDemo, this.physics);
//
//   ///
//   final String tabKey;
//
//   ///
//   final TabController tc;
//
//   ///
//   final bool oldDemo;
//
//   ///
//   final ScrollPhysics physics;
//
//   @override
//   _SecondaryTabViewState createState() => _SecondaryTabViewState();
// }
//
// class _SecondaryTabViewState extends State<SecondaryTabView>
//     with AutomaticKeepAliveClientMixin {
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final TabBar secondaryTabBar = TabBar(
//       controller: widget.tc,
//       labelColor: Colors.blue,
//       indicatorColor: Colors.blue,
//       indicatorSize: TabBarIndicatorSize.label,
//       indicatorWeight: 2.0,
//       isScrollable: false,
//       unselectedLabelColor: Colors.grey,
//       tabs: <Tab>[
//         Tab(text: widget.tabKey + '0'),
//         Tab(text: widget.tabKey + '1'),
//         Tab(text: widget.tabKey + '2'),
//         Tab(text: widget.tabKey + '3'),
//       ],
//     );
//     return Column(
//       children: <Widget>[
//         secondaryTabBar,
//         Expanded(
//           child: TabBarView(
//             controller: widget.tc,
//             children: <Widget>[
//               TabViewItem(
//                   Key('${widget.tabKey}0'), widget.oldDemo, widget.physics),
//               TabViewItem(
//                   Key('${widget.tabKey}1'), widget.oldDemo, widget.physics),
//               TabViewItem(
//                   Key('${widget.tabKey}2'), widget.oldDemo, widget.physics),
//               TabViewItem(
//                   Key('${widget.tabKey}3'), widget.oldDemo, widget.physics),
//             ],
//           ),
//         )
//       ],
//     );
//   }
//
//   @override
//   bool get wantKeepAlive => true;
// }
//
// ///
// class TabViewItem extends StatefulWidget {
//   ///
//   const TabViewItem(this.tabKey, this.oldDemo, this.physics);
//
//   ///
//   final Key tabKey;
//
//   ///
//   final bool oldDemo;
//
//   ///
//   final ScrollPhysics physics;
//
//   @override
//   _TabViewItemState createState() => _TabViewItemState();
// }
//
// class _TabViewItemState extends State<TabViewItem>
//     with AutomaticKeepAliveClientMixin {
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//         physics: widget.physics,
//         itemBuilder: (BuildContext c, int i) {
//           return Container(
//             //decoration: BoxDecoration(border: Border.all(color: Colors.orange,width: 1.0)),
//             alignment: Alignment.center,
//             height: 60.0,
//             width: double.infinity,
//             //color: Colors.blue,
//             child: Text('${widget.tabKey}${': List$i'}'),
//           );
//         },
//         itemCount: 100,
//         padding: const EdgeInsets.all(0.0));
//   }
//
//   @override
//   bool get wantKeepAlive => true;
// }
//
// ///
// class HomePageBottomTabFirst extends StatefulWidget {
//   @override
//   _HomePageBottomTabFirstState createState() => _HomePageBottomTabFirstState();
// }
//
// class _HomePageBottomTabFirstState extends State<HomePageBottomTabFirst>
//     with TickerProviderStateMixin {
//   late TabController primaryTC;
//   late TabController secondaryTC;
//
//   final ScrollController scrollController = ScrollController();
//
//   @override
//   void initState() {
//     primaryTC = TabController(length: 2, vsync: this);
//     primaryTC.addListener(tabControllerListener);
//     secondaryTC = TabController(length: 4, vsync: this);
//
//     scrollController.addListener(() {
//       print(scrollController.position);
//     });
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     primaryTC.removeListener(tabControllerListener);
//     primaryTC.dispose();
//     secondaryTC.dispose();
//     scrollController.dispose();
//     super.dispose();
//   }
//
//   int index = 0;
//
//   void tabControllerListener() {
//     if (index != primaryTC.index) {
//       //your code
//       index = primaryTC.index;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _buildScaffoldBody(),
//     );
//   }
//
//   Widget _buildScaffoldBody() {
//     return EasyRefresh.builder(
//       scrollController: scrollController,
//       header: ClassicalHeader(),
//       footer: ClassicalFooter(),
//       onRefresh: onRefresh,
//       onLoad: onRefresh,
//       builder: (context, physics, header, footer) {
//         // return CustomScrollView(
//         //   physics: physics,
//         //   slivers: buildSliverHeader(header, 40),
//         // );
//
//         return BounceNestedScrollView(
//           physics: physics,
//           headerSliverBuilder: (BuildContext c, bool f) {
//             return buildSliverHeader(header, 10);
//           },
//           body: Column(
//             children: <Widget>[
//               // TabBar(
//               //   controller: primaryTC,
//               //   labelColor: Colors.blue,
//               //   indicatorColor: Colors.blue,
//               //   indicatorSize: TabBarIndicatorSize.label,
//               //   indicatorWeight: 2.0,
//               //   isScrollable: false,
//               //   unselectedLabelColor: Colors.grey,
//               //   tabs: const <Tab>[
//               //     Tab(text: 'Tab0'),
//               //     Tab(text: 'Tab1'),
//               //   ],
//               // ),
//               Expanded(
//                 child: TabBarView(
//                   controller: primaryTC,
//                   children: <Widget>[
//                     // SecondaryTabView('Tab0', secondaryTC, true, physics),
//
//                     ListView.builder(
//                       //store Page state
//                       key: const PageStorageKey<String>('Tab0'),
//                       physics: const ClampingScrollPhysics(),
//                       itemBuilder: (BuildContext c, int i) {
//                         return Container(
//                           alignment: Alignment.center,
//                           height: 60.0,
//                           child: Text('${const Key('Tab0')}${': ListView$i'}'),
//                         );
//                       },
//                       itemCount: 50,
//                     ),
//                     ListView.builder(
//                       //store Page state
//                       key: const PageStorageKey<String>('Tab1'),
//                       physics: const ClampingScrollPhysics(),
//                       itemBuilder: (BuildContext c, int i) {
//                         return Container(
//                           alignment: Alignment.center,
//                           height: 60.0,
//                           child: Text('${const Key('Tab1')}${': ListView$i'}'),
//                         );
//                       },
//                       itemCount: 50,
//                     ),
//                   ],
//                 ),
//               )
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   ///
//   List<Widget> buildSliverHeader(Widget? header, int gridCount) {
//     final List<Widget> widgets = <Widget>[];
//
//     if (header != null) {
//       widgets.add(header);
//     }
//
//     widgets.add(
//       SliverAppBar(
//         pinned: true,
//         expandedHeight: 200.0,
//         title: const Text('demo'),
//         flexibleSpace: FlexibleSpaceBar(
//           //centerTitle: true,
//           collapseMode: CollapseMode.pin,
//           background: Image.network(
//             'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fa0.att.hudong.com%2F52%2F62%2F31300542679117141195629117826.jpg&refer=http%3A%2F%2Fa0.att.hudong.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1616839284&t=5baa3a4336d16cbc4e7e5a301fae23ee',
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//     );
//
//     widgets.add(SliverGrid(
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 4,
//         crossAxisSpacing: 0.0,
//         mainAxisSpacing: 0.0,
//       ),
//       delegate: SliverChildBuilderDelegate(
//         (BuildContext context, int index) {
//           return Container(
//             alignment: Alignment.center,
//             height: 60.0,
//             child: Text('Gird$index'),
//             decoration: BoxDecoration(
//                 border: Border.all(color: Colors.orange, width: 1.0)),
//           );
//         },
//         childCount: gridCount >= 0 ? gridCount : 40,
//       ),
//     ));
//
//     final primaryTabBar = TabBar(
//       controller: primaryTC,
//       labelColor: Colors.blue,
//       indicatorColor: Colors.blue,
//       indicatorSize: TabBarIndicatorSize.label,
//       indicatorWeight: 2.0,
//       isScrollable: false,
//       unselectedLabelColor: Colors.grey,
//       tabs: const <Tab>[
//         Tab(text: 'Tab0'),
//         Tab(text: 'Tab1'),
//       ],
//     );
//
//     widgets.add(
//       SliverPersistentHeader(
//         pinned: true,
//         floating: false,
//         delegate: CommonSliverPersistentHeaderDelegate(
//             Container(
//               child: primaryTabBar,
//               color: Colors.white,
//             ),
//             primaryTabBar.preferredSize.height),
//       ),
//     );
//
//     // widgets.add(SliverList(
//     //     delegate: SliverChildBuilderDelegate((BuildContext c, int i) {
//     //   return Container(
//     //     alignment: Alignment.center,
//     //     height: 60.0,
//     //     child: Text('SliverList$i'),
//     //   );
//     // }, childCount: 3)));
//
//     //  widgets.add(SliverPersistentHeader(
//     //      pinned: true,
//     //      floating: false,
//     //      delegate: CommonSliverPersistentHeaderDelegate(
//     //          Container(
//     //            child: primaryTabBar,
//     //            //color: Colors.white,
//     //          ),
//     //          primaryTabBar.preferredSize.height)));
//     return widgets;
//   }
// }
//
// class CommonSliverPersistentHeaderDelegate
//     extends SliverPersistentHeaderDelegate {
//   CommonSliverPersistentHeaderDelegate(this.child, this.height);
//
//   final Widget child;
//   final double height;
//
//   @override
//   double get minExtent => height;
//
//   @override
//   double get maxExtent => height;
//
//   @override
//   Widget build(
//       BuildContext context, double shrinkOffset, bool overlapsContent) {
//     return child;
//   }
//
//   @override
//   bool shouldRebuild(CommonSliverPersistentHeaderDelegate oldDelegate) {
//     //print('shouldRebuild---------------');
//     return oldDelegate != this;
//   }
// }
