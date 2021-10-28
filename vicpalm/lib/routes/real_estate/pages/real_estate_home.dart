// import 'dart:ui';
//
// import 'package:amap_flutter_base/amap_flutter_base.dart';
// import 'package:amap_flutter_map/amap_flutter_map.dart';
// import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
// import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
// import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
// import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/pages/company_details.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_news_item.dart';
// import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
// import 'package:com_weclubbing_vicpalm/routes/real_estate/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/real_estate/controllers/real_estate_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_folds.dart';
// import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_list.dart';
// import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
// import 'package:extended_sliver/extended_sliver.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_easyrefresh/easy_refresh.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_design/widgets/swipe/swipe.dart';
// import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
// import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
// import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';
// import 'package:weclubbing_design/widgets/touchable/touchable.dart';
//
// export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
// export 'package:com_weclubbing_vicpalm/routes/real_estate/constants/page_keys.dart';
//
// /// 房产项目主页
// @GetXRouteGetPage(
//     name: RealEstatePageKeys.realEstateHome, binding: CompanyBinding)
// class RealEstateHome extends StatefulWidget {
//   ///
//   const RealEstateHome({Key? key}) : super(key: key);
//
//   @override
//   _RealEstateHomeState createState() => _RealEstateHomeState();
// }
//
// class _RealEstateHomeState extends State<RealEstateHome> {
//   ///  控制器
//   final controller = Get.find<CompanyController>();
//
//   /// 房地产控制器
//   final reController = Get.find<RealEstateController>();
//
//   /// 滚动头滑动高度
//   final offset = 0.0.obs;
//
//   /// 滚动头总高度
//   final maxHeight = 1.0.obs;
//
//   /// 滚动控制器
//   final scroll = ScrollController();
//
//   /// 展示索引，项目或者咨询
//   final currentIndex = 0.obs;
//
//   /// 是否展示项目简介
//   final showDetail = false.obs;
//
//   /// 房产项目索引
//   final houseProjectIndex = 0.obs;
//
//   /// 项目周边索引
//   final houseProjectPeripheryIndex = 0.obs;
//
//   /// 房产项目实体
//   final merchantInfo = CompanyInfo().obs;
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
//   /// 房产项目Code
//   late String merchantCode;
//
//   /// 项目列表
//   final estateList = <EstateListList>[].obs;
//
//   /// 资讯列表
//   final newsDataList = <CompanyNewsList>[].obs;
//
//   /// 资讯列表控制器
//   final easyController = EasyRefreshController();
//
//   /// 楼市资料列表
//   final documentList = <EstateFolds>[].obs;
//
//   /// 资讯列表页码
//   int pageIndex = 1;
//
//   /// 资讯标题key
//   final GlobalKey newsKey = GlobalKey();
//   final GlobalKey key2 = GlobalKey();
//   final GlobalKey key3 = GlobalKey();
//
//   /// 资讯标题Y
//   double newsY = 0;
//
//   @override
//   void initState() {
//     super.initState();
//
//     merchantCode = "664927011885103266"; //Get.arguments.toString();
//
//     controller.getMerchant(merchantCode: merchantCode, info: merchantInfo);
//
//     reController.getEstates(storeCode: merchantCode, callBack: estateList);
//
//     /// 是否显示签到
//     controller
//         .getMerchantServiceIsVip(merchantCode: merchantCode)
//         .then((value) {
//       showSign(value);
//     });
//
//     /// 是否已签到
//     controller.checkSignInStatus(merchantCode: merchantCode).then((value) {
//       signIn(value);
//     });
//
//     /// 旗下精英数
//     controller.getMerchantElitesCount().then((value) {
//       countParent(value);
//     });
//
//     scroll.addListener(() {
//       final of = scroll.offset;
//       if (of > newsY && currentIndex.value != 1) {
//         currentIndex(1);
//       } else if (of < newsY && currentIndex.value != 0) {
//         currentIndex(0);
//       }
//     });
//
//     reController.getProjectDocument(merchantCode: merchantCode).then((value) {
//       documentList.addAll(value);
//     });
//
//     getNewsDataList();
//   }
//
//   /// 资讯
//   Future<void> getNewsDataList() async {
//     controller
//         .getCompanyNewsList(merchantCode: merchantCode, page: pageIndex++)
//         .then((value) {
//       if (value.xList != null) {
//         newsDataList.addAll(value.xList!);
//         if (newsDataList.length == value.count) {
//           easyController.finishLoad(noMore: true);
//         }
//       }
//     });
//   }
//
//   /// 获取咨询Y
//   double getNewsY() {
//     final temp = newsKey.currentContext!.findRenderObject() as RenderBox;
//
//     double y = temp.localToGlobal(Offset.zero).dy +
//         offset.value -
//         temp.size.height -
//         MediaQueryData.fromWindow(window).padding.top -
//         10;
//
//     newsY = y;
//
//     return y;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PageWidget(
//       showAppBar: false,
//       body: Container(
//         padding: EdgeInsets.only(
//             bottom: MediaQueryData.fromWindow(window).padding.bottom),
//         child: EasyRefresh(
//           onLoad: getNewsDataList,
//           child: CustomScrollView(
//             key: key2,
//             controller: scroll,
//             slivers: [
//               SliverPinnedPersistentHeader(
//                 delegate: MySliverPinnedPersistentHeaderDelegate(
//                     maxExtentProtoType: getHeader(),
//                     minExtentProtoType: getNav(),
//                     offset: offset,
//                     maxHeight: maxHeight),
//               ),
//               // SliverPersistentHeader(
//               //     pinned: true,
//               //     delegate: CustomSliverDelegate(
//               //       minHeight: 80,
//               //       maxHeight: 355,
//               //       child: Stack(
//               //         alignment: Alignment.center,
//               //         children: [
//               //           Positioned(
//               //               left: 0,
//               //               right: 0,
//               //               top: 0,
//               //               height: 355,
//               //               child: getHeader()),
//               //           Positioned(
//               //               left: 0,
//               //               right: 0,
//               //               top: 0,
//               //               height: 80,
//               //               child: getNav())
//               //         ],
//               //       ),
//               //     )),
//               // SliverToBoxAdapter(
//               //   child: Container(
//               //     height: 300,
//               //     child: OverflowBox(
//               //       alignment: Alignment.topLeft,
//               //       maxWidth: 400.0,
//               //       maxHeight: 400.0,
//               //       child: Container(
//               //         color: Colors.blueGrey,
//               //         width: 400.0,
//               //         height: 400.0,
//               //       ),
//               //     ),
//               //   ),
//               // ),
//               SliverToBoxAdapter(
//                 child: Container(
//                   margin: EdgeInsets.symmetric(vertical: 100),
//                   height: 200,
//                   color: Colors.red,
//                   child: FittedBox(
//                     child: Container(
//                       height: 300,
//                       width: 100,
//                       color: Colors.yellow,
//                     ),
//                   ),
//                 ),
//               ),
//               SliverToBoxAdapter(
//                 child: Obx(() {
//                   if (!showSign.value) {
//                     return Container();
//                   }
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 2),
//                     child: MerchantSignIn(
//                       signIn: signIn,
//                       merchantCode: merchantCode,
//                       companyController: controller,
//                     ),
//                   );
//                 }),
//               ),
//               SliverToBoxAdapter(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 2),
//                   child: MerchantElite(
//                       companyController: controller,
//                       merchantCode: merchantCode,
//                       countParent: countParent),
//                 ),
//               ),
//               SliverToBoxAdapter(
//                 child: getSourceList(),
//               ),
//               SliverToBoxAdapter(
//                 child: getHouseProject(),
//               ),
//               SliverToBoxAdapter(
//                 child: Obx(() {
//                   if (estateList.isEmpty) {
//                     return Container();
//                   }
//
//                   final estate = estateList[houseProjectIndex.value];
//
//                   double lat =
//                       double.parse(estate.orderRealEstateAttach?.lat ?? "0");
//                   double lng =
//                       double.parse(estate.orderRealEstateAttach?.lng ?? "0");
//
//                   String tag = "";
//                   if ((estate.orderRealEstateAttach?.estateSurroundingInfos ??
//                           [])
//                       .isNotEmpty) {
//                     tag = estate.orderRealEstateAttach!
//                             .estateSurroundingInfos![0].title ??
//                         "";
//                   }
//
//                   if (tag.isEmpty) {
//                     return Container();
//                   }
//
//                   return ProjectPeriphery(
//                     lat: lat,
//                     lng: lng,
//                     tag: tag,
//                   );
//                 }),
//               ),
//               SliverToBoxAdapter(
//                 child: getGoodsList(),
//               ),
//               SliverToBoxAdapter(
//                 child: getHouseDocument(),
//               ),
//               SliverToBoxAdapter(
//                 child: getNewsListTitle(),
//               ),
//               Obx(() {
//                 return SliverList(
//                     delegate: SliverChildBuilderDelegate((context, index) {
//                   final _news = newsDataList[index];
//                   return Container(
//                     margin: const EdgeInsets.symmetric(horizontal: 16),
//                     child: CompanyNewsItem(
//                       news: _news,
//                     ),
//                   );
//                 }, childCount: newsDataList.length));
//               }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// 货源列表
//   Widget getSourceList() {
//     return Container(
//       height: 80,
//       margin: const EdgeInsets.only(left: 16, right: 16, top: 12),
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: const Color(0xffE2F0FF)),
//       child: Stack(
//         children: [
//           Positioned(
//             left: 16,
//             bottom: 12,
//             child: DSTouchable(
//                 child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//               decoration: BoxDecoration(
//                 color: DSColors.primaryColor,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Text(
//                 "我要代理",
//                 style: TextStyle(fontSize: 12, color: DSColors.white),
//               ),
//             )),
//           )
//         ],
//       ),
//     );
//   }
//
//   /// 房产项目
//   Widget getHouseProject() {
//     return Container(
//       margin: const EdgeInsets.only(left: 16, right: 16, top: 34),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "房产项目",
//                 style: TextStyle(
//                   color: DSColors.black,
//                   fontSize: 16,
//                 ),
//               ),
//               Text(
//                 "更多项目",
//                 style: TextStyle(color: DSColors.black9, fontSize: 12),
//               ),
//             ],
//           ),
//           Obx(() {
//             if (estateList.isEmpty) {
//               return Container();
//             }
//             final estate = estateList[houseProjectIndex.value];
//             String title = estate.title ?? "";
//             String price = "￥${estate.orderRealEstateAttach?.price ?? ""}";
//             String type = estate.orderRealEstateAttach?.type ?? "";
//             double maxArea = 0, minArea = 0;
//             for (final temp in estate.orderRealEstateAttach?.estateUnitInfos ??
//                 <EstateListListOrderRealEstateAttachEstateUnitInfos>[]) {
//               if (temp.buildingArea != null) {
//                 double buildingArea = double.parse(temp.buildingArea!);
//                 if (maxArea == 0 && minArea == 0) {
//                   maxArea = buildingArea;
//                   minArea = buildingArea;
//                 }
//                 if (maxArea < buildingArea) {
//                   maxArea = buildingArea;
//                 }
//                 if (minArea > buildingArea) {
//                   minArea = buildingArea;
//                 }
//               }
//             }
//             String area = "";
//             if (minArea == maxArea && maxArea != 0) {
//               area = "$minArea㎡";
//             } else {
//               area = "$minArea - $maxArea ㎡";
//             }
//
//             String unit = estate.orderRealEstateAttach?.unitDesc ?? "";
//
//             String address = estate.orderRealEstateAttach?.address ?? "";
//
//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   margin: const EdgeInsets.only(top: 13, bottom: 8),
//                   child: SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Wrap(
//                       crossAxisAlignment: WrapCrossAlignment.end,
//                       children: estateList.asMap().keys.map((index) {
//                         final item = estateList[index];
//                         final image =
//                             Commons.getGoodsImg(item.fileJson ?? "").isEmpty
//                                 ? ""
//                                 : Commons.getGoodsImg(item.fileJson ?? "")[0]
//                                     .toString();
//                         return DSTouchable(
//                           onPress: () {
//                             houseProjectIndex(index);
//                           },
//                           child: Container(
//                             margin: EdgeInsets.only(
//                                 left: index == 0
//                                     ? 0
//                                     : houseProjectIndex.value == index
//                                         ? 16
//                                         : 12,
//                                 right: index == estateList.length - 1
//                                     ? 0
//                                     : houseProjectIndex.value == index
//                                         ? 16
//                                         : 12),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(
//                                   index == houseProjectIndex.value ? 8 : 4),
//                               child: Stack(
//                                 alignment: Alignment.bottomCenter,
//                                 children: [
//                                   Image.network(
//                                     image,
//                                     width: index == houseProjectIndex.value
//                                         ? 80
//                                         : 64,
//                                     height: index == houseProjectIndex.value
//                                         ? 60
//                                         : 46,
//                                     fit: BoxFit.cover,
//                                   )
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Container(
//                   padding: const EdgeInsets.only(
//                       left: 16, right: 16, top: 18, bottom: 22),
//                   decoration: BoxDecoration(
//                     color: DSColors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     children: [
//                       Row(
//                         children: [
//                           Expanded(
//                             child: Text(
//                               title,
//                               style: TextStyle(
//                                   color: DSColors.black, fontSize: 14),
//                             ),
//                           )
//                         ],
//                       ),
//                       const SizedBox(
//                         height: 20,
//                       ),
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Container(
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(20),
//                                 color: DSColors.primaryColor),
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 6, vertical: 3),
//                             child: Text(
//                               "首付",
//                               style: TextStyle(
//                                   color: DSColors.white, fontSize: 12),
//                             ),
//                           ),
//                           const SizedBox(
//                             width: 8,
//                           ),
//                           Text(
//                             price,
//                             style: TextStyle(color: DSColors.red, fontSize: 16),
//                           ),
//                           Text(
//                             "起",
//                             style:
//                                 TextStyle(color: DSColors.black, fontSize: 10),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         children: [
//                           Expanded(
//                               child: Row(
//                             children: [
//                               Text(
//                                 "类型",
//                                 style: TextStyle(
//                                     color: DSColors.black9, fontSize: 14),
//                               ),
//                               const SizedBox(
//                                 width: 12,
//                               ),
//                               Text(
//                                 type,
//                                 style: TextStyle(
//                                     color: DSColors.black, fontSize: 14),
//                               ),
//                             ],
//                           )),
//                           Expanded(
//                               child: Row(
//                             children: [
//                               Text(
//                                 "建筑面积",
//                                 style: TextStyle(
//                                     color: DSColors.black9, fontSize: 14),
//                               ),
//                               const SizedBox(
//                                 width: 12,
//                               ),
//                               Text(
//                                 area,
//                                 style: TextStyle(
//                                     color: DSColors.black, fontSize: 14),
//                               ),
//                             ],
//                           ))
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         children: [
//                           Text(
//                             "户型",
//                             style:
//                                 TextStyle(color: DSColors.black9, fontSize: 14),
//                           ),
//                           const SizedBox(
//                             width: 12,
//                           ),
//                           Text(
//                             unit,
//                             style:
//                                 TextStyle(color: DSColors.black, fontSize: 14),
//                           )
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Icon(
//                             Icons.location_on_outlined,
//                             size: 20,
//                             color: DSColors.black3,
//                           ),
//                           Expanded(
//                               child: Text(
//                             address,
//                             style:
//                                 TextStyle(color: DSColors.black, fontSize: 14),
//                           )),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//             );
//           }),
//         ],
//       ),
//     );
//   }
//
//   /// 商品列表
//   Widget getGoodsList() {
//     return DSTouchable(
//       child: Container(
//         margin: const EdgeInsets.only(left: 16, right: 16, top: 24),
//         padding: const EdgeInsets.all(6),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           color: DSColors.white,
//         ),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(4),
//               child: Image.network(
//                 CardCommon.squareImage,
//                 width: 48,
//                 height: 48,
//                 fit: BoxFit.cover,
//               ),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//                 child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "商品列表",
//                   style: TextStyle(fontSize: 14, color: DSColors.primaryColor),
//                 ),
//                 const SizedBox(
//                   height: 6,
//                 ),
//                 Text(
//                   "快来看看有没有你喜欢的",
//                   style: TextStyle(fontSize: 12, color: DSColors.black9),
//                 ),
//               ],
//             )),
//             Icon(
//               Icons.keyboard_arrow_right,
//               size: 20,
//               color: DSColors.black9,
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// 楼市资料
//   Widget getHouseDocument() {
//     return Container(
//       margin: const EdgeInsets.only(left: 16, right: 16, top: 26),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "楼市资料",
//                 style: TextStyle(color: DSColors.black, fontSize: 16),
//               ),
//               Text(
//                 "更多资料",
//                 style: TextStyle(color: DSColors.black9, fontSize: 12),
//               )
//             ],
//           ),
//           const SizedBox(
//             height: 12,
//           ),
//           SizedBox(
//             height: 160,
//             child: Obx(() {
//               return ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: documentList.length,
//                 itemBuilder: (BuildContext context, int index) {
//                   final item = documentList[index];
//                   final size = item.fileSize ?? "";
//                   Widget content = Container();
//                   switch (item.typeId) {
//                     case "1": // 视频类型
//                       content = Image.network(
//                         item.url ?? "",
//                         fit: BoxFit.fill,
//                       );
//                       break;
//                     case "2": // 图片类型
//                       content = Image.network(
//                         item.url ?? "",
//                         fit: BoxFit.fill,
//                       );
//                       break;
//                     case "3": // 文档类型
//                       // if ((item.url??"").startsWith("https")) {
//                       //   this.openView("HtmlContent",{content:{title:data.title,url:"https://vip.ow365.cn/?i=20952&ssl=1&furl=" + data.url}})
//                       // } else {
//                       //   this.openView("HtmlContent",{content:{title:data.title,url:"http://vip.ow365.cn/?i=20952&furl=" + data.url}})
//                       // }
//                       break;
//                     case "4": // 音乐类型
//                       // this.openView("HtmlContent",{content:{title:data.title,url:data.url}})
//                       break;
//                     case "5": // 3d类型
//                       // if (data.url) {
//                       //   this.openView("HtmlContent",{content:{title:data.title,url:data.url}})
//                       // } else {
//                       //   if (data && data.address && data.lng && data.lat) {
//                       //     let address=data.address.replace(/\s/g,"")
//                       //     let lng=parseFloat(data.lng)
//                       //     let lat=parseFloat(data.lat)
//                       //     this.openView("LocationFullScreen",{location:{lng:lng, lat:lat, addr:address, name:"定位导航"}})
//                       //   }
//                       // }
//                       break;
//                     default:
//                       break;
//                   }
//
//                   return Container(
//                     width: 110,
//                     margin: EdgeInsets.only(right: (index == 10 - 1) ? 0 : 10),
//                     decoration: BoxDecoration(
//                       color: DSColors.white,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Container(
//                           width: 110,
//                           height: 110,
//                           padding: const EdgeInsets.all(20),
//                           child: Stack(
//                             alignment: Alignment.center,
//                             children: [
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(6),
//                                 child: content,
//                               ),
//                               if (item.typeId == "1")
//                                 Icon(
//                                   Icons.play_circle_outline,
//                                   size: 20,
//                                   color: DSColors.white,
//                                 )
//                             ],
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 6),
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 child: Text(
//                                   item.title ?? "",
//                                   style: TextStyle(
//                                       color: DSColors.black, fontSize: 12),
//                                   maxLines: 2,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 6),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 size,
//                                 style: TextStyle(
//                                     color: DSColors.black9, fontSize: 10),
//                               ),
//                               Text(
//                                 "2021.10.14",
//                                 style: TextStyle(
//                                     color: DSColors.black9, fontSize: 10),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// 最新资讯标题
//   Widget getNewsListTitle() {
//     Future.delayed(const Duration(milliseconds: 50), () {
//       getNewsY();
//     });
//     return Container(
//       key: newsKey,
//       margin: const EdgeInsets.only(left: 16, right: 16, top: 34, bottom: 10),
//       child: Text(
//         "最新资讯",
//         style: TextStyle(color: DSColors.black, fontSize: 16),
//       ),
//     );
//   }
//
//   /// 最新资讯
//   // Widget getNewsList() {}
//
//   /// 导航
//   Widget getNav() {
//     return Container(
//       padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
//       child: Obx(() {
//         double opacity = offset.value <= maxHeight.value
//             ? offset.value / maxHeight.value
//             : 1;
//
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             DSTouchable(
//               onPress: () {
//                 Get.back<dynamic>();
//               },
//               child: Container(
//                 margin: const EdgeInsets.only(left: 12),
//                 width: 30,
//                 height: 30,
//                 decoration: BoxDecoration(
//                     borderRadius: const BorderRadius.all(Radius.circular(50)),
//                     color: opacity == 1
//                         ? DSColors.white
//                         : DSColors.black.withOpacity(0.5)),
//                 child: Icon(
//                   Icons.keyboard_arrow_left,
//                   size: 30,
//                   color: opacity == 1 ? DSColors.black : DSColors.white,
//                 ),
//               ),
//             ),
//             getTabBar(),
//             Row(
//               children: [
//                 DSTouchable(
//                   onPress: () {},
//                   child: Container(
//                     width: 30,
//                     height: 30,
//                     decoration: BoxDecoration(
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(50)),
//                         color: opacity == 1
//                             ? DSColors.white
//                             : DSColors.black.withOpacity(0.5)),
//                     child: Center(
//                       child: DSIcon(
//                         icon: Icons.star_border,
//                         size: 20,
//                         color: opacity == 1
//                             ? (merchantInfo.value.merchant?.isFavorites == 1
//                                 ? DSColors.yellow_600
//                                 : DSColors.black)
//                             : (merchantInfo.value.merchant?.isFavorites == 1
//                                 ? DSColors.yellow_600
//                                 : DSColors.white),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Container(
//                   margin: const EdgeInsets.only(left: 10, right: 12),
//                   width: 30,
//                   height: 30,
//                   decoration: BoxDecoration(
//                       borderRadius: const BorderRadius.all(Radius.circular(50)),
//                       color: opacity == 1
//                           ? DSColors.white
//                           : DSColors.black.withOpacity(0.5)),
//                   child: DSIcon(
//                     icon: Iconfont.iconShareBack,
//                     size: 20,
//                     color: opacity == 1 ? DSColors.black : DSColors.white,
//                   ),
//                 ),
//               ],
//             )
//           ],
//         );
//       }),
//     );
//   }
//
//   /// 标题栏tabBar
//   Widget getTabBar() {
//     // return Obx(() {
//     final List<String> titles = ["房产项目", "资讯"];
//
//     final List<Widget> list = [];
//
//     for (int i = 0; i < titles.length; i++) {
//       list.add(DSTouchable(
//         onPress: () {
//           if (i == 0) {
//             scroll.animateTo(0,
//                 duration: const Duration(milliseconds: 300),
//                 curve: Curves.ease);
//           } else {
//             if (currentIndex.value == 1) {
//               return;
//             }
//
//             double y = getNewsY();
//
//             if (scroll.position.maxScrollExtent <
//                 y + MediaQuery.of(context).size.height) {
//               y = scroll.position.maxScrollExtent;
//             }
//
//             scroll.animateTo(y,
//                 duration: const Duration(seconds: 1), curve: Curves.ease);
//           }
//           currentIndex(i);
//         },
//         child: Column(
//           children: [
//             DSText(
//               data: titles[i],
//               style: TextStyle(
//                   fontSize: 18,
//                   color: currentIndex.value == i
//                       ? DSColors.color_27292B
//                       : DSColors.color_858C96,
//                   fontWeight: FontWeight.bold),
//             ),
//             if (currentIndex.value == i)
//               Container(
//                 height: 4,
//                 width: 24,
//                 margin: const EdgeInsets.only(top: 2),
//                 decoration: BoxDecoration(
//                   color: DSColors.primaryColor,
//                   borderRadius: const BorderRadius.all(Radius.circular(2)),
//                 ),
//               )
//           ],
//         ),
//       ));
//     }
//
//     return Obx(() {
//       double opacity =
//           offset.value <= maxHeight.value ? offset.value / maxHeight.value : 1;
//       return Opacity(
//         opacity: opacity,
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 10),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               list[0],
//               const SizedBox(
//                 width: 24,
//               ),
//               list[1],
//             ],
//           ),
//         ),
//       );
//     });
//   }
//
//   Widget getHeader() {
//     return Obx(() {
//       double opacity =
//           offset.value <= maxHeight.value ? offset.value / maxHeight.value : 1;
//
//       final company = merchantInfo.value.merchant;
//       if (company == null) {
//         return Container(
//           height: 270,
//         );
//       }
//
//       final headImage =
//           (company.bgUrls ?? []).isNotEmpty ? company.bgUrls![0] : "";
//
//       final name = company.name ?? "";
//
//       final follow = "${company.followCount ?? 0}关注";
//
//       final tagName = company.tagName ?? "";
//
//       final shortName = company.shortName ?? "";
//
//       final intro = company.intro ?? "";
//
//       return Opacity(
//         opacity: 1 - opacity,
//         child: Container(
//           color: DSColors.color_F8,
//           child: Stack(
//             children: [
//               DSSwipe(
//                 styles: DSSwipeStyles(
//                   containerStyles: DSSwipeContainerStyles(
//                     height: 270,
//                   ),
//                   indicatorStyles: DSSwipeIndicatorStyles(
//                     width: 4,
//                     height: 4,
//                   ),
//                 ),
//                 children: (company.albumBg ?? []).asMap().keys.map((index) {
//                   final String url = company.albumBg![index].toString();
//                   return Image.network(
//                     url,
//                     height: MediaQuery.of(context).size.width,
//                     fit: BoxFit.cover,
//                     scale: 1 - index / 10,
//                   );
//                 }).toList(),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12),
//                 margin: const EdgeInsets.only(left: 16, right: 16, top: 240),
//                 decoration: BoxDecoration(
//                   color: DSColors.white,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.only(top: 18),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(8),
//                             child: Image.network(
//                               headImage,
//                               width: 36,
//                               height: 36,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           Expanded(
//                               child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   Flexible(
//                                       child: Text(
//                                     name,
//                                     style: TextStyle(
//                                         color: DSColors.black,
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16),
//                                   )),
//                                   Container(
//                                     margin: const EdgeInsets.only(left: 8),
//                                     padding: const EdgeInsets.symmetric(
//                                         vertical: 3, horizontal: 6),
//                                     decoration: BoxDecoration(
//                                         color: DSColors.black3,
//                                         borderRadius:
//                                             BorderRadius.circular(20)),
//                                     child: Row(
//                                       children: [
//                                         Icon(
//                                           Icons.star,
//                                           color: DSColors.yellow_600,
//                                           size: 15,
//                                         ),
//                                         Text(
//                                           shortName,
//                                           style: TextStyle(
//                                               fontSize: 10,
//                                               color: DSColors.yellow_600),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 7),
//                               Row(
//                                 children: [
//                                   Text(
//                                     tagName,
//                                     style: TextStyle(
//                                         color: DSColors.black9, fontSize: 12),
//                                   ),
//                                   const SizedBox(
//                                     width: 8,
//                                   ),
//                                   Container(
//                                     height: 10,
//                                     width: 1,
//                                     color: DSColors.black9,
//                                   ),
//                                   const SizedBox(
//                                     width: 8,
//                                   ),
//                                   Text(
//                                     follow,
//                                     style: TextStyle(
//                                         color: DSColors.black9, fontSize: 12),
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ))
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 15),
//                     Container(
//                       padding: const EdgeInsets.only(bottom: 12),
//                       decoration: BoxDecoration(
//                         border: Border(
//                             bottom:
//                                 BorderSide(width: 1, color: DSColors.color_F8)),
//                       ),
//                       child: Row(
//                         children: [
//                           Expanded(
//                               child: Text(
//                             "简介:$intro",
//                             maxLines: showDetail.value ? null : 1,
//                             style: TextStyle(color: DSColors.black9),
//                           )),
//                           DSTouchable(
//                               onPress: () {
//                                 showDetail(!showDetail.value);
//                               },
//                               child: Container(
//                                 padding:
//                                     const EdgeInsets.symmetric(horizontal: 7),
//                                 child: Icon(
//                                   showDetail.value
//                                       ? Icons.keyboard_arrow_up
//                                       : Icons.keyboard_arrow_down,
//                                   size: 20,
//                                   color: DSColors.black9,
//                                 ),
//                               ))
//                         ],
//                       ),
//                     ),
//                     if (company.isLive == 1)
//                       SizedBox(
//                         height: 50,
//                         child: Row(
//                           children: [
//                             Icon(
//                               Icons.video_call,
//                               size: 30,
//                               color: DSColors.primaryColor,
//                             ),
//                             const SizedBox(
//                               width: 8,
//                             ),
//                             Expanded(
//                                 child: Text(
//                               "我正在直播中，快来看看吧",
//                               style: TextStyle(
//                                   color: DSColors.primaryColor, fontSize: 12),
//                             )),
//                             Icon(
//                               Icons.equalizer,
//                               color: DSColors.primaryColor,
//                               size: 20,
//                             ),
//                           ],
//                         ),
//                       )
//                   ],
//                 ),
//               )
//             ],
//           ),
//         ),
//       );
//     });
//   }
// }
//
// /// 项目周边
// class ProjectPeriphery extends StatelessWidget {
//   ///
//   ProjectPeriphery({
//     Key? key,
//     required this.lat,
//     required this.lng,
//     required this.tag,
//   }) : super(key: key);
//
//   /// 项目周边tab索引
//   final houseProjectPeripheryIndex = 0.obs;
//
//   /// 经纬度
//   final double lat, lng;
//
//   /// 搜索标签
//   final String tag;
//
//   /// 数据表
//   final dataList = <Map>[].obs;
//
//   /// 地图控制器
//   AMapController? _mapController;
//
//   /// 地图创建回调
//   void onMapCreated(AMapController controller) {
//     _mapController = controller;
//     _mapController!.moveCamera(CameraUpdate.newLatLng(LatLng(lat, lng)));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (lat > 0 && lng > 0 && dataList.isEmpty) {
//       String tagtag = tag;
//       if (tagtag.startsWith("[")) {
//         tagtag = tagtag.replaceAll("[", "");
//       }
//       if (tagtag.endsWith("]")) {
//         tagtag = tagtag.replaceAll("]", "");
//       }
//       final tempList = tagtag.split(",");
//
//       for (int i = 0; i < tempList.length; i++) {
//         final tagStr = tempList[i];
//         final item = <String, dynamic>{};
//
//         item["title"] = tagStr;
//         switch (tagStr) {
//           case "交通":
//             item["type"] = "公交车站|地铁站";
//             item["key"] = "公交车站|地铁站";
//             item["icon"] = "assets/images/estate/icon_bus.png";
//             item["data"] = <dynamic>[].obs;
//             break;
//           case "餐饮":
//             item["key"] = "餐饮";
//             item["type"] = "";
//             item["icon"] = "assets/images/estate/icon_ranstuarant.png";
//             item["data"] = <dynamic>[].obs;
//             break;
//           case "学校":
//             item["key"] = "学校";
//             item["type"] = "";
//             item["icon"] = "assets/images/estate/icon_school.png";
//             item["data"] = <dynamic>[].obs;
//             break;
//           case "银行":
//             item["key"] = "银行";
//             item["type"] = "";
//             item["icon"] = "assets/images/estate/icon_bank.png";
//             item["data"] = <dynamic>[].obs;
//             break;
//           case "购物":
//             item["key"] = "购物";
//             item["type"] = "";
//             item["icon"] = "assets/images/estate/icon_shopping_cart.png";
//             item["data"] = <dynamic>[].obs;
//             break;
//           case "医院":
//             item["key"] = "医院";
//             item["type"] = "";
//             item["icon"] = "assets/images/estate/icon_hospital.png";
//             item["data"] = <dynamic>[].obs;
//             break;
//           case "机构":
//             item["key"] = "机构";
//             item["type"] = "";
//             item["icon"] = "assets/images/estate/icon_company.png";
//             item["data"] = <dynamic>[].obs;
//             break;
//         }
//
//         dataList.add(item);
//       }
//
//       for (int i = 0; i < dataList.length; i++) {
//         final item = dataList[i];
//         final data = item["data"] as RxList;
//         Get.find<CompanyController>().getProjectMapAround(
//             lat: lat,
//             lng: lng,
//             key: item["key"].toString(),
//             type: item["type"].toString(),
//             radius: 20000,
//             backList: data);
//       }
//     }
//
//     return Container(
//       margin: const EdgeInsets.only(top: 34, left: 16, right: 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "项目周边",
//             style: TextStyle(fontSize: 16, color: DSColors.black),
//           ),
//           const SizedBox(height: 12),
//           ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: SizedBox(
//               height: 120,
//               child: AMapWidget(
//                 apiKey: AppConfig.aMapKey,
//                 onMapCreated: onMapCreated,
//                 markers: <Marker>{Marker(position: LatLng(lat, lng))},
//               ),
//             ),
//           ),
//           const SizedBox(height: 8),
//           Container(
//             height: 244,
//             padding: const EdgeInsets.symmetric(horizontal: 18),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               color: DSColors.white,
//             ),
//             child: Column(
//               children: [
//                 SizedBox(
//                   height: 40,
//                   child: Obx(() {
//                     int count = dataList.length > 4 ? 4 : dataList.length;
//
//                     double width =
//                         (MediaQuery.of(context).size.width - 32) / count;
//
//                     return SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: Row(
//                         children: dataList.asMap().keys.map((index) {
//                           final item = dataList[index];
//                           return DSTouchable(
//                               onPress: () {
//                                 houseProjectPeripheryIndex(index);
//                               },
//                               child: SizedBox(
//                                 width: width,
//                                 child: Column(
//                                   children: [
//                                     Expanded(
//                                       child: Row(
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           ImageIcon(
//                                             AssetImage(item["icon"].toString()),
//                                             size: 20,
//                                             color: index ==
//                                                     houseProjectPeripheryIndex
//                                                         .value
//                                                 ? DSColors.primaryColor
//                                                 : DSColors.black9,
//                                           ),
//                                           const SizedBox(
//                                             width: 2,
//                                           ),
//                                           Text(
//                                             item["title"].toString(),
//                                             style: TextStyle(
//                                                 color: index ==
//                                                         houseProjectPeripheryIndex
//                                                             .value
//                                                     ? DSColors.primaryColor
//                                                     : DSColors.black9,
//                                                 fontSize: 14),
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                     Container(
//                                       height: 2,
//                                       width: 20,
//                                       color: index ==
//                                               houseProjectPeripheryIndex.value
//                                           ? DSColors.primaryColor
//                                           : null,
//                                     )
//                                   ],
//                                 ),
//                               ));
//                         }).toList(),
//                       ),
//                     );
//                   }),
//                 ),
//                 Expanded(
//                     child: MediaQuery.removePadding(
//                   context: context,
//                   removeTop: true,
//                   removeBottom: true,
//                   child: Obx(() {
//                     final map = dataList[houseProjectPeripheryIndex.value];
//                     List list = map["data"] as RxList;
//
//                     return ListView.builder(
//                       itemCount: list.length,
//                       itemBuilder: (BuildContext context, int index) {
//                         Map item = list[index] as Map;
//                         return Container(
//                           decoration: BoxDecoration(
//                               border: Border(
//                                   bottom:
//                                       BorderSide(color: DSColors.color_E5))),
//                           constraints: const BoxConstraints(minHeight: 70),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Text(
//                                       item["name"].toString(),
//                                       style: TextStyle(
//                                           fontSize: 14, color: DSColors.black),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: 80,
//                                     child: Text(
//                                       "${item["distance"]}m",
//                                       style: TextStyle(
//                                           fontSize: 12, color: DSColors.black9),
//                                       textAlign: TextAlign.end,
//                                     ),
//                                   )
//                                 ],
//                               ),
//                               const SizedBox(height: 8),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: map["title"].toString() == "交通"
//                                         ? Wrap(
//                                             spacing: 6,
//                                             runSpacing: 3,
//                                             children: item["address"]
//                                                 .toString()
//                                                 .split(";")
//                                                 .map((temp) {
//                                               return Container(
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         vertical: 2,
//                                                         horizontal: 3),
//                                                 decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                       color: DSColors
//                                                           .primaryColor),
//                                                   borderRadius:
//                                                       BorderRadius.circular(20),
//                                                 ),
//                                                 child: Text(
//                                                   "$temp路",
//                                                   style: TextStyle(
//                                                       color:
//                                                           DSColors.primaryColor,
//                                                       fontSize: 10),
//                                                 ),
//                                               );
//                                             }).toList(),
//                                           )
//                                         : Text(
//                                             item["address"].toString(),
//                                             style: TextStyle(
//                                                 fontSize: 12,
//                                                 color: DSColors.black9),
//                                           ),
//                                   ),
//                                   const SizedBox(width: 80)
//                                 ],
//                               )
//                             ],
//                           ),
//                         );
//                       },
//                     );
//                   }),
//                 )),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
//
// ///
// class MySliverPinnedPersistentHeaderDelegate
//     extends SliverPinnedPersistentHeaderDelegate {
//   ///
//   MySliverPinnedPersistentHeaderDelegate({
//     required Widget minExtentProtoType,
//     required Widget maxExtentProtoType,
//     required this.offset,
//     required this.maxHeight,
//   }) : super(
//           minExtentProtoType: minExtentProtoType,
//           maxExtentProtoType: maxExtentProtoType,
//         );
//
//   ///
//   final RxDouble offset;
//
//   ///
//   final RxDouble maxHeight;
//
//   @override
//   Widget build(BuildContext context, double shrinkOffset, double? minExtent,
//       double maxExtent, bool overlapsContent) {
//     final double opacity =
//         shrinkOffset / maxExtent >= 1 ? 1 : shrinkOffset / maxExtent;
//
//     offset(shrinkOffset);
//     maxHeight(maxExtent - (minExtent ?? 0));
//     // if (maxExtent > (minExtent ?? 0)) {
//     //   maxHeight(maxExtent - (minExtent ?? 0));
//     // }
//
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value:
//           opacity == 1 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
//       child: Container(
//         color: DSColors.white,
//         height: maxExtent,
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Positioned(
//                 left: 0,
//                 right: 0,
//                 top: 0,
//                 height: maxExtent,
//                 child: maxExtentProtoType),
//             Positioned(
//                 left: 0,
//                 right: 0,
//                 top: 0,
//                 height: minExtent,
//                 child: minExtentProtoType)
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   bool shouldRebuild(SliverPinnedPersistentHeaderDelegate oldDelegate) {
//     return true;
//   }
// }
