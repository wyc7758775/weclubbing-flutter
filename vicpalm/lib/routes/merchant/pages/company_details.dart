// import 'dart:async';
// import 'dart:convert';
//
// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
// import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/goods/controllers/promote_common.dart';
// import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_header.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_news_item.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_skeleton.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
// import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';
// import 'package:weclubbing_design/widgets/tag/tag.dart';
// import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
// import 'package:weclubbing_design/widgets/touchable/touchable.dart';
//
// export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
// export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
//
// @GetXRouteGetPage(
//     name: CompanyPageKeys.companyDetailsPage, binding: CompanyBinding)
//
// /// 企业详情/企业主页
// class CompanyDetails extends StatefulWidget {
//   ///
//   const CompanyDetails({Key? key}) : super(key: key);
//
//   @override
//   _CompanyDetailsState createState() => _CompanyDetailsState();
// }
//
// class _CompanyDetailsState extends State<CompanyDetails> {
//   /// 控制器
//   final _companyController = Get.find<CompanyController>();
//
//   /// 企业编码
//   late String _merchantCode;
//
//   /// 商品列表
//   List<CompanyGoodsList> goodsList = <CompanyGoodsList>[].obs;
//
//   /// 动态列表
//   List<CompanyNewsList> newsList = <CompanyNewsList>[].obs;
//
//   /// 商品列表页码
//   int page = 1;
//
//   /// 是否显示商品列表
//   final showGoodsList = false.obs;
//
//   /// 是否显示动态列表
//   final showNewsList = false.obs;
//
//   /// 是否显示签到
//   final showSign = false.obs;
//
//   /// 是否已签到
//   final signIn = false.obs;
//
//   /// 旗下精英数
//   final countParent = 0.obs;
//
//   /// 标题列表（tab）
//   final titleList = <Map>[].obs;
//
//   /// 是否收藏企业
//   final isCollection = false.obs;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _merchantCode = Get.arguments == null ? "" : Get.arguments.toString();
//     // _merchantCode = "664726862303105221";
//     if (_merchantCode.isEmpty) {
//       DSToast.show(text: "无效的企业编码");
//     } else {
//       Future.delayed(Duration.zero, () async {
//         /// 获取企业详情
//         await _companyController.getCompanyInfo(_merchantCode);
//
//         isCollection(_companyController
//                 .companyMap[_merchantCode]?.merchant?.isFavorites ==
//             1);
//
//         /// 初始化tabBar
//         initTitleBarData();
//
//         /// 商品列表
//         getGoodsList();
//
//         /// 动态列表
//         getNewsList();
//
//         /// 是否显示签到
//         _companyController
//             .getMerchantServiceIsVip(merchantCode: _merchantCode)
//             .then((value) {
//           showSign(value);
//         });
//
//         /// 是否已签到
//         _companyController
//             .checkSignInStatus(merchantCode: _merchantCode)
//             .then((value) {
//           signIn(value);
//         });
//
//         /// 旗下精英数
//         _companyController.getMerchantElitesCount().then((value) {
//           countParent(value);
//         });
//       });
//     }
//   }
//
//   /// 初始化tabBar
//   void initTitleBarData() {
//     final _configs =
//         _companyController.companyMap[_merchantCode]?.companyInfoConfig;
//     final _status = _companyController.companyMap[_merchantCode]?.companyStatus;
//
//     if (_configs == null) {
//       return;
//     }
//
//     CompanyInfoConfig? tabNews, tabProduct, tabSort;
//     for (final CompanyInfoConfig config in _configs) {
//       if (config.type == "clerkNewsName") {
//         tabNews = config;
//       } else if (config.type == "clerkProductName") {
//         tabProduct = config;
//       } else if (config.type == "merchantIndexCard") {
//         tabSort = config;
//       }
//     }
//
//     bool showGoods = false;
//     bool showNews = false;
//     List<Map<String, String>> titles = [];
//     if (_status != null &&
//         ((_status.event ?? 0) > 0 || (_status.eventCount ?? 0) > 0)) {
//       /// 智控分店名片里的商品列表和企业动态顺序展示：0（商品列表在前，企业动态在后），1（企业动态在前，商品列表在后），默认0;
//       if (tabSort != null) {
//         if (tabSort.value == "0") {
//           showGoods = true;
//           showNews = false;
//           titles = [
//             {"title": tabProduct?.value ?? "活动商品", "tag": "product"},
//             {"title": tabNews?.value ?? "企业动态", "tag": "news"}
//           ];
//         } else {
//           showGoods = false;
//           showNews = true;
//           titles = [
//             {"title": tabNews?.value ?? "企业动态", "tag": "news"},
//             {"title": tabProduct?.value ?? "活动商品", "tag": "product"}
//           ];
//         }
//       }
//     } else {
//       showNews = true;
//       titles = [
//         {"title": tabNews?.value ?? "企业动态", "tag": "news"}
//       ];
//     }
//
//     titleList(titles);
//     showGoodsList(showGoods);
//     showNewsList(showNews);
//   }
//
//   /// 获取商品数据
//   Future<bool> getGoodsList() async {
//     final temp = await _companyController.getCompanyGoods(_merchantCode, page);
//     if (temp.xList.isNotEmpty) {
//       goodsList.addAll(temp.xList);
//     }
//     return true;
//   }
//
//   /// 获取动态数据
//   Future<bool> getNewsList() async {
//     final temp = await _companyController.getCompanyNews(_merchantCode, page);
//     if (temp.xList!.isNotEmpty) {
//       newsList.addAll(temp.xList!);
//     }
//     return true;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: DSColors.color_F8,
//       body: Obx(() {
//         final _company = _companyController.companyMap[_merchantCode]?.merchant;
//         if (_company == null) {
//           return const CompanySkeleton();
//         }
//
//         return CustomScrollView(
//           slivers: [
//             SliverPersistentHeader(
//               pinned: true,
//               delegate: CompanyHeader(
//                   minHeight: MediaQuery.of(context).padding.top + 50,
//                   maxHeight: 430,
//                   isCollection: isCollection.value,
//                   merchantCode: _merchantCode),
//             ),
//             SliverToBoxAdapter(
//               child: getCompanyChart(),
//             ),
//             if (showSign.value)
//               SliverToBoxAdapter(
//                 child: MerchantSignIn(
//                   signIn: signIn,
//                   companyController: _companyController,
//                   merchantCode: _merchantCode,
//                 ),
//               ),
//             SliverPersistentHeader(
//               pinned: true,
//               delegate: CustomSliverDelegate(
//                 child: getTabBar(context),
//                 minHeight: 50,
//                 maxHeight: 50,
//               ),
//             ),
//             if (showGoodsList.value)
//               SliverPersistentHeader(
//                   pinned: true,
//                   delegate: CustomSliverDelegate(
//                       minHeight: 60, maxHeight: 60, child: getTypeView())),
//             if (showGoodsList.value)
//               SliverToBoxAdapter(child: getGoods(context)),
//             if (showGoodsList.value && newsList.isNotEmpty)
//               SliverToBoxAdapter(
//                 child: Container(
//                   margin:
//                       const EdgeInsets.symmetric(horizontal: 80, vertical: 30),
//                   child: DSTouchable(
//                     onPress: () {
//                       _companyController.currentIndex = 1;
//                       showNewsList(true);
//                       showGoodsList(false);
//                     },
//                     child: Container(
//                       height: 40,
//                       decoration: BoxDecoration(
//                           borderRadius:
//                               const BorderRadius.all(Radius.circular(20)),
//                           color: DSColors.white),
//                       child: Center(
//                         child: DSText(
//                           data: "点击查看企业动态",
//                           style: TextStyle(
//                               color: DSColors.primaryColor, fontSize: 18),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             if (showNewsList.value) SliverToBoxAdapter(child: getAddress()),
//             if (showNewsList.value)
//               SliverToBoxAdapter(
//                   child: MerchantElite(
//                       companyController: _companyController,
//                       merchantCode: _merchantCode,
//                       countParent: countParent)),
//             if (showNewsList.value)
//               SliverToBoxAdapter(
//                   child: MerchantPartner(
//                       companyController: _companyController,
//                       merchantCode: _merchantCode)),
//             if (showNewsList.value) SliverToBoxAdapter(child: getPartnerNews()),
//             if (showNewsList.value)
//               SliverPersistentHeader(
//                   pinned: true,
//                   delegate: CustomSliverDelegate(
//                       minHeight: 97, maxHeight: 97, child: getNewsType())),
//             if (showNewsList.value)
//               SliverToBoxAdapter(
//                 child: getCompanyNews(context),
//               )
//           ],
//         );
//       }),
//     );
//
//     /*
//     return Scaffold(
//       body: Center(
//         child: Container(
//           width: 200,
//           height: 200,
//           child: PieChart(
//             PieChartData(
//               // 初始位置
//                 centerSpaceRadius: double.negativeInfinity,
//                 startDegreeOffset: 270,
//                 pieTouchData: PieTouchData(enabled: false),
//                 sections: <PieChartSectionData>[
//                   PieChartSectionData(title: 'a', value: 10),
//                   PieChartSectionData(
//                       title: 'b', value: 20, color: DSColors.black12),
//                   PieChartSectionData(title: 'c', value: 30),
//                   PieChartSectionData(title: 'd', value: 40),
//                 ]),
//             swapAnimationDuration: const Duration(milliseconds: 150), // 可选
//             swapAnimationCurve: Curves.linear, // 可选
//           ),
//         ),
//       ),
//     );
//
//      */
//   }
//
//   /// 企业动态
//   Widget getCompanyNews(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       child: MediaQuery.removePadding(
//         context: context,
//         removeTop: true,
//         removeBottom: true,
//         child: Obx(() {
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: newsList.length,
//             itemBuilder: (BuildContext context, int index) {
//               final _news = newsList[index];
//               return CompanyNewsItem(
//                   news: _news,
//                   onCollectionBack: () {
//                     isCollection(true);
//                   });
//             },
//           );
//         }),
//       ),
//     );
//   }
//
//   /// 企业动态
//   Widget getNewsType() {
//     return Container(
//       color: DSColors.color_F8,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               margin: const EdgeInsets.only(top: 10),
//               child: DSText(
//                 data: "动态",
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                     color: DSColors.black),
//               )),
//           getTypeView(),
//         ],
//       ),
//     );
//   }
//
//   /// 企业地址
//   Widget getAddress() {
//     return Obx(() {
//       final _company = _companyController.companyMap[_merchantCode]?.merchant;
//       if (_company == null) {
//         return Container();
//       }
//
//       final String intro = _company.intro ?? "";
//
//       return Container(
//         margin: const EdgeInsets.all(12),
//         padding: const EdgeInsets.only(left: 10, top: 20),
//         decoration: BoxDecoration(
//             borderRadius: const BorderRadius.all(Radius.circular(10)),
//             color: DSColors.white),
//         child: Column(
//           children: [
//             Container(
//               padding: const EdgeInsets.only(bottom: 20),
//               decoration: BoxDecoration(
//                 border: Border(bottom: BorderSide(color: DSColors.color_E5)),
//               ),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Icon(
//                     Icons.location_on_outlined,
//                     size: 16,
//                     color: DSColors.black9,
//                   ),
//                   const SizedBox(
//                     width: 6,
//                   ),
//                   Expanded(
//                       child: DSText(
//                     data: _company.addr,
//                     style: TextStyle(fontSize: 12, color: DSColors.black),
//                   )),
//                   DSTouchable(
//                       onPress: () async {
//                         Get.toNamed<dynamic>(CompanyPageKeys.merchantNavigation,
//                             parameters: {
//                               "name": _company.name ?? "",
//                               "lat": _company.lat.toString(),
//                               "lng": _company.lng.toString(),
//                               "address": _company.addr ?? ""
//                             });
//                       },
//                       child: Container(
//                         width: 50,
//                         decoration: BoxDecoration(
//                           border: Border(
//                               left: BorderSide(color: DSColors.color_E5)),
//                         ),
//                         child: Center(
//                           child: DSText(
//                             data: "导航",
//                             style:
//                                 TextStyle(fontSize: 12, color: DSColors.black9),
//                           ),
//                         ),
//                       ))
//                 ],
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.only(top: 25, bottom: 20),
//               child: IntrinsicHeight(
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Icon(
//                       Icons.list_alt_rounded,
//                       color: DSColors.black9,
//                       size: 16,
//                     ),
//                     const SizedBox(
//                       width: 6,
//                     ),
//                     Expanded(
//                       child: DSText(
//                         data: intro,
//                         style: TextStyle(fontSize: 12, color: DSColors.black),
//                         overflow: _companyController.showDetails
//                             ? TextOverflow.visible
//                             : TextOverflow.ellipsis,
//                         maxLines: _companyController.showDetails ? null : 3,
//                       ),
//                     ),
//                     DSTouchable(
//                       onPress: () {
//                         _companyController.showDetails =
//                             !_companyController.showDetails;
//                       },
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           SizedBox(
//                             width: 50,
//                             child: Center(
//                               child: Icon(
//                                 _companyController.showDetails
//                                     ? Icons.keyboard_arrow_up
//                                     : Icons.keyboard_arrow_down,
//                                 color: DSColors.black9,
//                                 size: 15,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             )
//           ],
//         ),
//       );
//     });
//   }
//
//   /// 合伙人动态
//   Widget getPartnerNews() {
//     return Container(
//       height: 70,
//       margin: const EdgeInsets.only(top: 10, left: 12, right: 12),
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.all(Radius.circular(10)),
//         color: DSColors.white,
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 DSText(
//                   data: "合伙人动态",
//                   style: TextStyle(
//                       fontSize: 14,
//                       color: DSColors.primaryColor,
//                       fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(
//                   height: 6,
//                 ),
//                 DSText(
//                   data: "查看当日最热合伙人等",
//                   style: TextStyle(fontSize: 12, color: DSColors.black),
//                 ),
//               ],
//             ),
//           ),
//           DSTouchable(
//               child: DSText(
//             data: "查看动态",
//             style: TextStyle(color: DSColors.black9),
//           )),
//         ],
//       ),
//     );
//   }
//
//   /// 分类
//   Widget getTypeView() {
//     return Obx(() {
//       List<Widget> list = [];
//
//       if (_companyController.currentIndex == 0) {
//         final _goodsType =
//             _companyController.companyMap[_merchantCode]?.companyGoodsType;
//         if (_goodsType == null) {
//           return Container();
//         }
//
//         list = (_goodsType.typeList).asMap().keys.map((index) {
//           return DSTagTheme(
//               data: DSTagThemeData(
//                 color: _companyController.classIndex == index
//                     ? DSColors.primaryColor
//                     : DSColors.white,
//                 titleStyle: TextStyle(
//                   color: _companyController.classIndex == index
//                       ? DSColors.white
//                       : DSColors.black,
//                 ),
//               ),
//               child: DSTag(
//                 click: () {
//                   _companyController.classIndex = index;
//                 },
//                 title: _goodsType.typeList[index].name ?? "",
//               ));
//         }).toList();
//       } else {
//         final _newsType =
//             _companyController.companyMap[_merchantCode]?.companyNewsTypes;
//         if (_newsType == null) {
//           return Container();
//         }
//
//         list = _newsType.asMap().keys.map((index) {
//           return DSTagTheme(
//               data: DSTagThemeData(
//                 color: _companyController.typeIndex == index
//                     ? DSColors.primaryColor
//                     : DSColors.white,
//                 titleStyle: TextStyle(
//                   color: _companyController.typeIndex == index
//                       ? DSColors.white
//                       : DSColors.black,
//                 ),
//               ),
//               child: DSTag(
//                 click: () {
//                   _companyController.typeIndex = index;
//                 },
//                 title: _newsType[index].typeName ?? "",
//               ));
//         }).toList();
//       }
//
//       return Container(
//         height: 60,
//         padding: const EdgeInsets.symmetric(horizontal: 12),
//         color: DSColors.color_F8,
//         child: Row(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Wrap(
//                   spacing: 15,
//                   children: list,
//                 ),
//               ),
//             ),
//             if (_companyController.currentIndex == 0)
//               DSTouchable(
//                 onPress: () {},
//                 child: Icon(
//                   Icons.view_quilt_outlined,
//                   color: DSColors.black,
//                   size: 20,
//                 ),
//               ),
//           ],
//         ),
//       );
//     });
//   }
//
//   /// 标题栏tabBar
//   Widget getTabBar(BuildContext context) {
//     return Obx(() {
//       if (titleList.isEmpty) {
//         return Container();
//       }
//
//       return Container(
//         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//         decoration: BoxDecoration(
//           borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(10), topRight: Radius.circular(10)),
//           color: DSColors.white,
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: titleList.asMap().keys.map((index) {
//             return DSTouchable(
//               onPress: () {
//                 _companyController.currentIndex = index;
//
//                 if (titleList[index]["tag"].toString() == "product") {
//                   showGoodsList(true);
//                   showNewsList(false);
//                 } else {
//                   showGoodsList(false);
//                   showNewsList(true);
//                 }
//               },
//               child: Column(
//                 children: [
//                   DSText(
//                     data: titleList[index]["title"].toString(),
//                     style: TextStyle(
//                         fontSize: 18,
//                         color: _companyController.currentIndex == index
//                             ? DSColors.primaryColor
//                             : DSColors.black6,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   if (_companyController.currentIndex == index)
//                     Container(
//                       height: 4,
//                       width: 15,
//                       margin: const EdgeInsets.only(top: 2),
//                       decoration: BoxDecoration(
//                         color: DSColors.primaryColor,
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(2)),
//                       ),
//                     )
//                 ],
//               ),
//             );
//           }).toList(),
//         ),
//       );
//     });
//   }
//
//   /// 图表
//   Widget getCompanyChart() {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
//       height: 660,
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//           borderRadius: const BorderRadius.all(Radius.circular(8)),
//           color: DSColors.white),
//     );
//   }
//
//   /// 活动商品
//   Widget getGoods(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       child: MediaQuery.removePadding(
//         context: context,
//         removeTop: true,
//         removeBottom: true,
//         child: Obx(() {
//           return DSWaterfallFlow.builder(
//             itemCount: goodsList.length, //_homeController.productList.length,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate:
//                 const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               mainAxisSpacing: 10,
//               crossAxisSpacing: 10,
//             ),
//             itemBuilder: (BuildContext context, int index) {
//               final _goods = goodsList[index];
//               final _company = _goods.merchant;
//               final Map<String, dynamic> _goodsImages = json.decode(
//                 _goods.fileJson.toString(),
//               ) as Map<String, dynamic>;
//
//               final image = Commons.getGoodsPoster(_goods.fileJson.toString());
//
//               return DSTouchable(
//                 onPress: () {
//                   Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
//                       arguments: _goods.code);
//                 },
//                 child: VideoGoodsView(
//                   // id: _goods.id,
//                   companyName: _company.name,
//                   goodsName: _goods.title,
//                   companyImage: _company.bgUrls[0],
//                   price: _goods.minPriceYuan,
//                   goodsImage: image,
//                 ),
//               );
//             },
//           );
//         }),
//         // child: DSList.waterfallFlow(
//         //
//         //   dataToJson: (item) {
//         //
//         // }, itemBuilder: (Object? item, int index) {
//         //
//         // }, dataFromJson: (Map<String, dynamic> ) {
//         //
//         // }, requestNetworkData: (int pageIndex) {
//         //
//         // },
//         //
//         // ),
//       ),
//     );
//   }
// }
//
// /// 合伙人
// class MerchantPartner extends StatelessWidget {
//   ///
//   const MerchantPartner({
//     Key? key,
//     required CompanyController companyController,
//     required String merchantCode,
//   })  : _companyController = companyController,
//         _merchantCode = merchantCode,
//         super(key: key);
//
//   final CompanyController _companyController;
//   final String _merchantCode;
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       bool showApply = false;
//       //非自己的店，没申请过，非公共事务
//       final merchant = _companyController.companyMap[_merchantCode];
//       if (merchant?.merchant?.userId == Get.find<UserController>().userId) {
//         showApply = false;
//       }
//       if (Get.find<UserController>().userInfo.merchantType == 'official' ||
//           (Get.find<UserController>().userInfo.merchantType == 'merchat' &&
//               Get.find<UserController>().userInfo.official == 1)) {
//         showApply = false;
//       }
//
//       if (showApply) {
//         return Container(
//           height: 40,
//           padding: const EdgeInsets.symmetric(horizontal: 10),
//           margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
//           decoration: BoxDecoration(
//             borderRadius: const BorderRadius.all(Radius.circular(10)),
//             color: DSColors.primaryColor.withOpacity(0.2),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 margin: const EdgeInsets.only(right: 10),
//                 width: 15,
//                 height: 15,
//                 decoration: BoxDecoration(
//                     borderRadius: const BorderRadius.all(Radius.circular(10)),
//                     color: DSColors.primaryColor),
//                 child: Center(
//                   child: Icon(
//                     Icons.star,
//                     color: DSColors.white,
//                     size: 10,
//                   ),
//                 ),
//               ),
//               Expanded(
//                 child: DSText(
//                   data: "申请成为合伙人",
//                   style: TextStyle(color: DSColors.primaryColor, fontSize: 12),
//                 ),
//               ),
//               Icon(
//                 Icons.keyboard_arrow_right,
//                 size: 18,
//                 color: DSColors.primaryColor,
//               )
//             ],
//           ),
//         );
//       } else {
//         return Container();
//       }
//     });
//   }
// }
//
// /// 旗下精英
// class MerchantElite extends StatelessWidget {
//   ///
//   const MerchantElite({
//     Key? key,
//     required CompanyController companyController,
//     required String merchantCode,
//     required this.countParent,
//   })  : _companyController = companyController,
//         _merchantCode = merchantCode,
//         super(key: key);
//
//   final CompanyController _companyController;
//   final String _merchantCode;
//
//   /// 精英数
//   final RxInt countParent;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 60,
//       margin: const EdgeInsets.only(left: 12, right: 12, top: 10),
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.all(Radius.circular(10)),
//         color: DSColors.white,
//       ),
//       child: Row(
//         children: [
//           Container(
//             margin: const EdgeInsets.only(right: 15),
//             width: 25,
//             height: 25,
//             decoration: BoxDecoration(
//                 borderRadius: const BorderRadius.all(Radius.circular(10)),
//                 color: DSColors.black3),
//             child: Center(
//               child: Icon(
//                 Icons.flag,
//                 color: DSColors.white,
//                 size: 18,
//               ),
//             ),
//           ),
//           Expanded(
//             child: DSText(
//               data: "旗下精英",
//               style: TextStyle(color: DSColors.black, fontSize: 14),
//             ),
//           ),
//           Stack(
//             alignment: Alignment.bottomCenter,
//             children: [
//               Positioned(
//                 bottom: 0,
//                 left: 8,
//                 right: 8,
//                 child: Container(
//                   height: 8,
//                   color: DSColors.color_F8CA93,
//                 ),
//               ),
//               Row(
//                 children: [
//                   Obx(() {
//                     String countStr = "";
//                     final isPartner =
//                         _companyController.companyMap[_merchantCode]?.role;
//                     if (countParent.value <= 20 &&
//                         isPartner != null &&
//                         int.parse(isPartner) < 0) {
//                       countStr = "1-20";
//                     } else {
//                       countStr = countParent.value.toString();
//                     }
//                     return DSText(
//                       data: countStr,
//                       style: TextStyle(fontSize: 18, color: DSColors.black),
//                     );
//                   }),
//                   DSText(
//                     data: "人",
//                     style: TextStyle(fontSize: 12, color: DSColors.black),
//                   ),
//                 ],
//               )
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }
//
// /// 签到
// class MerchantSignIn extends StatelessWidget {
//   ///
//   const MerchantSignIn({
//     Key? key,
//     required this.signIn,
//     required CompanyController companyController,
//     required String merchantCode,
//   })  : _companyController = companyController,
//         _merchantCode = merchantCode,
//         super(key: key);
//
//   /// 是否已签到
//   final RxBool signIn;
//   final CompanyController _companyController;
//   final String _merchantCode;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//         height: 55,
//         margin: const EdgeInsets.only(left: 12, right: 12, top: 10),
//         padding: const EdgeInsets.symmetric(horizontal: 12),
//         decoration: BoxDecoration(
//             borderRadius: const BorderRadius.all(Radius.circular(10)),
//             color: DSColors.white),
//         child: Obx(() {
//           if (signIn.value) {
//             return Row(
//               children: [
//                 Icon(
//                   Icons.today_outlined,
//                   color: DSColors.black9,
//                   size: 30,
//                 ),
//                 const SizedBox(
//                   width: 8,
//                 ),
//                 Expanded(
//                     child: DSText(
//                   data: "签到今日已签到，请明日再来",
//                   style: TextStyle(fontSize: 12, color: DSColors.black9),
//                 )),
//                 Container(
//                   width: 65,
//                   height: 30,
//                   decoration: BoxDecoration(
//                       borderRadius:
//                           const BorderRadius.all(Radius.circular(17.5)),
//                       color: DSColors.black9),
//                   child: Center(
//                     child: DSText(
//                       data: "签到",
//                       style: TextStyle(fontSize: 12, color: DSColors.white),
//                     ),
//                   ),
//                 )
//               ],
//             );
//           } else {
//             return Row(
//               children: [
//                 Icon(
//                   Icons.today_outlined,
//                   color: DSColors.primaryColor,
//                   size: 30,
//                 ),
//                 const SizedBox(
//                   width: 8,
//                 ),
//                 Expanded(
//                     child: DSText(
//                   data: "签到领积分",
//                   style: TextStyle(fontSize: 14, color: DSColors.primaryColor),
//                 )),
//                 DSTouchable(
//                     onPress: () {
//                       _companyController
//                           .merchantSignIn(merchantCode: _merchantCode)
//                           .then((value) {
//                         signIn(value);
//                       });
//                     },
//                     child: Container(
//                       width: 65,
//                       height: 30,
//                       decoration: BoxDecoration(
//                           borderRadius:
//                               const BorderRadius.all(Radius.circular(17.5)),
//                           color: DSColors.primaryColor),
//                       child: Center(
//                         child: DSText(
//                           data: "签到",
//                           style: TextStyle(fontSize: 14, color: DSColors.white),
//                         ),
//                       ),
//                     ))
//               ],
//             );
//           }
//         }));
//   }
// }
//
// /// 企业头
// class MerchantHeader extends StatefulWidget {
//   ///
//   const MerchantHeader({Key? key}) : super(key: key);
//
//   @override
//   _MerchantHeaderState createState() => _MerchantHeaderState();
// }
//
// class _MerchantHeaderState extends State<MerchantHeader> {
//   @override
//   Widget build(BuildContext context) {
//     return Container();
//   }
// }
