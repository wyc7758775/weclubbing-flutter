// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/bindings/my_card_bindings.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/card_item_page.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/live_item_page.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/management_card_page.dart';
// import 'package:flutter/material.dart';
//
// import 'package:get/get.dart' as getx;
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
// import 'package:weclubbing_design/widgets/radio/radio_group.dart';
// import 'package:weclubbing_design/widgets/tag/tag.dart';
// import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
//
// /// 我的名片-item
// @GetXRouteGetPage(
//   name: CardPageKeys.myCard,
//   binding: MyCardBinding,
// )
// class MyCartPage extends StatefulWidget {
//   @override
//   _MyCartPageState createState() => _MyCartPageState();
// }
//
// class _MyCartPageState extends State<MyCartPage>
//     with AutomaticKeepAliveClientMixin {
//   /// 控制器
//   final _myCardController = Get.put(MyCardController());
//
//   Future<void> Function()? cancels;
//
//   final _scrollController = ScrollController();
//
//   bool isLoading = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _scrollController.addListener(() {
//       if (_scrollController.position.pixels >=
//               _scrollController.position.maxScrollExtent - 100 &&
//           !isLoading) {
//         isLoading = true;
//         _myCardController.getMyCards(_myCardController.cardDataList.length + 1);
//       }
//     });
//
//     Future.delayed(Duration.zero, () {
//       _myCardController
//           .getMyCards(_myCardController.cardDataList.length)
//           .then((value) {
//         isLoading = false;
//       });
//     });
//   }
//
//   Future<bool> _refresh() async {
//     isLoading = true;
//     await _myCardController.getMyCards(0).then((value) {
//       isLoading = false;
//     });
//     return true;
//   }
//
//   /// 获取直播列表
//   Widget _getLiveBroadcastList() {
//     // return Container(
//     //   height: 105,
//     //   margin: const EdgeInsets.only(
//     //     left: 16,
//     //     right: 16,
//     //     top: 12,
//     //   ),
//     //   decoration: BoxDecoration(
//     //     color: Colors.white,
//     //     // color: Colors.orange,
//     //     borderRadius: BorderRadius.circular(12),
//     //   ),
//     //   child: ListView.builder(
//     //     // itemCount: _myCardController.cardLiveList.length,
//     //     itemCount: 1,
//     //     scrollDirection: Axis.horizontal,
//     //     itemBuilder: (BuildContext context, int index) {
//     //       return Obx(
//     //         () {
//     //           return LiveItemPage(
//     //             item: _myCardController.cardLiveList[index],
//     //           );
//     //         },
//     //       );
//     //     },
//     //   ),
//     // );
//     return Container(
//       height: 105,
//       margin: const EdgeInsets.only(
//         left: 16,
//         right: 16,
//         top: 12,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         // color: Colors.orange,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: LiveItemPage(
//         itemList: _myCardController.cardLiveList,
//       ),
//     );
//   }
//
//   /// 筛选菜单栏
//   List<Widget> filterMenuBarView({String? text}) {
//     final List<Widget> listView = _myCardController.filterList.asMap().keys.map(
//       (index) {
//         return DSDropdownMenuButton(
//           // allowClick: true,
//           // clickClose: true,
//           dropdownMenuBuilder: (_, cancel) {
//             cancels = cancel;
//             return getFilter();
//           },
//           builder: (_, show) {
//             return SizedBox(
//               width: (MediaQuery.of(context).size.width - 32) / 3,
//               child: GestureDetector(
//                 onTap: () {
//                   show();
//                   _myCardController.currentFilterIndex = index;
//                 },
//                 child: Obx(
//                   () => Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Flexible(
//                         child: DSText(
//                           data: _myCardController.filterList[index]["dataList"]
//                                   [_myCardController.filterList[index]["index"]]
//                                   ["value"]
//                               .toString(),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                       const Icon(
//                         Icons.arrow_drop_down_outlined,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//           activeBuilder: (_, show) {
//             return SizedBox(
//               width: (MediaQuery.of(context).size.width - 32) / 3,
//               child: GestureDetector(
//                 onTap: () {
//                   show();
//                   _myCardController.currentFilterIndex = index;
//                 },
//                 child: Obx(
//                   () => Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Flexible(
//                         child: DSText(
//                           data: _myCardController.filterList[index]["dataList"]
//                                   [_myCardController.filterList[index]["index"]]
//                                   ["value"]
//                               .toString(),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                       const Icon(
//                         Icons.arrow_drop_up,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     ).toList();
//
//     return listView;
//   }
//
//   /// 弹出菜单列表视图
//   Widget getFilter() {
//     return _myCardController.currentFilterIndex == 0
//         ? getSort()
//         : _myCardController.currentFilterIndex == 1
//             ? getType()
//             : getFilterView();
//   }
//
//   /// 排序弹出视图
//   Widget getSort() {
//     final List<Map<String, dynamic>> dataList = _myCardController.filterList[0]
//         ["dataList"] as List<Map<String, dynamic>>;
//
//     return Material(
//       child: Container(
//         // width: MediaQuery.of(context).size.width,
//         // height: 200,
//         color: DSColors.white,
//         child: SingleChildScrollView(
//           child: DSRadioGroup(
//             direction: Axis.horizontal,
//             onChange: (value) {
//               _myCardController.changeFilterTitle(
//                   _myCardController.currentFilterIndex, value!);
//               if (cancels != null) {
//                 cancels!();
//               }
//             },
//             labelDirection: CheckerLabelDirection.right,
//             optionList: dataList.map((Map<String, dynamic> value) {
//               return value["value"].toString();
//             }).toList(),
//             index: _myCardController.filterList[0]["index"] as int,
//             activeView: const Icon(
//               Icons.check,
//               color: Colors.blue,
//             ),
//             unActiveView: const Icon(
//               Icons.check,
//               color: Colors.transparent,
//             ),
//             // isDisable: true,
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// 分类弹出菜单
//   Widget getType() {
//     final List<Map<String, dynamic>> dataList = _myCardController.filterList[1]
//         ["dataList"] as List<Map<String, dynamic>>;
//
//     return Material(
//       child: Container(
//         color: DSColors.white,
//         height: 200,
//         child: SingleChildScrollView(
//           child: DSRadioGroup(
//             direction: Axis.horizontal,
//             onChange: (value) {
//               _myCardController.changeFilterTitle(
//                   _myCardController.currentFilterIndex, value!);
//               if (cancels != null) {
//                 cancels!();
//               }
//             },
//             labelDirection: CheckerLabelDirection.right,
//             optionList: dataList.map((Map<String, dynamic> value) {
//               return value["value"].toString();
//             }).toList(),
//             index: _myCardController.filterList[1]["index"] as int,
//             activeView: const Icon(
//               Icons.check,
//               color: Colors.blue,
//             ),
//             unActiveView: const Icon(
//               Icons.check,
//               color: Colors.transparent,
//             ),
//             // isDisable: true,
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// 筛选弹出底部按钮视图
//   Widget getFilterBottomBarView() {
//     return Container(
//       height: 48,
//       decoration: const BoxDecoration(
//           // color: Colors.orange,
//           ),
//       child: Row(
//         children: [
//           Expanded(
//             child: DSTouchable(
//               onPress: () {
//                 _myCardController.handleReset();
//                 _myCardController.handleRefreshList();
//               },
//               child: Container(
//                 alignment: Alignment.center,
//                 // color: DSColors.white,
//                 child: const Text("重置"),
//               ),
//             ),
//           ),
//           Expanded(
//             child: DSTouchable(
//               onPress: () {
//                 if (cancels != null) {
//                   cancels!();
//                   _myCardController.handleRefreshList();
//                 }
//               },
//               child: Container(
//                 alignment: Alignment.center,
//                 color: DSColors.blue,
//                 child: DSText(
//                   data: "完成",
//                   style: TextStyle(
//                     color: DSColors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// 筛选弹出菜单
//   Widget getFilterView() {
//     final List<Widget> temp = [];
//
//     for (int i = 0; i < _myCardController.filterLists.length; i++) {
//       final List<Map<String, dynamic>> dataList = _myCardController
//           .filterLists[i]["dataList"] as List<Map<String, dynamic>>;
//
//       temp.add(
//         Padding(
//           padding: const EdgeInsets.all(8),
//           child: Obx(
//             () => Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   _myCardController.filterLists[i]["title"].toString(),
//                   style: const TextStyle(
//                     color: Colors.grey,
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 10,
//                 ),
//                 Wrap(
//                   spacing: 10,
//                   runSpacing: 10,
//                   children: dataList.asMap().keys.map((index) {
//                     return DSTagTheme(
//                       data: DSTagThemeData(
//                           color:
//                               index == _myCardController.filterLists[i]["index"]
//                                   ? DSColors.primaryColor.withOpacity(0.2)
//                                   : DSColors.color_F8,
//                           titleStyle: TextStyle(
//                               fontSize: 12,
//                               color: index ==
//                                       _myCardController.filterLists[i]["index"]
//                                   ? DSColors.primaryColor
//                                   : DSColors.black9)),
//                       child: DSTag(
//                         title: dataList[index]["value"].toString(),
//                         click: () {
//                           if (index ==
//                               _myCardController.filterLists[i]["index"]) {
//                             _myCardController.changeFilterTitle(i, -1);
//                           } else {
//                             _myCardController.changeFilterTitle(i, index);
//                           }
//                         },
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }
//
//     return Container(
//       width: MediaQuery.of(context).size.width,
//       height: 250,
//       color: DSColors.white,
//       child: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               child: Row(
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: temp,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           getFilterBottomBarView(),
//         ],
//       ),
//     );
//   }
//
//   Widget _itemBuilder(CardInfoResponseData? item, int index) {
//     return Container(
//       margin: const EdgeInsets.only(
//         top: 12,
//         left: 16,
//         right: 16,
//       ),
//       child: CardItemPage(
//         item: item,
//         shareList: List.generate(
//           4,
//           (index) {
//             return shareListType(
//               icon: Icon(
//                 Icons.access_time,
//                 color: DSColors.white,
//               ),
//               text: "微信朋友圈",
//             );
//           },
//         ),
//         isFail: item?.merchantStatus == "0",
//         isIntelligentControl: true,
//         // isVerify: true,
//         onShareItem: (index) {
//           // print('print 10:57:点击了第 $index分享名片');
//         },
//         onFail: () {
//           DSDialog.show(
//             titleText: '提示',
//             messageText: '是否要删除该名片',
//           );
//           // print('print 10:57: 删除名片}');
//         },
//         onItem: (value) {
//           // print('print 10:55: 点击了名片}');
//           if (value != null) {
//             _myCardController.jumpCardDetails(item: value);
//           }
//         },
//         onDataAnalysis: (index) {
//           // print('print 10:59: 点击了数据分析}');
//           _myCardController.jumpDataAnalysis();
//         },
//         onOperatingPoint: () {
//           // print('print 10:59: 点击了经营点}');
//           _myCardController.jumpOperatingPoint();
//         },
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F6F6),
//       body: Column(
//         children: [
//           Container(
//             width: MediaQuery.of(context).size.width,
//             color: DSColors.white,
//             padding: const EdgeInsets.symmetric(
//               vertical: 8,
//               horizontal: 16,
//             ),
//             child: Row(
//               children: filterMenuBarView(),
//             ),
//           ),
//           Expanded(
//             // child: DSList<GetMyCardResponseData>.list(
//             //   listController: _myCardController.getMyCardDsListController,
//             //   frameRendering: false,
//             //   cacheable: false,
//             //   requestNetworkData: _myCardController.getMyCards,
//             //   itemBuilder: _itemBuilder,
//             // ),
//             child: RefreshIndicator(
//               color: DSColors.primaryColor,
//               onRefresh: _refresh,
//               child: Obx(() {
//                 return ListView.builder(
//                   controller: _scrollController,
//                   itemCount: _myCardController.cardDataList.length + 3,
//                   itemBuilder: (BuildContext context, int index) {
//                     if (index == 0) {
//                       return _myCardController.cardLiveList.isEmpty
//                           ? Container()
//                           : _getLiveBroadcastList();
//                     } else if (index == 1) {
//                       return Container(
//                         margin: const EdgeInsets.only(
//                           left: 16,
//                           right: 16,
//                           top: 12,
//                         ),
//                         child: const ManagementCardPage(),
//                       );
//                     } else if (index ==
//                         _myCardController.cardDataList.length + 2) {
//                       return Obx(
//                         () {
//                           return Container(
//                             color: Colors.transparent,
//                             height: 50,
//                             child: Center(
//                               child: DSText(
//                                 data: _myCardController.loadingState == 0
//                                     ? "正在加载..."
//                                     : _myCardController.loadingState == 1
//                                         ? "已加载完毕"
//                                         : "没有数据",
//                               ),
//                             ),
//                           );
//                         },
//                       );
//                     } else {
//                       final CardInfoResponseData item =
//                           _myCardController.cardDataList[index - 2];
//                       return _itemBuilder(item, index);
//                     }
//                   },
//                 );
//               }),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//   }
//
//   @override
//   // TODO: implement wantKeepAlive
//   bool get wantKeepAlive => true;
// }
