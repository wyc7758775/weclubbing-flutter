// import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
// import 'package:flutter/material.dart' hide NestedScrollView;
// import 'package:flutter_easyrefresh/easy_refresh.dart';
//
// /// 主页-首页
// class HomePageBottomTabFirst extends StatefulWidget {
//   @override
//   _HomePageBottomTabFirstState createState() => _HomePageBottomTabFirstState();
// }
//
// ///
// class _HomePageBottomTabFirstState extends State<HomePageBottomTabFirst>
//     with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
//   ///
//   TabController tabController;
//
//   ///
//   ScrollController scrollController;
//
//   ///
//   double pinnedHeaderHeight;
//
//   ///
//   void _setControllers() {
//     tabController = TabController(length: 3, vsync: this);
//     scrollController = PrimaryScrollController.of(context);
//   }
//
//   @override
//   bool get wantKeepAlive => true;
//
//   ///
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   ///
//   @override
//   void didUpdateWidget(HomePageBottomTabFirst old) {
//     super.didUpdateWidget(old);
//   }
//
//   ///
//   @override
//   void dispose() {
//     tabController.dispose();
//     super.dispose();
//   }
//
//   ///
//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     _setControllers();
//     return _buildBody();
//     // return Scaffold(
//     //   body: _buildBody(),
//     //   floatingActionButton: FloatingActionButton(
//     //     child: const Icon(Icons.update),
//     //     onPressed: () {
//     //       // change pinnedHeaderHeight here
//     //       // final double before = pinnedHeaderHeight;
//     //       // pinnedHeaderHeight += 100.0;
//     //       // scrollController.position.applyContentDimensions(
//     //       //     scrollController.position.minScrollExtent,
//     //       //     scrollController.position.maxScrollExtent + before);
//     //       scrollController.position.animateTo(
//     //         0,
//     //         duration: const Duration(milliseconds: 250),
//     //         curve: Curves.easeIn,
//     //       );
//     //     },
//     //   ),
//     // );
//   }
//
//   ///
//   Widget _buildBody() {
//     final double statusBarHeight = MediaQuery.of(context).padding.top;
//     pinnedHeaderHeight = statusBarHeight + kToolbarHeight;
//     return EasyRefresh.builder(
//         header: MaterialHeader(),
//         footer: MaterialFooter(),
//         builder: (context, physics, header, footer) {
//           return NestedScrollView(
//             physics: physics,
//             // controller: scrollController,
//             headerSliverBuilder: (BuildContext c, bool f) {
//               return <Widget>[
//                 SliverAppBar(
//                   pinned: true,
//                   expandedHeight: 300.0,
//                   title: const Text('pinned header height'),
//                   flexibleSpace: FlexibleSpaceBar(
//                     // centerTitle: true,
//                     collapseMode: CollapseMode.pin,
//                     background: Image.network(
//                       'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fa0.att.hudong.com%2F52%2F62%2F31300542679117141195629117826.jpg&refer=http%3A%2F%2Fa0.att.hudong.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1616839284&t=5baa3a4336d16cbc4e7e5a301fae23ee',
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 if (header != null) header,
//                 if (footer != null) footer,
//               ];
//             },
//             // 1.[pinned sliver header issue](https://github.com/flutter/flutter/issues/22393)
//             pinnedHeaderSliverHeightBuilder: () {
//               return pinnedHeaderHeight;
//             },
//             // 2.[inner scrollables in tabview sync issue](https://github.com/flutter/flutter/issues/21868)
//             innerScrollPositionKeyBuilder: () {
//               String index = 'Tab';
//               index += tabController.index.toString();
//               return Key(index);
//             },
//             body: Column(
//               children: <Widget>[
//                 TabBar(
//                   controller: tabController,
//                   labelColor: Colors.blue,
//                   indicatorColor: Colors.blue,
//                   indicatorSize: TabBarIndicatorSize.label,
//                   unselectedLabelColor: Colors.grey,
//                   tabs: const <Tab>[
//                     Tab(text: '直播间'),
//                     Tab(text: '企业'),
//                     Tab(text: '购物'),
//                   ],
//                 ),
//                 Expanded(
//                   child: TabBarView(
//                     controller: tabController,
//                     children: <Widget>[
//                       NestedScrollViewInnerScrollPositionKeyWidget(
//                         const Key('Tab0'),
//                         ListView.builder(
//                           // store Page state
//                           key: const PageStorageKey<String>('Tab0'),
//                           physics: const ClampingScrollPhysics(),
//                           itemBuilder: (BuildContext c, int i) {
//                             return Container(
//                               alignment: Alignment.center,
//                               height: 60.0,
//                               child:
//                                   Text('${const Key('Tab0')}${': ListView$i'}'),
//                             );
//                           },
//                           itemCount: 50,
//                         ),
//                       ),
//                       NestedScrollViewInnerScrollPositionKeyWidget(
//                         const Key('Tab1'),
//                         ListView.builder(
//                           // store Page state
//                           key: const PageStorageKey<String>('Tab1'),
//                           physics: const ClampingScrollPhysics(),
//                           itemBuilder: (BuildContext c, int i) {
//                             return Container(
//                               alignment: Alignment.center,
//                               height: 60.0,
//                               child:
//                                   Text('${const Key('Tab1')}${': ListView$i'}'),
//                             );
//                           },
//                           itemCount: 50,
//                         ),
//                       ),
//                       NestedScrollViewInnerScrollPositionKeyWidget(
//                         const Key('Tab2'),
//                         ListView.builder(
//                           // store Page state
//                           key: const PageStorageKey<String>('Tab2'),
//                           physics: const ClampingScrollPhysics(),
//                           itemBuilder: (BuildContext c, int i) {
//                             return Container(
//                               alignment: Alignment.center,
//                               height: 60.0,
//                               child:
//                                   Text('${const Key('Tab2')}${': ListView$i'}'),
//                             );
//                           },
//                           itemCount: 50,
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           );
//           // return CustomScrollView(
//           //   physics: physics,
//           // slivers: <Widget>[
//           //   ...
//           //   header,
//           //   ...
//           //   footer,
//           // ],
//           // );
//         }
//         //     onRefresh: () async{
//         // ....
//         // },
//         // onLoad: () async {
//         // ....
//         // },
//         );
//   }
// }
