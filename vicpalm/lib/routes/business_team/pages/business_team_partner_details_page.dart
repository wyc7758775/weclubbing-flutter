// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_partner_details_bindings.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_partner_details_controller.dart';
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
// export 'package:com_weclubbing_vicpalm/routes/business_team/bindings/business_team_partner_details_bindings.dart';
// export 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
//
// ///
// @GetXRouteGetPage(
//     name: BusinessTeamManagerPageKeys.businessTeamPartnerDetailsPage,
//     binding: BusinessTeamPartnerDetailsBindings)
// class BusinessTeamPartnerDetailsPage
//     extends GetView<BusinessTeamPartnerDetailsController> {
//   /// 设置控制器
//   // final _memberManagerController = MemberManagerController();
//   /// 设置控制器
//   BusinessTeamPartnerDetailsController
//       get _businessTeamPartnerDetailsController => controller;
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
//   void _getMoreData(int index) {}
//
//   void tapAction(int index, BuildContext context) {
//     // Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
//   }
//
//   void getDataFromService() {
//     String merchantCode = "";
//     if (dic.isNotEmpty && dic["merchantCode"] != null) {
//       merchantCode = dic["merchantCode"] as String;
//     }
//
//     String userId = "";
//     if (dic.isNotEmpty && dic["userId"] != null) {
//       userId = dic["userId"] as String;
//     }
//
//     // //获取和合伙人列表
//     // if (memberType == MemberType.Merchant) {
//     //   _memberManagerController.getClerkListWithAll(
//     //       merchantCode: merchantCode,
//     //       orderBy: "desc",
//     //       orderValue: "amount",
//     //       role: "all",
//     //       index: 1,
//     //       limit: 10);
//     // }
//     //
//     // if (memberType == MemberType.CareerPartner) {
//     //   _memberManagerController.getClerkListWith(
//     //       merchantCode: merchantCode,
//     //       orderBy: "desc",
//     //       orderValue: "amount",
//     //       role: "0",
//     //       index: 1,
//     //       limit: 10,
//     //       parentUserId: userId); //parentUserId事业合伙人userId
//     // }
//     //
//     // //获取代理商列表
//     // if (memberType == MemberType.Merchant) {
//     //   _memberManagerController.getAgentListModel(
//     //       merchantCode, "desc", "amount", 1, 10);
//     // }
//     //
//     // //获取商家客户列表
//     // if (memberType == MemberType.Merchant) {
//     //   _memberManagerController.getCustomerMerchantListModel(
//     //       merchantCode, "desc", "amount", "1", "10");
//     // }
//     // //获取合伙人客户列表
//     // if (memberType == MemberType.CareerPartner ||
//     //     memberType == MemberType.SharesPartner) {
//     //   _memberManagerController.getCustomerClerkListModel(
//     //       merchantCode, "desc", "amount", "1", "10", userId);
//     // }
//
//     _businessTeamPartnerDetailsController.businseeTeamPartnerInfoAction(
//         storeCode: "6", userCode: userInfo.code.toString());
//
//     _businessTeamPartnerDetailsController.businseeTeamProductListAction(
//         storeCode: "6", userCode: userInfo.code.toString());
//     //180713115022
//     _businessTeamPartnerDetailsController.businseeTeamOrderListAction(
//         storeCode: "6", userCode: userInfo.code.toString());
//   }
//
//   /// 构建渲染
//   @override
//   Widget build(BuildContext context) {
//     if (dic.isNotEmpty) {
//       print("页面传值" + dic.toString());
//       switch (dic["role"]) {
//         case "merchant_owner":
//           memberType = MemberType.Merchant;
//           break;
//         case "clerk_owner":
//           memberType = MemberType.Merchant;
//           break;
//         case "2":
//           memberType = MemberType.Merchant;
//           break;
//         case "clerk_manager":
//           memberType = MemberType.CareerPartner;
//           break;
//         case "1":
//           memberType = MemberType.CareerPartner;
//           break;
//         case "clerk_normal":
//           memberType = MemberType.SharesPartner;
//           break;
//         case "0":
//           memberType = MemberType.SharesPartner;
//           break;
//         default:
//           memberType = MemberType.Merchant;
//           break;
//       }
//     }
//     getDataFromService();
//     return Scaffold(
//       backgroundColor: const Color(0xffF5F5F5),
//       appBar: const DSNavBar(
//           title: Text("合伙人详情",
//               style: TextStyle(
//                   color: CustomTheme.naviBarTitleColor, //设置字体颜色
//                   fontSize: CustomTheme.fontSize18,
//                   fontFamily: CustomTheme.fontFamily //设置字体大小ß
//                   ))),
//
//       body: Container(
//         padding: EdgeInsets.only(left: 12, right: 12, top: 10),
//         child: EasyRefresh(
//           onRefresh: () async {
//             getDataFromService();
//           },
//           child: CustomScrollView(
//             slivers: <Widget>[
//               SliverFixedExtentList(
//                   delegate: SliverChildBuilderDelegate(_buildListItemPartner,
//                       childCount: 1),
//                   itemExtent: 141.0),
//               SliverPadding(
//                 padding: EdgeInsets.all(5),
//               ),
//               SliverFixedExtentList(
//                   delegate: SliverChildBuilderDelegate(_buildListItemAgent,
//                       childCount: 1),
//                   itemExtent: 60.0),
//               SliverPadding(
//                 padding: EdgeInsets.all(5),
//               ),
//               SliverFixedExtentList(
//                   delegate: SliverChildBuilderDelegate(_buildListItemCustomer,
//                       childCount: 1),
//                   itemExtent: 180.0),
//               SliverToBoxAdapter(
//                 child: Container(
//                   height: 50,
//                   // color: Colors.green,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         height: 20,
//                       ),
//                       Text(
//                         'TA的销售列表',
//                         style: TextStyle(color: Colors.black, fontSize: 16),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//               SliverFixedExtentList(
//                   delegate: SliverChildBuilderDelegate(_buildGoodsCell,
//                       childCount: 1),
//                   itemExtent: 500.0),
//             ],
//           ),
//         ),
//       ),
//
//       // ),
//     );
//   }
//
//   // 列表项1
//   Widget _buildListItemMerchant(BuildContext context, int index) {
//     return MemberCell(
//       cell_index: index,
//       itemModel: null,
//       memberType: MemberType.Merchant,
//       borderRadius: 0,
//     );
//   }
//
//   // 列表项1
//   Widget _buildListItemPartner(BuildContext context, int index) {
//     return GestureDetector(
//       // onTap: () {
//       //   Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,
//       //       parameters: {"memberType": "SharesPartner"},arguments:_memberManagerController.clerkList[index]);
//       // },
//       child: Obx(() {
//         return ClipRRect(
//           borderRadius: BorderRadius.circular(8),
//           child: Container(
//             padding: EdgeInsets.only(left: 20, right: 12, top: 15),
//             color: Colors.white,
//             width: MediaQuery.of(context).size.width - 24,
//             height: 80,
//             child: Column(
//               children: [
//                 Container(
//                   height: 80,
//                   child: Row(
//                     children: [
//                       ClipRRect(
//                           borderRadius: BorderRadius.circular(6.0), //弧度
//                           child: Image.network(
//                             _businessTeamPartnerDetailsController
//                                             .businessTeamPartnerInfoEntity !=
//                                         null &&
//                                     _businessTeamPartnerDetailsController
//                                             .businessTeamPartnerInfoEntity
//                                             .value
//                                             .headImg !=
//                                         null
//                                 ? _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity.value.headImg
//                                     .toString()
//                                 : "https://img1.baidu.com/it/u=2135439807,148036555&fm=26&fmt=auto&gp=0.jpg",
//                             scale: 1.0,
//                             width: 40,
//                             height: 40,
//                           )),
//                       SizedBox(
//                         width: 10,
//                       ),
//                       Container(
//                         padding: EdgeInsets.only(top: 0, bottom: 0),
//                         width: MediaQuery.of(context).size.width -
//                             24 -
//                             24 -
//                             48 -
//                             10,
//                         height: 50,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Expanded(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                       _businessTeamPartnerDetailsController
//                                                       .businessTeamPartnerInfoEntity !=
//                                                   null &&
//                                               _businessTeamPartnerDetailsController
//                                                       .businessTeamPartnerInfoEntity
//                                                       .value
//                                                       .name !=
//                                                   null
//                                           ? _businessTeamPartnerDetailsController
//                                               .businessTeamPartnerInfoEntity
//                                               .value
//                                               .name
//                                               .toString()
//                                           : "张真人",
//                                       style: TextStyle(
//                                           color: Color(0xff000000),
//                                           fontSize: 12),
//                                       textAlign: TextAlign.left),
//                                   // Row(children: [
//                                   //   Image.asset("assets/images/ic_launcher_ios.jpg",
//                                   //     scale: 1.0,
//                                   //     width: 20,
//                                   //     height: 20,
//                                   //   ),
//                                   //   Text("NO.1",style:TextStyle(color: Color(0xff000000),fontSize: 12),textAlign: TextAlign.right)
//                                   // ],),
//                                 ],
//                               ),
//                               flex: 1,
//                             ),
//                             Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   Container(
//                                       width: 75,
//                                       child: Text(
//                                           _businessTeamPartnerDetailsController
//                                                           .businessTeamPartnerInfoEntity !=
//                                                       null &&
//                                                   _businessTeamPartnerDetailsController
//                                                           .businessTeamPartnerInfoEntity
//                                                           .value
//                                                           .role !=
//                                                       null
//                                               ? (_businessTeamPartnerDetailsController
//                                                           .businessTeamPartnerInfoEntity
//                                                           .value
//                                                           .role ==
//                                                       2
//                                                   ? "商家"
//                                                   : (_businessTeamPartnerDetailsController
//                                                               .businessTeamPartnerInfoEntity
//                                                               .value
//                                                               .role ==
//                                                           1
//                                                       ? "事业合伙人"
//                                                       : "共享合伙人"))
//                                               : "",
//                                           style: TextStyle(
//                                               color: Colors.blue, fontSize: 10),
//                                           textAlign: TextAlign.left)),
//                                   // Container(constraints: BoxConstraints(maxWidth: (MediaQuery.of(context).size.width-24-24-48-10-75)/2),width: (MediaQuery.of(context).size.width-24-24-48-10-75)/2,child: Text("订单总数10000",style:TextStyle(color: Color(0xff000000),fontSize: 12),textAlign: TextAlign.left,maxLines: 1,overflow: TextOverflow.ellipsis)),
//                                   // Container(constraints: BoxConstraints(maxWidth: (MediaQuery.of(context).size.width-24-24-48-10-75)/2),width:(MediaQuery.of(context).size.width-24-24-48-10-75)/2 ,child: Text("总销售额¥100000",style:TextStyle(color: Color(0xff000000),fontSize: 12),textAlign: TextAlign.right,maxLines: 1,overflow: TextOverflow.ellipsis))
//                                 ],
//                               ),
//                               flex: 1,
//                             ),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//                 Container(
//                   width: MediaQuery.of(context).size.width - 24,
//                   height: 1,
//                   color: Color(0xfff0f0f0),
//                 ),
//                 SizedBox(
//                   height: 5,
//                 ),
//                 Container(
//                   height: 40,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Container(
//                           constraints: BoxConstraints(
//                               maxWidth: (MediaQuery.of(context).size.width -
//                                       24 -
//                                       24 -
//                                       10) /
//                                   2),
//                           width: (MediaQuery.of(context).size.width -
//                                   24 -
//                                   24 -
//                                   10) /
//                               3,
//                           child: Row(children: [
//                             Image.network(
//                               "https://img1.baidu.com/it/u=2135439807,148036555&fm=26&fmt=auto&gp=0.jpg",
//                               scale: 1.0,
//                               width: 20,
//                               height: 20,
//                             ),
//                             SizedBox(
//                               width: 5,
//                             ),
//                             Text("旗下精英",
//                                 style: TextStyle(
//                                     color: Color(0xff000000), fontSize: 12),
//                                 textAlign: TextAlign.left,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis)
//                           ])),
//                       Container(
//                           constraints: BoxConstraints(
//                               maxWidth: (MediaQuery.of(context).size.width -
//                                       24 -
//                                       24 -
//                                       10) /
//                                   2),
//                           width: (MediaQuery.of(context).size.width -
//                                   24 -
//                                   24 -
//                                   10) /
//                               3,
//                           child: Text("旗下精英:100人",
//                               style: TextStyle(
//                                   color: Color(0xff999999), fontSize: 10),
//                               textAlign: TextAlign.right,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis)),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       }),
//     );
//   }
//
//   // 列表项1
//   // Widget _buildListItemSharesPartner(BuildContext context, int index) {
//   //   return GestureDetector(
//   //     onTap: (){Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,parameters: {"memberType":"SharesPartner"});},
//   //     child: MemberCell(
//   //       cell_index: index,
//   //       memberType: MemberType.SharesPartner,
//   //       borderRadius: 0,
//   //     ),
//   //   );
//   // }
//
// // 列表项
//   Widget _buildListItemAgent(BuildContext context, int index) {
//     return GestureDetector(
//       onTap: () {
//         // Get.toNamed<dynamic>(AgentDetailsPageKeys.agentDetails,
//         //     arguments: _memberManagerController.agentList[index]);
//       },
//       child: Obx(() {
//         return ClipRRect(
//           borderRadius: BorderRadius.circular(6),
//           child: Container(
//             color: Colors.blue,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 layoutItem(
//                     context,
//                     index,
//                     _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity !=
//                                 null &&
//                             _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity
//                                     .value
//                                     .selfData !=
//                                 null &&
//                             _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity
//                                     .value
//                                     .selfData!
//                                     .orderAmount !=
//                                 null
//                         ? (int.parse(_businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity
//                                     .value
//                                     .selfData!
//                                     .orderAmount
//                                     .toString()) /
//                                 100)
//                             .toString()
//                         : "0.0",
//                     "累计销售额(元)"),
//                 Container(
//                   width: 1,
//                   height: 27,
//                   color: Colors.white,
//                 ),
//                 layoutItem(
//                     context,
//                     index,
//                     _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity !=
//                                 null &&
//                             _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity
//                                     .value
//                                     .selfData !=
//                                 null &&
//                             _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity
//                                     .value
//                                     .selfData!
//                                     .orderCount !=
//                                 null
//                         ? _businessTeamPartnerDetailsController
//                             .businessTeamPartnerInfoEntity
//                             .value
//                             .selfData!
//                             .orderCount
//                             .toString()
//                         : "0",
//                     "累计销售(单)"),
//                 Container(
//                   width: 1,
//                   height: 27,
//                   color: Colors.white,
//                 ),
//                 layoutItem(
//                     context,
//                     index,
//                     _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity !=
//                                 null &&
//                             _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity
//                                     .value
//                                     .selfData !=
//                                 null &&
//                             _businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity
//                                     .value
//                                     .selfData!
//                                     .brokerage !=
//                                 null
//                         ? (int.parse(_businessTeamPartnerDetailsController
//                                     .businessTeamPartnerInfoEntity
//                                     .value
//                                     .selfData!
//                                     .brokerage
//                                     .toString()) /
//                                 100)
//                             .toString()
//                         : "0.0",
//                     "提成(元)"),
//               ],
//             ),
//           ),
//         );
//       }),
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
//   // 列表项
//   Widget _buildListItemCustomer(BuildContext context, int index) {
//     return GestureDetector(
//       onTap: () {},
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(6),
//         child: Container(
//           color: Colors.white,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   SizedBox(
//                     width: 15,
//                   ),
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(13),
//                     child: Container(
//                       alignment: Alignment.center,
//                       width: 70,
//                       height: 22,
//                       // margin: EdgeInsets.only(left: 15),
//                       color: Colors.grey,
//                       child: Text("TA的业绩",
//                           maxLines: 1,
//                           style: TextStyle(color: Colors.white, fontSize: 12),
//                           textAlign: TextAlign.left),
//                     ),
//                   )
//                 ],
//               ),
//               SizedBox(
//                 height: 10,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   layoutItem2(
//                       context,
//                       index,
//                       "累计销售额(元)",
//                       _businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity !=
//                                   null &&
//                               _businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity
//                                       .value
//                                       .subData !=
//                                   null &&
//                               _businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity
//                                       .value
//                                       .subData!
//                                       .orderAmount !=
//                                   null
//                           ? (int.parse(_businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity
//                                       .value
//                                       .subData!
//                                       .orderAmount
//                                       .toString()) /
//                                   100)
//                               .toString()
//                           : "0.0"),
//                   Container(
//                     width: 1,
//                     height: 27,
//                     color: Colors.white,
//                   ),
//                   layoutItem2(
//                       context,
//                       index,
//                       "累计销售(单)",
//                       _businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity !=
//                                   null &&
//                               _businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity
//                                       .value
//                                       .subData !=
//                                   null &&
//                               _businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity
//                                       .value
//                                       .subData!
//                                       .orderCount !=
//                                   null
//                           ? _businessTeamPartnerDetailsController
//                               .businessTeamPartnerInfoEntity
//                               .value
//                               .selfData!
//                               .orderCount
//                               .toString()
//                           : "0"),
//                   Container(
//                     width: 1,
//                     height: 27,
//                     color: Colors.white,
//                   ),
//                   layoutItem2(
//                       context,
//                       index,
//                       "提成(元)",
//                       _businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity !=
//                                   null &&
//                               _businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity
//                                       .value
//                                       .subData !=
//                                   null &&
//                               _businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity
//                                       .value
//                                       .subData!
//                                       .brokerage !=
//                                   null
//                           ? (int.parse(_businessTeamPartnerDetailsController
//                                       .businessTeamPartnerInfoEntity
//                                       .value
//                                       .subData!
//                                       .brokerage
//                                       .toString()) /
//                                   100)
//                               .toString()
//                           : "0.0"),
//                 ],
//               ),
//               SizedBox(
//                 height: 10,
//               ),
//               Row(
//                 children: [
//                   SizedBox(
//                     width: 15,
//                   ),
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(13),
//                     child: Container(
//                       alignment: Alignment.center,
//                       width: 70,
//                       height: 22,
//                       // margin: EdgeInsets.only(left: 15),
//                       color: Colors.grey,
//                       child: Text("TA的合伙人",
//                           maxLines: 1,
//                           style: TextStyle(color: Colors.white, fontSize: 12),
//                           textAlign: TextAlign.left),
//                     ),
//                   )
//                 ],
//               ),
//               SizedBox(
//                 height: 10,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   layoutItem2(context, index, "累计销售额(元)", "0.0"),
//                   Container(
//                     width: 1,
//                     height: 27,
//                     color: Colors.white,
//                   ),
//                   layoutItem2(context, index, "累计销售(单)", "0"),
//                   Container(
//                     width: 1,
//                     height: 27,
//                     color: Colors.white,
//                   ),
//                   layoutItem2(context, index, "提成(元)", "0.0"),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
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
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       _businessTeamPartnerDetailsController.selectedIndex(0);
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
//                                   color: _businessTeamPartnerDetailsController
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
//                             color: _businessTeamPartnerDetailsController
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
//                       _businessTeamPartnerDetailsController.selectedIndex(1);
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
//                                   color: _businessTeamPartnerDetailsController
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
//                             color: _businessTeamPartnerDetailsController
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
//               ),
//               Container(
//                 width: MediaQuery.of(context).size.width - 24,
//                 height: 0.1,
//                 color: Colors.grey,
//               ),
//               _businessTeamPartnerDetailsController.selectedIndex.value == 0
//                   ?
//
//                   ///关联商品
//
//                   Row(
//                       children: [
//                         _businessTeamPartnerDetailsController
//                                     .businessTeamProductListList.length >
//                                 0
//                             ? RecruitmentGoodsCell(
//                                 model: _businessTeamPartnerDetailsController
//                                     .businessTeamProductListList[0],
//                               )
//                             : SizedBox(),
//                         _businessTeamPartnerDetailsController
//                                     .businessTeamProductListList.length >
//                                 1
//                             ? RecruitmentGoodsCell(
//                                 model: _businessTeamPartnerDetailsController
//                                     .businessTeamProductListList[1],
//                               )
//                             : SizedBox(),
//                       ],
//                     )
//                   // GridView.builder(
//                   //   itemCount: 5,
//                   //   itemBuilder: this._buildGoodsCell,
//                   //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   //     crossAxisCount:2,
//                   //     crossAxisSpacing: 10.0,
//                   //     mainAxisSpacing: 10.0,
//                   //     childAspectRatio: 0.8,
//                   //   ),
//                   // )
//
//                   :
//
//                   ///销售订单
//                   Column(
//                       children: [
//                         (_businessTeamPartnerDetailsController
//                                             .selectedIndex.value ==
//                                         1 &&
//                                     _businessTeamPartnerDetailsController
//                                             .businessTeamOrderListList.length >
//                                         0) ||
//                                 (_businessTeamPartnerDetailsController
//                                             .selectedIndex.value ==
//                                         0 &&
//                                     _businessTeamPartnerDetailsController
//                                             .businessTeamProductListList
//                                             .length >
//                                         0)
//                             ? Column(
//                                 children: [
//                                   SizedBox(
//                                     height: 10,
//                                   ),
//                                   RecruitmentOrderHeader(),
//                                   SizedBox(
//                                     height: 5,
//                                   ),
//                                 ],
//                               )
//                             : SizedBox(),
//
//                         // RecruitmentOrderCell(model: BusinessTeamOrderListList()),
//
//                         _businessTeamPartnerDetailsController
//                                     .businessTeamOrderListList.length >
//                                 0
//                             ? RecruitmentOrderCell(
//                                 model: _businessTeamPartnerDetailsController
//                                     .businessTeamOrderListList[0],
//                               )
//                             : SizedBox(),
//                         _businessTeamPartnerDetailsController
//                                     .businessTeamOrderListList.length >
//                                 1
//                             ? RecruitmentOrderCell(
//                                 model: _businessTeamPartnerDetailsController
//                                     .businessTeamOrderListList[1])
//                             : SizedBox(),
//                         _businessTeamPartnerDetailsController
//                                     .businessTeamOrderListList.length >
//                                 2
//                             ? RecruitmentOrderCell(
//                                 model: _businessTeamPartnerDetailsController
//                                     .businessTeamOrderListList[2])
//                             : SizedBox(),
//                       ],
//                     ),
//               (_businessTeamPartnerDetailsController.selectedIndex.value == 1 &&
//                           _businessTeamPartnerDetailsController
//                                   .businessTeamOrderListList.length >
//                               0) ||
//                       (_businessTeamPartnerDetailsController
//                                   .selectedIndex.value ==
//                               0 &&
//                           _businessTeamPartnerDetailsController
//                                   .businessTeamProductListList.length >
//                               0)
//                   ? Column(
//                       children: [
//                         SizedBox(
//                           height: 20,
//                         ),
//                         Container(
//                           width: MediaQuery.of(context).size.width - 24,
//                           height: 0.1,
//                           color: Colors.grey,
//                         ),
//                         SizedBox(
//                           height: 10,
//                         ),
//                       ],
//                     )
//                   : SizedBox(),
//               (_businessTeamPartnerDetailsController.selectedIndex.value == 1 &&
//                           _businessTeamPartnerDetailsController
//                                   .businessTeamOrderListList.length >
//                               0) ||
//                       (_businessTeamPartnerDetailsController
//                                   .selectedIndex.value ==
//                               0 &&
//                           _businessTeamPartnerDetailsController
//                                   .businessTeamProductListList.length >
//                               0)
//                   ? GestureDetector(
//                       onTap: () {
//                         Get.toNamed<dynamic>(
//                             BusinessTeamManagerPageKeys
//                                 .recruitmentGoodsOrderMorePage,
//                             parameters: {
//                               "selectedIndex":
//                                   _businessTeamPartnerDetailsController
//                                       .selectedIndex.value
//                                       .toString()
//                             });
//                       },
//                       child: Text("查看更多",
//                           maxLines: 1,
//                           style: TextStyle(color: Colors.grey, fontSize: 12),
//                           textAlign: TextAlign.left),
//                     )
//                   : SizedBox(),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }
