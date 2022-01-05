// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_product_list_bindings.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_product_list_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/pages/recruitment_goods_cell.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/pages/recruitment_order_cell.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/pages/recruitment_order_header.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_easyrefresh/easy_refresh.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
//
// export 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_product_list_bindings.dart';
// export 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
//
// ///
// @GetXRouteGetPage(
//     name: BusinessTeamManagerPageKeys.recruitmentGoodsOrderMorePage,
//     binding: BusinessTeamProductListBindings)
// class RecruitmentGoodsOrderMorePage
//     extends GetView<BusinessTeamProductListController> {
//   /// 设置控制器
//   BusinessTeamProductListController get _businessTeamProductListController =>
//       controller;
//
//   /// 用户详情
//   UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;
//
// //membertype要查看的列表
//   Map<String, dynamic> dic = Get.parameters;
//
//   ///当前切换的身份
//   MemberType memberType = MemberType.Merchant;
//
//   void tapAction(int index, BuildContext context) {
//     // Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
//   }
//
//   void getDataFromService() {
//     _businessTeamProductListController.businseeTeamProductListAction(
//         storeCode: "6", userCode: userInfo.code.toString());
//
//     _businessTeamProductListController.businseeTeamOrderListAction(
//         storeCode: "6", userCode: userInfo.code.toString());
//   }
//
//   /// 构建渲染
//   @override
//   Widget build(BuildContext context) {
//     _businessTeamProductListController
//         .selectedIndex(int.parse(dic["selectedIndex"].toString()));
//     return Scaffold(
//       backgroundColor: const Color(0xffffffff),
//       appBar: const DSNavBar(
//           title: Text("销售列表",
//               style: TextStyle(
//                   color: CustomTheme.naviBarTitleColor, //设置字体颜色
//                   fontSize: CustomTheme.fontSize18,
//                   fontFamily: CustomTheme.fontFamily //设置字体大小ß
//                   ))),
//
//       body: Container(
//         padding: EdgeInsets.only(left: 12, right: 12, top: 10),
//         child: Column(
//           children: [
//             Obx(() {
//               return Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       _businessTeamProductListController.selectedIndex(0);
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       width: 70,
//                       height: 40,
//                       // margin: EdgeInsets.only(left: 15),
//                       // color: Colors.grey,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Text("关联商品",
//                               maxLines: 1,
//                               style: TextStyle(
//                                   color: _businessTeamProductListController
//                                               .selectedIndex.value ==
//                                           0
//                                       ? Colors.blue
//                                       : Color(0xff333333),
//                                   fontSize: 14),
//                               textAlign: TextAlign.left),
//                           SizedBox(
//                             height: 5,
//                           ),
//                           Container(
//                             width: 27,
//                             height: 3,
//                             color: _businessTeamProductListController
//                                         .selectedIndex.value ==
//                                     0
//                                 ? Colors.blue
//                                 : Colors.white,
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       _businessTeamProductListController.selectedIndex(1);
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       width: 70,
//                       height: 40,
//                       // margin: EdgeInsets.only(left: 15),
//                       // color: Colors.grey,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Text("销售订单",
//                               maxLines: 1,
//                               style: TextStyle(
//                                   color: _businessTeamProductListController
//                                               .selectedIndex.value ==
//                                           1
//                                       ? Colors.blue
//                                       : Color(0xff333333),
//                                   fontSize: 14),
//                               textAlign: TextAlign.left),
//                           SizedBox(
//                             height: 5,
//                           ),
//                           Container(
//                             width: 27,
//                             height: 3,
//                             color: _businessTeamProductListController
//                                         .selectedIndex.value ==
//                                     1
//                                 ? Colors.blue
//                                 : Colors.white,
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               );
//             }),
//             Obx(() {
//               return _businessTeamProductListController.selectedIndex.value == 1
//                   ? Column(
//                       children: [
//                         SizedBox(
//                           height: 10,
//                         ),
//                         RecruitmentOrderHeader(),
//                         SizedBox(
//                           height: 5,
//                         ),
//                       ],
//                     )
//                   : Container();
//             }),
//
//             Obx(() {
//               return _businessTeamProductListController.selectedIndex.value == 0
//                   ? Expanded(
//                       child: EasyRefresh(
//                         onRefresh: () async {
//                           getDataFromService();
//                         },
//                         // onLoad: () async {
//                         //   getDataFromService();
//                         // },
//                         // emptyWidget:Container(width: 50,height: 50,color: Colors.red,),
//                         child: GridView.builder(
//                           itemCount: _businessTeamProductListController
//                               .businessTeamProductListList.length,
//                           itemBuilder: this._buildGoodsCell,
//                           gridDelegate:
//                               SliverGridDelegateWithFixedCrossAxisCount(
//                             crossAxisCount: 2,
//                             crossAxisSpacing: 10.0,
//                             mainAxisSpacing: 10.0,
//                             childAspectRatio: 0.8,
//                           ),
//                         ),
//                       ),
//                     )
//                   : Expanded(
//                       child: EasyRefresh(
//                         onRefresh: () async {
//                           getDataFromService();
//                         },
//                         // onLoad: () async {
//                         //   getDataFromService();
//                         // },
//                         // emptyWidget:Container(width: 50,height: 50,color: Colors.red,),
//                         child: CustomScrollView(
//                           slivers: <Widget>[
//                             SliverFixedExtentList(
//                                 delegate: SliverChildBuilderDelegate(
//                                     _buildGoodsCell,
//                                     childCount:
//                                         _businessTeamProductListController
//                                             .businessTeamOrderListList.length),
//                                 itemExtent: _businessTeamProductListController
//                                             .selectedIndex.value ==
//                                         1
//                                     ? 60
//                                     : (MediaQuery.of(context).size.width - 24) /
//                                             3 +
//                                         90),
//                           ],
//                         ),
//                       ),
//                     );
//             })
//             //   Expanded(
//             //     child: EasyRefresh(
//             //     onRefresh: () async {
//             //       getDataFromService();
//             //       },
//             //       child: GridView.builder(
//             //         itemCount: 5,
//             //         itemBuilder: this._buildGoodsCell,
//             //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             //           crossAxisCount: _businessTeamPartnerDetailsController
//             //                       .selectedIndex.value ==
//             //                   1
//             //               ? 1
//             //               : 2,
//             //           crossAxisSpacing: 20.0,
//             //           mainAxisSpacing: 20.0,
//             //           childAspectRatio: 0.7,
//             //         ),
//             //       ),
//             //
//             //       // CustomScrollView(
//             //     //   slivers: <Widget>[
//             //     //
//             //     //     Obx((){return SliverFixedExtentList(
//             //     // delegate: SliverChildBuilderDelegate(_buildGoodsCell,
//             //     // childCount:_businessTeamPartnerDetailsController.selectedIndex.value==1?5:3),
//             //     // itemExtent: _businessTeamPartnerDetailsController.selectedIndex.value==1?60:(MediaQuery.of(context).size.width-24)/3+90);}),
//             //     //
//             //     //   ],
//             //     // ),
//             //
//             //
//             // ),
//             //   )
//           ],
//         ),
//       ),
//
//       // ),
//     );
//   }
//
//   Widget layoutItem(
//       BuildContext context, int index, String title, String subStr) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text(title,
//             maxLines: 1,
//             style: TextStyle(color: Colors.white, fontSize: 18),
//             textAlign: TextAlign.left),
//         SizedBox(
//           height: 5,
//         ),
//         Text(subStr,
//             maxLines: 1,
//             style: TextStyle(color: Colors.white, fontSize: 12),
//             textAlign: TextAlign.left),
//       ],
//     );
//   }
//
//   Widget layoutItem2(
//       BuildContext context, int index, String title, String subStr) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Text(title,
//             maxLines: 1,
//             style: TextStyle(color: Color(0xff999999), fontSize: 12),
//             textAlign: TextAlign.left),
//         SizedBox(
//           height: 5,
//         ),
//         Text(subStr,
//             maxLines: 1,
//             style: TextStyle(color: Color(0xff333333), fontSize: 18),
//             textAlign: TextAlign.left),
//       ],
//     );
//   }
//
//   // 列表项
//   Widget _buildGoodsCell(BuildContext context, int index) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(6),
//       child: Obx(() {
//         return Container(
//           color: Colors.white,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               _businessTeamProductListController.selectedIndex.value == 0
//                   ?
//
//                   ///关联商品
//                   Row(
//                       children: [
//                         RecruitmentGoodsCell(
//                             model: _businessTeamProductListController
//                                             .businessTeamProductListList
//                                             .length >
//                                         0 &&
//                                     _businessTeamProductListController
//                                             .businessTeamProductListList
//                                             .length >=
//                                         index
//                                 ? _businessTeamProductListController
//                                     .businessTeamProductListList[index]
//                                 : BusinessTeamProductListList()),
//                       ],
//                     )
//                   :
//
//                   ///销售订单
//                   Column(
//                       children: [
//                         RecruitmentOrderCell(
//                           model: _businessTeamProductListController
//                                           .businessTeamOrderListList.length >
//                                       0 &&
//                                   _businessTeamProductListController
//                                           .businessTeamOrderListList.length >=
//                                       index
//                               ? _businessTeamProductListController
//                                   .businessTeamOrderListList[index]
//                               : BusinessTeamOrderListList(),
//                         )
//                       ],
//                     ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }
