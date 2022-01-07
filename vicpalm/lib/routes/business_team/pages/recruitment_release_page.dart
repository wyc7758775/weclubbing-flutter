// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
// import 'package:com_weclubbing_vicpalm/routes/agent_details/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_easyrefresh/easy_refresh.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:wechat_assets_picker/wechat_assets_picker.dart';
// import 'package:wechat_camera_picker/wechat_camera_picker.dart';
// import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
//
// export 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
//
// ///
// @GetXRouteGetPage(
//     name: BusinessTeamManagerPageKeys.businessTeamRecruitmentReleasePage)
// class RecruitmentReleasePage extends GetView<dynamic> {
//   /// 设置控制器
//   final _memberManagerController = MemberManagerController();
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
//     //获取和合伙人列表
//     if (memberType == MemberType.Merchant) {
//       _memberManagerController.getClerkListWithAll(
//           merchantCode: merchantCode,
//           orderBy: "desc",
//           orderValue: "amount",
//           role: "all",
//           index: 1,
//           limit: 10);
//     }
//
//     if (memberType == MemberType.CareerPartner) {
//       _memberManagerController.getClerkListWith(
//           merchantCode: merchantCode,
//           orderBy: "desc",
//           orderValue: "amount",
//           role: "0",
//           index: 1,
//           limit: 10,
//           parentUserId: userId); //parentUserId事业合伙人userId
//     }
//
//     //获取代理商列表
//     if (memberType == MemberType.Merchant) {
//       _memberManagerController.getAgentListModel(
//           merchantCode, "desc", "amount", 1, 10);
//     }
//
//     //获取商家客户列表
//     if (memberType == MemberType.Merchant) {
//       _memberManagerController.getCustomerMerchantListModel(
//           merchantCode, "desc", "amount", "1", "10");
//     }
//     //获取合伙人客户列表
//     if (memberType == MemberType.CareerPartner ||
//         memberType == MemberType.SharesPartner) {
//       _memberManagerController.getCustomerClerkListModel(
//           merchantCode, "desc", "amount", "1", "10", userId);
//     }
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
//           title: Text("发布合伙人招聘",
//               style: TextStyle(
//                   color: CustomTheme.naviBarTitleColor, //设置字体颜色
//                   fontSize: CustomTheme.fontSize18,
//                   fontFamily: CustomTheme.fontFamily //设置字体大小ß
//                   ))),
//
//       body: Column(
//         children: [
//           Expanded(
//             child: Container(
//               // padding: EdgeInsets.only(left: 12, right: 12, top: 10),
//               padding: EdgeInsets.only(top: 10),
//               child: EasyRefresh(
//                 onRefresh: () async {
//                   getDataFromService();
//                 },
//                 child: CustomScrollView(
//                   slivers: <Widget>[
//                     SliverToBoxAdapter(
//                       child: Container(
//                         padding: EdgeInsets.only(left: 12, right: 12),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           // 底色
//                           // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
//                           borderRadius: BorderRadius.only(
//                               topRight: Radius.circular(0),
//                               topLeft: Radius.circular(0)), //单独加某一边圆角
//                         ),
//                         height: 60,
//                         // color: Colors.white,
//                         child: Image.asset(
//                           'assets/images/channel_check_in_process_bg.png',
//                           width: MediaQuery.of(context).size.width - 24,
//                           height: 60,
//                           fit: BoxFit.fill,
//                         ),
//                       ),
//                     ),
//                     SliverPadding(
//                       padding: EdgeInsets.all(5),
//                     ),
//                     SliverToBoxAdapter(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           // 边色与边宽度
//                           // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
//                           borderRadius: BorderRadius.only(
//                               topRight: Radius.circular(10),
//                               topLeft: Radius.circular(10)),
//                         ),
//                         height: 50,
//                         // color: Colors.white,
//                         child: ListTitleHeader(
//                           title: "招聘内容",
//                           subTitle: "查看更多",
//                           rightCpnHidden: true,
//                           tapAction: () {
//                             Get.toNamed<dynamic>(
//                                 ViewMoreListPageKeys.viewMoreList,
//                                 parameters: {
//                                   "memberType":
//                                       memberType == MemberType.Merchant
//                                           ? "CareerPartner"
//                                           : "SharesPartner",
//                                   "merchantCode": dic["merchantCode"] as String,
//                                   "userId": dic["userId"] as String
//                                 });
//                           },
//                         ),
//                       ),
//                     ),
//                     SliverFixedExtentList(
//                         delegate: SliverChildBuilderDelegate(_buildTextField,
//                             childCount: 1),
//                         itemExtent: 80.0),
//                     SliverToBoxAdapter(
//                       child: Container(
//                         height: 50,
//                         color: Colors.white,
//                         child: ListTitleHeader(
//                             title: "上传招聘详情页",
//                             subTitle: "查看更多",
//                             rightCpnHidden: true,
//                             tapAction: () {
//                               Get.toNamed<dynamic>(
//                                   ViewMoreListPageKeys.viewMoreList,
//                                   parameters: {
//                                     "memberType": "Agent",
//                                     "merchantCode":
//                                         dic["merchantCode"] as String,
//                                     "userId": dic["userId"] as String
//                                   });
//                             }),
//                       ),
//                     ),
//                     SliverFixedExtentList(
//                         delegate: SliverChildBuilderDelegate(_buildImagePicker,
//                             childCount: 1),
//                         itemExtent: 80.0),
//                     SliverPadding(
//                       padding: EdgeInsets.all(5),
//                     ),
//                     SliverToBoxAdapter(
//                       child: Container(
//                         decoration: BoxDecoration(
//                             color: Colors.white,
//                             // 底色
//                             border: Border.all(
//                               color: Color(0xffffffff), //边框颜色
//                               width: 0, //边框宽度
//                             ),
//                             // 边色与边宽度
//                             // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
//                             borderRadius: BorderRadius.only(
//                                 topRight: Radius.circular(0),
//                                 topLeft: Radius.circular(0)),
//                             //单独加某一边圆角
//                             boxShadow: const [
//                               BoxShadow(
//                                 color: Color(0xfff0f0f0), //阴影颜色
//                                 blurRadius: 0, //阴影范围
//                                 spreadRadius: 0, //阴影浓度
//                               ),
//                             ]),
//                         height: 50,
//                         // color: Colors.white,
//                         child: ListTitleHeader(
//                             title: "内部提成商品列表(共0件产品)",
//                             subTitle: "发布产品",
//                             rightCpnHidden: false,
//                             tapAction: () {
//                               Get.toNamed<dynamic>(
//                                   ViewMoreListPageKeys.viewMoreList,
//                                   parameters: {
//                                     "memberType":
//                                         memberType == MemberType.Merchant
//                                             ? "CustomerMerchant"
//                                             : "CustomerClerk",
//                                     "merchantCode":
//                                         dic["merchantCode"] as String,
//                                     "userId": dic["userId"] as String
//                                   });
//                             }),
//                       ),
//                     ),
//                     SliverFixedExtentList(
//                         delegate: SliverChildBuilderDelegate(_buildAddgoodsCell,
//                             childCount: 1),
//                         itemExtent: 120.0),
//                     Obx(() {
//                       return SliverFixedExtentList(
//                           delegate: SliverChildBuilderDelegate(
//                               _buildListItemCustomer,
//                               childCount: memberType == MemberType.Merchant
//                                   ? (_memberManagerController
//                                               .customerMerchantList.length >
//                                           3
//                                       ? 3
//                                       : _memberManagerController
//                                           .customerMerchantList.length)
//                                   : (_memberManagerController
//                                               .customerClerkList.length >
//                                           3
//                                       ? 3
//                                       : _memberManagerController
//                                           .customerClerkList.length)),
//                           itemExtent: 180.0);
//                     }),
//                     SliverToBoxAdapter(
//                       child: Container(
//                         height: 30,
//                         // color: Colors.green,
//                         child: Text(
//                           '',
//                           style: TextStyle(color: Colors.red, fontSize: 20),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           GestureDetector(
//             onTap: () {
//               Get.back<dynamic>();
//             },
//             child: ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: Container(
//                   width: MediaQuery.of(context).size.width - 24,
//                   height: 40,
//                   color: Colors.blue,
//                   alignment: Alignment.center,
//                   child: Text(
//                     '确定发布',
//                     style: TextStyle(color: Colors.white, fontSize: 16),
//                   ),
//                 )),
//           ),
//           SizedBox(
//             height: 15,
//           )
//         ],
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
//   Widget _buildTextField(BuildContext context, int index) {
//     return Container(
//       color: Colors.white,
//       child: Container(
//         padding: EdgeInsets.only(left: 12, right: 12),
//         child: TextField(
//           // onChanged: (String text) => _phone = text,
//           maxLines: null, //不限制行数
//
//           // maxLength: 50,
//           decoration: InputDecoration(
//               hintText: "默认",
//               border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5.0),
//                   borderSide: BorderSide()),
//               enabledBorder: const OutlineInputBorder(
//                 borderSide: BorderSide(color: Colors.grey),
//               ),
//               focusedBorder: const OutlineInputBorder(
//                 borderSide: BorderSide(color: Colors.grey),
//               )),
//         ),
//       ),
//     );
//   }
//
//   // 列表项1
//   Widget _buildImagePicker(BuildContext context, int index) {
//     return GestureDetector(
//       onTap: () async {
//         final List<AssetEntity>? assets = await AssetPicker.pickAssets(
//           context,
//           maxAssets: 1,
//         );
//         if (assets != null) {
//           // _userInfoController.image(assets.first);
//           // _liveRoomSettingsController
//           //     .createOssStsUploadWithFile(assets);
//         }
//       },
//       child: Container(
//         color: Colors.white,
//         padding: EdgeInsets.only(left: 12),
//         child: Row(
//           children: [
//             Container(
//               decoration: BoxDecoration(
//                 // color: Colors.red, // 底色
//                 border: Border.all(
//                   color: Color(0xff999999), //边框颜色
//                   width: 1, //边框宽度
//                 ), // 边色与边宽度
//                 borderRadius: BorderRadius.circular(6), //单独加某一边圆角
//               ),
//               width: 60,
//               height: 60,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Icon(Icons.add_a_photo),
//                   // Image.asset('assets/images/channel_check_in_process_bg.png', width: 25, height:25,fit: BoxFit.fill,),
//                   SizedBox(
//                     height: 4,
//                   ),
//                   Text(
//                     '图片',
//                     style: TextStyle(color: Color(0xff999999), fontSize: 12),
//                   )
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   // 列表项1
//   Widget _buildAddgoodsCell(BuildContext context, int index) {
//     return GestureDetector(
//       child: Container(
//         color: Colors.white,
//         padding: EdgeInsets.only(left: 12),
//         child: Row(
//           children: [
//             Container(
//               decoration: BoxDecoration(
//                 // color: Colors.red, // 底色
//                 border: Border.all(
//                   color: Color(0xff999999), //边框颜色
//                   width: 1, //边框宽度
//                 ), // 边色与边宽度
//                 borderRadius: BorderRadius.circular(6), //单独加某一边圆角
//               ),
//               width: MediaQuery.of(context).size.width - 24,
//               height: 110,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Icon(Icons.add),
//                   // Image.asset('assets/images/channel_check_in_process_bg.png', width: 25, height:25,fit: BoxFit.fill,),
//                   SizedBox(
//                     height: 4,
//                   ),
//                   Text(
//                     '您的企业还未添加任何商品',
//                     style: TextStyle(color: Color(0xff999999), fontSize: 12),
//                   )
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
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
//         Get.toNamed<dynamic>(AgentDetailsPageKeys.agentDetails,
//             arguments: _memberManagerController.agentList[index]);
//       },
//       child: MemberCell(
//         cell_index: index,
//         itemModel: _memberManagerController.agentList[index],
//         memberType: MemberType.Agent,
//         borderRadius: 0,
//       ),
//     );
//   }
//
//   // 列表项
//   Widget _buildListItemCustomer(BuildContext context, int index) {
//     return GestureDetector(
//       onTap: () {
//         Get.toNamed<dynamic>(CustomerDataPageKeys.customerDetails,
//             parameters: {
//               "memberType": memberType == MemberType.Merchant
//                   ? "CustomerMerchant"
//                   : "CustomerClerk"
//             },
//             arguments: memberType == MemberType.Merchant
//                 ? _memberManagerController.customerMerchantList[index]
//                 : _memberManagerController.customerClerkList[index]);
//       },
//       child: MemberCell(
//         cell_index: index,
//         itemModel: memberType == MemberType.Merchant
//             ? _memberManagerController.customerMerchantList[index]
//             : _memberManagerController.customerClerkList[index],
//         memberType: memberType == MemberType.Merchant
//             ? MemberType.CustomerMerchant
//             : MemberType.CustomerClerk,
//         borderRadius: 0,
//       ),
//     );
//   }
// }
