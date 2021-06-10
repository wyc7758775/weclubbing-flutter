// import 'dart:math' as math;
//
// import 'package:flutter/material.dart';
//
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/list/list.dart';
// import 'package:weclubbing/design_widgets/list/list_controller.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetListExample)
// class ListExample extends StatefulWidget {
//   @override
//   _ListExampleState createState() => _ListExampleState();
// }
//
// ///
// class _ListExampleState extends State<ListExample>
//     with TickerProviderStateMixin {
//   ///
//   late TabController _tabController;
//
//   ///
//   int _currentIndex = 0;
//
//   ///
//   bool _frameRendering = false;
//
//   List<Widget> _tabBarViewList = [
//     const ListExampleTab(type: DSListType.listView),
//     const ListExampleTab(type: DSListType.gridView),
//     const ListExampleTab(type: DSListType.waterfallFlowView),
//     const ListExampleTab(chat: true),
//   ];
//
//   @override
//   void initState() {
//     _tabController = TabController(length: _tabBarViewList.length, vsync: this);
//     super.initState();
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
//       appBar: DSNavBar(
//         title: 'List 列表',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//         rightWidget: DSSwitch(
//           value: _frameRendering,
//           onChange: _toggleFrameRendering,
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         physics: const NeverScrollableScrollPhysics(),
//         children: _tabBarViewList,
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: Theme.of(context).primaryColor,
//         unselectedItemColor: Colors.black,
//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(
//             label: '列表',
//             icon: Icon(Icons.view_list),
//           ),
//           BottomNavigationBarItem(
//             label: '宫格',
//             icon: Icon(Icons.grid_on),
//           ),
//           BottomNavigationBarItem(
//             label: '瀑布流',
//             icon: Icon(Icons.waterfall_chart),
//           ),
//           BottomNavigationBarItem(
//             label: '聊天',
//             icon: Icon(Icons.chat),
//           ),
//         ],
//         onTap: _handleBottomNavigationBarTap,
//       ),
//     );
//   }
//
//   ///
//   void _toggleFrameRendering({required bool value}) {
//     setState(() {
//       _frameRendering = value;
//       _tabBarViewList = [
//         ListExampleTab(
//           type: DSListType.listView,
//           frameRendering: _frameRendering,
//         ),
//         ListExampleTab(
//           type: DSListType.gridView,
//           frameRendering: _frameRendering,
//         ),
//         ListExampleTab(
//           type: DSListType.waterfallFlowView,
//           frameRendering: _frameRendering,
//         ),
//         ListExampleTab(
//           chat: true,
//           frameRendering: _frameRendering,
//         ),
//       ];
//     });
//   }
//
//   ///
//   void _handleBottomNavigationBarTap(int index) {
//     _tabController.animateTo(index);
//     setState(() {
//       _currentIndex = index;
//     });
//   }
// }
//
// ///
// class ListItemInfoModel {
//   ///
//   int? value;
//
//   ///
//   ListItemInfoModel({
//     this.value,
//   });
//
//   ///
//   ListItemInfoModel.fromJson(Map<String, dynamic> json) {
//     value = json['value'] as int;
//   }
//
//   ///
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['value'] = value;
//     return data;
//   }
// }
//
// /// 样式
// mixin ListExampleStyles {
//   ///
//   DSViewStyles get containerStyles => const DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
//
//   ///
//   DSViewStyles get listRowStyles => const DSViewStyles(
//         width: 100,
//         height: 100,
//       );
//
//   ///
//   DSViewStyles get gridRowStyles => const DSViewStyles(
//         width: 100,
//         height: 100,
//       );
//
//   ///
//   DSViewStyles getWaterfallFlowRowStyles(double height) => DSViewStyles(
//         width: 100,
//         height: height,
//       );
//
//   ///
//   DSViewStyles get placeholderStyles => const DSViewStyles(
//       // backgroundColor:
//       );
//
//   ///
//   DSImageStyles get imageStyles => const DSImageStyles(
//         containerStyles: DSViewStyles(
//           width: 100,
//           height: 100,
//         ),
//       );
//
//   ///
//   DSViewStyles get imagePlaceholderStyles => DSViewStyles(
//         width: 100,
//         height: 100,
//         backgroundColor: Colors.grey.shade200,
//       );
// }
//
// ///
// class ListExampleTab extends StatefulWidget {
//   ///
//   const ListExampleTab({
//     this.type,
//     this.frameRendering = false,
//     this.chat = false,
//   });
//
//   ///
//   final DSListType? type;
//
//   ///
//   final bool frameRendering;
//
//   ///
//   final bool chat;
//
//   @override
//   _ListExampleTabState createState() => _ListExampleTabState();
// }
//
// ///
// class _ListExampleTabState extends State<ListExampleTab>
//     with AutomaticKeepAliveClientMixin, ListExampleStyles {
//   ///
//   late DSListController _controller;
//
//   ///
//   final random = math.Random(200);
//
//   String get cacheKey {
//     late String _cacheKey;
//     if (widget.type != null) {
//       switch (widget.type!) {
//         case DSListType.listView:
//           _cacheKey = 'designWidgetListExample${DSListType.listView}';
//           break;
//         case DSListType.gridView:
//           _cacheKey = 'designWidgetListExample${DSListType.gridView}';
//           break;
//         case DSListType.waterfallFlowView:
//           _cacheKey = 'designWidgetListExample${DSListType.waterfallFlowView}';
//           break;
//       }
//     }
//     if (widget.chat) {
//       _cacheKey = 'designWidgetListExample_chat';
//     }
//     return _cacheKey;
//   }
//
//   ///
//   int get limit {
//     late int _limit;
//     if (widget.type != null) {
//       switch (widget.type!) {
//         case DSListType.listView:
//           _limit = 25;
//           break;
//         case DSListType.gridView:
//           _limit = 50;
//           break;
//         case DSListType.waterfallFlowView:
//           _limit = 50;
//           break;
//       }
//     }
//     if (widget.chat) {
//       _limit = 25;
//     }
//     return _limit;
//   }
//
//   ///
//   Future<RequestNetworkResult<ListItemInfoModel>> _getData(int page) async {
//     final List<ListItemInfoModel> data = [];
//     List.generate(
//       limit,
//       (index) => data.add(
//         ListItemInfoModel(value: index + (page - 1) * limit),
//       ),
//     );
//     await Future<void>.delayed(const Duration(seconds: 1));
//     return RequestNetworkResult<ListItemInfoModel>(
//       noMore: page >= 5,
//       data: data,
//     );
//   }
//
//   @override
//   bool get wantKeepAlive => true;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = DSListController<ListItemInfoModel>(
//       cacheKey: cacheKey,
//       dataFromJson: (json) => ListItemInfoModel.fromJson(json),
//       dataToJson: (model) => model.toJson(),
//       requestNetworkData: _getData,
//       frameRendering: widget.frameRendering,
//       frameRenderingPlaceholderBuilder: _placeholderBuilder,
//       itemBuilder: _itemBuilder,
//     );
//   }
//
//   @override
//   void didUpdateWidget(ListExampleTab oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.frameRendering != widget.frameRendering) {
//       _controller.dispose();
//       _controller = DSListController<ListItemInfoModel>(
//         cacheKey: cacheKey,
//         dataFromJson: (json) => ListItemInfoModel.fromJson(json),
//         dataToJson: (model) => model.toJson(),
//         requestNetworkData: _getData,
//         frameRendering: widget.frameRendering,
//         frameRenderingPlaceholderBuilder: _placeholderBuilder,
//         itemBuilder: _itemBuilder,
//       );
//     }
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     late Widget _listWidget;
//     if (widget.type != null) {
//       switch (widget.type!) {
//         case DSListType.listView:
//           _listWidget = DSList.list(
//             controller: _controller,
//           );
//           break;
//         case DSListType.gridView:
//           _listWidget = DSList.grid(
//             controller: _controller,
//             gridCrossAxisCount: 2,
//           );
//           break;
//         case DSListType.waterfallFlowView:
//           _listWidget = DSList.waterfallFlow(
//             controller: _controller,
//             waterfallFlowCrossAxisCount: 2,
//             waterfallFlowMainAxisSpacing: 20,
//           );
//           break;
//       }
//     }
//     if (widget.chat) {
//       _listWidget = DSList.list(
//         controller: _controller,
//         reverse: true,
//       );
//     }
//     return _listWidget;
//   }
//
//   double getWaterFallFlowHeightAtIndex(int index) => index % 2 == 0 ? 100 : 150;
//
//   Widget _itemBuilder(ListItemInfoModel? item, int index) {
//     late Widget _listItemWidget;
//     if (widget.type != null) {
//       switch (widget.type!) {
//         case DSListType.listView:
//           _listItemWidget = _listItemBuilder(item, index);
//           break;
//         case DSListType.gridView:
//           _listItemWidget = _gridItemBuilder(item, index);
//           break;
//         case DSListType.waterfallFlowView:
//           _listItemWidget = _waterfallFlowItemBuilder(item, index);
//           break;
//       }
//     }
//     if (widget.chat) {
//       _listItemWidget = _listItemBuilder(item, index);
//     }
//     return _listItemWidget;
//   }
//
//   Widget _listItemBuilder(ListItemInfoModel? item, int index) {
//     return DSRow(
//       styles: super.listRowStyles,
//       children: [
//         DSImage(
//           "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?$index}",
//           styles: super.imageStyles,
//         ),
//         DSImage(
//           "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?0$index}",
//           styles: super.imageStyles,
//         ),
//         DSTextView(
//           text: item?.value.toString() ?? '#',
//         ),
//       ],
//     );
//   }
//
//   Widget _gridItemBuilder(ListItemInfoModel? item, int index) {
//     return DSRow(
//       styles: super.gridRowStyles,
//       children: [
//         DSImage(
//           "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?$index}",
//           styles: super.imageStyles,
//         ),
//         DSCol(
//           children: [
//             DSImage(
//               "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?0$index}",
//               styles: super.imageStyles,
//             ),
//             DSTextView(
//               text: item?.value.toString() ?? '#',
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _waterfallFlowItemBuilder(ListItemInfoModel? item, int index) {
//     return DSRow(
//       styles: super.getWaterfallFlowRowStyles(
//         getWaterFallFlowHeightAtIndex(index),
//       ),
//       children: [
//         DSImage(
//           "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?$index}",
//           // styles: super.imageStyles,
//           width: 100,
//           height: getWaterFallFlowHeightAtIndex(index),
//         ),
//         // DSCol(
//         //   children: [
//         //     DSImage(
//         //       "https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg?0$index}",
//         //       styles: super.imageStyles,
//         //     ),
//         //     DSTextView(
//         //       text: item?.value.toString() ?? '#',
//         //     ),
//         //   ],
//         // ),
//       ],
//     );
//   }
//
//   Widget _placeholderBuilder(ListItemInfoModel? item, int index) {
//     late Widget _listItemWidget;
//     if (widget.type != null) {
//       switch (widget.type!) {
//         case DSListType.listView:
//           _listItemWidget = _listPlaceholderBuilder(item, index);
//           break;
//         case DSListType.gridView:
//           _listItemWidget = _gridPlaceholderBuilder(item, index);
//           break;
//         case DSListType.waterfallFlowView:
//           _listItemWidget = _waterfallFlowPlaceholderBuilder(item, index);
//           break;
//       }
//     }
//     if (widget.chat) {
//       _listItemWidget = _listPlaceholderBuilder(item, index);
//     }
//     return _listItemWidget;
//   }
//
//   Widget _listPlaceholderBuilder(ListItemInfoModel? item, int index) {
//     return DSView(
//       styles: super.listRowStyles,
//       children: [
//         DSView(styles: super.imagePlaceholderStyles),
//         DSView(styles: super.imagePlaceholderStyles),
//         DSTextView(
//           text: item?.value.toString() ?? '#',
//         ),
//       ],
//     );
//   }
//
//   Widget _gridPlaceholderBuilder(ListItemInfoModel? item, int index) {
//     return DSRow(
//       styles: super.gridRowStyles,
//       children: [
//         DSView(styles: super.imagePlaceholderStyles),
//         DSCol(
//           children: [
//             DSView(styles: super.imagePlaceholderStyles),
//             DSTextView(
//               text: item?.value.toString() ?? '#',
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _waterfallFlowPlaceholderBuilder(ListItemInfoModel? item, int index) {
//     final _styles = super.getWaterfallFlowRowStyles(
//       getWaterFallFlowHeightAtIndex(index),
//     );
//     return DSRow(
//       styles: _styles,
//       children: [
//         DSView(
//           styles: _styles,
//           children: [
//             DSView(styles: super.imagePlaceholderStyles),
//           ],
//         ),
//       ],
//     );
//   }
// }
