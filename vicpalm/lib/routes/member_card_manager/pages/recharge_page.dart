// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
// import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/recharge_page_bindings.dart';
// import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/recharge_page_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/bank_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/member_recharge_request.dart';
// import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_easyrefresh/easy_refresh.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_helper/weclubbing_helper.dart';
//
// export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/recharge_page_bindings.dart';
// export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
//
// @GetXRouteGetPage(
//     name: MemberCardManagerKeys.rechargePage, binding: RechargePageBinding)
// class RechargePage extends GetView<RechargePageController>
//     with WidgetsBindingObserver {
//   /// 设置控制器
//   RechargePageController get _rechargePageController => controller;
//
//   /// 用户详情
//   UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;
//
//   // const RecordListPage({Key? key}) : super(key: key);
//   final startTime = (DateTime(2017, 1, 1).format(format: "yyyy-MM-dd") +
//           " 00:00:00" as String)
//       .obs;
//   final open = false.obs;
//   final bankCardNomber = "".obs;
//   var screenList = ['50', '100', '200', '500', "1000", "2000"];
//   var cellList = [
//     '微信支付',
//     '银行卡支付',
//   ];
//   var bankCardList = [
//     '中国建设银行(1234)',
//     '中国农业银行(1234)',
//     '中国交通银行(1234)',
//     '中国广大银行(1234)',
//   ];
//
//   ///选择充值金额或者自定义下表0--6（6是自定义）
//   final selectedIndex = 0.obs;
//   final selectedPrice = "50".obs;
//
//   ///选择充值金额或者自定义下表0--6（6是自定义）
//   final payType = "微信支付".obs;
//   final ScreenItem = "全部".obs;
//   final endtTime =
//       (DateTime.now().format(format: "yyyy-MM-dd") + " 23:59:59" as String).obs;
//   Map<String, dynamic> dic = Get.parameters;
//
//   final selectedModel = CouponList().obs;
//
//   @override
//   Widget build(BuildContext context) {
//     ///获取当前页面数据
//     _rechargePageController.getRechargePageMerchantMemberBalanceAction(
//         merchantCode: userInfo.merchantCode.toString());
//
//     ///获取银行卡列表
//     _rechargePageController.getBankerCardListAction();
//
//     ///键盘监听
//     WidgetsBinding.instance!.addObserver(this);
//     WidgetsBinding.instance!.addPostFrameCallback((_) {
//       if (MediaQuery.of(context).viewInsets.bottom == 0) {
//         //关闭键盘
//         print("关闭键盘");
//       } else {
//         this.selectedIndex(6);
//         //显示键盘
//         print("显示键盘");
//       }
//     });
//
//     return GestureDetector(
//       onTap: () {
//         FocusManager.instance.primaryFocus!.unfocus();
//       },
//       child: Container(
//           decoration: BoxDecoration(
//             color: Color(0xffF6F6F6),
//             image: DecorationImage(
//               alignment: Alignment.topCenter,
//               image: AssetImage('assets/images/bg.png'),
//               fit: BoxFit.fitWidth,
//             ),
//           ),
//           child: Scaffold(
//             // backgroundColor: const Color(0xffF5F5F5),
//             backgroundColor: Colors.transparent,
//             appBar: AppBar(
//                 elevation: 0,
//                 backgroundColor: Colors.transparent,
//                 centerTitle: true,
//                 title: const Text(
//                   "预充值",
//                   style: TextStyle(
//                     fontSize: 16,
//                   ),
//                 ),
//                 actions: <Widget>[
//                   InkWell(
//                     onTap: () {
//                       DSDialog.show(
//                           titleText: "预充值说明",
//                           labelText:
//                               "充值后可用于购买支付该商家的商品，如出现充值后需退款的问题，用户需与商家沟通并进行线下退款。",
//                           confirmText: "我知道了");
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       child: Image.asset(
//                         "assets/images/membercard/icon_circle_question.png",
//                         width: 20,
//                         height: 20,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 10,
//                   )
//                 ]),
//
//             body:
//                 // Expanded(
//                 //
//                 //   child:
//                 Column(
//               children: [
//                 Expanded(
//                   child: EasyRefresh(
//                     child: CustomScrollView(
//                       slivers: <Widget>[
//                         SliverFixedExtentList(
//                             delegate: SliverChildBuilderDelegate(rechargeHeader,
//                                 childCount: 1),
//                             itemExtent: 105.0),
//                         SliverPadding(
//                           padding: EdgeInsets.all(8),
//                         ),
//                         SliverFixedExtentList(
//                             delegate: SliverChildBuilderDelegate(
//                                 MemberCardListCellTap,
//                                 childCount: 1),
//                             itemExtent: 208.0),
//                         SliverPadding(
//                           padding: EdgeInsets.all(8),
//                         ),
//                         SliverFixedExtentList(
//                             delegate: SliverChildBuilderDelegate(Cell2,
//                                 childCount: 1),
//                             itemExtent: 56.0),
//                         SliverPadding(
//                           padding: EdgeInsets.all(8),
//                         ),
//                         SliverToBoxAdapter(
//                           child: Container(
//                             padding: EdgeInsets.only(left: 16, right: 16),
//                             child: Container(
//                               padding: EdgeInsets.only(left: 16, right: 16),
//                               decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   // 底色
//                                   border: Border.all(
//                                     color: Color(0xffffffff), //边框颜色
//                                     width: 0, //边框宽度
//                                   ),
//                                   // 边色与边宽度
//                                   // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
//                                   borderRadius: BorderRadius.only(
//                                       topRight: Radius.circular(12),
//                                       topLeft: Radius.circular(12)),
//                                   //单独加某一边圆角
//                                   boxShadow: const [
//                                     BoxShadow(
//                                       color: Color(0xfff0f0f0), //阴影颜色
//                                       blurRadius: 0, //阴影范围
//                                       spreadRadius: 0, //阴影浓度
//                                     ),
//                                   ]),
//                               height: 12,
//                               width: MediaQuery.of(context).size.width - 32,
//                             ),
//                           ),
//                         ),
//                         SliverFixedExtentList(
//                             delegate: SliverChildBuilderDelegate(Cell3,
//                                 childCount: 2),
//                             itemExtent: 48.0),
//                         Obx(() {
//                           return SliverFixedExtentList(
//                               delegate: SliverChildBuilderDelegate(Cell4,
//                                   childCount: _rechargePageController
//                                       .bankEntityList.value.length),
//                               itemExtent: 48.0);
//                         }),
//                         Obx(() {
//                           return SliverToBoxAdapter(
//                             child: GestureDetector(
//                               onTap: () {
//                                 Get.toNamed<dynamic>(UserPageKeys.editBankCard)!
//                                     .then((dynamic value) {
//                                   if (value != null) {
//                                     _rechargePageController
//                                         .getBankerCardListAction();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: MediaQuery.of(context).size.width,
//                                 height: _rechargePageController
//                                             .bankEntityList.value.length ==
//                                         0
//                                     ? 48
//                                     : 0,
//                                 // color: Colors.green,
//                                 child:
//                                     // _rechargePageController.bankEntityList.value.length ==1 ?
//                                     Container(
//                                   padding: EdgeInsets.only(left: 16, right: 16),
//                                   color: Colors.transparent,
//                                   child: Container(
//                                     color: Colors.white,
//                                     padding:
//                                         EdgeInsets.only(left: 16, right: 16),
//                                     child: Row(
//                                       children: [
//                                         SizedBox(
//                                           width: 28,
//                                         ),
//                                         Image.asset(
//                                           "assets/images/membercard/icon_bankcard.png",
//                                           width: 20,
//                                           height: 20,
//                                         ),
//                                         SizedBox(
//                                           width: 8,
//                                         ),
//                                         Text(
//                                           '添加银行卡',
//                                           style: TextStyle(
//                                               color: Color(0xff37424D),
//                                               fontSize: 14),
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                 )
//                                 // :SizedBox()
//                                 ,
//                               ),
//                             ),
//                           );
//                         }),
//                         SliverToBoxAdapter(
//                           child: Container(
//                             padding: EdgeInsets.only(left: 16, right: 16),
//                             child: Container(
//                               padding: EdgeInsets.only(left: 16, right: 16),
//                               decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   // 底色
//                                   border: Border.all(
//                                     color: Color(0xffffffff), //边框颜色
//                                     width: 0, //边框宽度
//                                   ),
//                                   // 边色与边宽度
//                                   // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
//                                   borderRadius: BorderRadius.only(
//                                       bottomLeft: Radius.circular(12),
//                                       bottomRight: Radius.circular(12)),
//                                   //单独加某一边圆角
//                                   boxShadow: const [
//                                     BoxShadow(
//                                       color: Color(0xfff0f0f0), //阴影颜色
//                                       blurRadius: 0, //阴影范围
//                                       spreadRadius: 0, //阴影浓度
//                                     ),
//                                   ]),
//                               height: 12,
//                               width: MediaQuery.of(context).size.width - 32,
//                             ),
//                           ),
//                         ),
//                         SliverPadding(
//                           padding: EdgeInsets.all(20),
//                         ),
//                         SliverToBoxAdapter(
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Container(
//                                 padding: EdgeInsets.only(left: 16, right: 16),
//                                 color: Colors.transparent,
//                                 child: Container(
//                                     padding:
//                                         EdgeInsets.only(left: 12, right: 12),
//                                     color: Colors.white,
//                                     child: ThirdPartyPayPopups())),
//                           ),
//                         ),
//                         SliverPadding(
//                           padding: EdgeInsets.all(20),
//                         ),
//                         SliverToBoxAdapter(
//                           child: Container(
//                             height: 120,
//                             // color: Colors.green,
//                             child: Column(
//                               children: [
//                                 // GestureDetector(
//                                 //   onTap: (){
//                                 //     Get.toNamed<dynamic>(SettingPageKeys.applyAgreement,parameters: {"title":"预充值说明"});
//                                 //   },
//                                 //   child: Row(
//                                 //     mainAxisAlignment: MainAxisAlignment.center,
//                                 //     children: const [
//                                 //       Icon(
//                                 //         Icons.question_answer,
//                                 //         color: Color(0xff2F95FB),
//                                 //       ),
//                                 //       Text(
//                                 //         '我了解并同意《充值服务说明》',
//                                 //         style: TextStyle(
//                                 //             color: Color(0xff2F95FB),
//                                 //             fontSize: 12),
//                                 //       )
//                                 //     ],
//                                 //   ),
//                                 // ),
//                                 // const SizedBox(
//                                 //   height: 16,
//                                 // ),
//                                 GestureDetector(
//                                   onTap: () {
//                                     // if (payType.value == "微信支付") {
//                                     //   // _rechargePageController.action();
//                                     //
//                                     //
//                                     //
//                                     //
//                                     //   Get.put(PayController()).paySubmit(
//                                     //       model: MemberRechargeRequest(
//                                     //         channel: "channel_wechat",
//                                     //         merchantCode: userInfo
//                                     //             .merchantCode
//                                     //             .toString(),
//                                     //         amount: 50,//selectedPrice.value,
//                                     //         couponCode: (selectedModel.value
//                                     //         as CouponList)
//                                     //             .code
//                                     //             .toString(),
//                                     //         frpCode: "",
//                                     //         bankCard: bankCardNomber.value,
//                                     //         // Get.put(PayController()).testInputController.value.text,
//                                     //         // orderCode: "",
//                                     //       ),
//                                     //       type: BuyType.memberRecharge,
//                                     //       callBack: (value) {
//                                     //         print('print 14:55: ${value}');
//                                     //       });
//                                     //
//                                     //
//                                     // } else {
//
//                                     if (selectedModel == null ||
//                                         selectedModel.value == null ||
//                                         selectedModel.value.code == null ||
//                                         selectedModel.value.code == "") {
//                                       Get.put(PayController()).paySubmit(
//                                           model: MemberRechargeRequest(
//                                             channel: "channel_joinpay",
//                                             merchantCode: userInfo.merchantCode
//                                                 .toString(),
//                                             amount: 50,
//                                             //selectedPrice.value,
//                                             couponCode: (selectedModel.value
//                                                     as CouponList)
//                                                 .code
//                                                 .toString(),
//                                             frpCode: "",
//                                             bankCard: bankCardNomber.value,
//                                             // Get.put(PayController()).testInputController.value.text,
//                                             // orderCode: "",
//                                           ),
//                                           type: BuyType.memberRecharge,
//                                           callBack: (value) {
//                                             print('print 14:55: ${value}');
//                                           });
//
//                                       // });
//                                     } else {
//                                       Get.put(PayController()).paySubmit(
//                                           model: MemberRechargeRequest(
//                                             channel: "channel_joinpay",
//                                             merchantCode: userInfo.merchantCode
//                                                 .toString(),
//                                             amount: 50,
//                                             //selectedPrice.value,
//                                             couponCode: (selectedModel.value
//                                                     as CouponList)
//                                                 .code
//                                                 .toString(),
//                                             frpCode: "",
//                                             bankCard: bankCardNomber.value,
//                                             // Get.put(PayController()).testInputController.value.text,
//                                             // orderCode: "",
//                                           ),
//                                           type: BuyType.memberRecharge,
//                                           callBack: (value) {
//                                             print('print 14:55: ${value}');
//                                           });
//
//                                       //
//                                       // });
//                                     }
//                                     // }
//                                   },
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       color: Color(0xff2F95FB),
//                                       // 底色
//                                       // border: Border.all(
//                                       //   color: Color(0xffffffff), //边框颜色
//                                       //   width: 0, //边框宽度
//                                       // ),
//                                       borderRadius: BorderRadius.circular(22),
//                                     ),
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       width: MediaQuery.of(context).size.width -
//                                           32,
//                                       height: 44,
//                                       child: const Text(
//                                         '充值',
//                                         style: TextStyle(
//                                             color: Colors.white, fontSize: 16),
//                                       ),
//                                     ),
//                                   ),
//                                 )
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 )
//               ],
//             ),
//             // )
//           )),
//     );
//   }
//
//   List<Widget> layoutItemList(BuildContext context) {
//     List<Widget> l = [];
//     for (int i = 0; i < screenList.length; i++) {
//       Widget c = ClipRRect(
//           borderRadius: BorderRadius.circular(8.0), //弧度
//           child: GestureDetector(
//             onTap: () {
//               // searchAction=true;
//               // searchStr("666666");
//               // this.open(false);
//               // this.ScreenItem(screenList[i]);
//               ///隐藏键盘
//               FocusManager.instance.primaryFocus!.unfocus();
//               this.selectedIndex(i);
//               this.selectedPrice(screenList[i]);
//             },
//             child: Obx(() {
//               return Container(
//                 decoration: BoxDecoration(
//                   color: i == this.selectedIndex.value
//                       ? Color(0xff2F95FB).withAlpha(15)
//                       : Colors.white, // 底色
//                   border: Border.all(
//                     color: i == this.selectedIndex.value
//                         ? Color(0xff2F95FB)
//                         : Color(0xffD8D8D8), //边框颜色
//                     width: 0.5, //边框宽度
//                   ), // 边色与边宽度
//                   borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
//                   //borderRadius: BorderRadius.only(
//                   //  topRight: Radius.circular(10),
//                   // bottomRight: Radius.circular(10)) //单独加某一边圆角
//                   // boxShadow: const [BoxShadow(
//                   //   color: Color(0xfff0f0f0), //阴影颜色
//                   //   blurRadius: 2, //阴影范围
//                   //   spreadRadius: 12, //阴影浓度
//                   // ),
//                   // ]
//                 ),
//                 // padding: EdgeInsets.only(top: 2),
//                 width: 98,
//                 height: 56,
//                 alignment: Alignment.center,
//                 // color: Color(0xfff0f0f0),
//                 child: Text(screenList[i],
//                     overflow: TextOverflow.ellipsis,
//                     maxLines: 1,
//                     style: TextStyle(
//                         color: i == this.selectedIndex.value
//                             ? Color(0xff2F95FB)
//                             : Color(0xff37424D),
//                         fontSize: 12),
//                     textAlign: TextAlign.center),
//               );
//             }),
//           ));
//       l.add(c);
//     }
//     return l;
//   }
//
//   // 列表项
//   Widget rechargeHeader(BuildContext context, int index) {
//     return Container(
//       decoration: BoxDecoration(
//           // color: Color(0xff2F95FB),
//           // 底色
//           // border: Border.all(
//           //   color: Color(0xffffffff), //边框颜色
//           //   width: 0, //边框宽度
//           // ),
//           ),
//       height: 104,
//       // color: Colors.white,
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text("￥",
//                       style: TextStyle(
//                           color: Colors.white, //设置字体颜色
//                           fontSize: CustomTheme.fontSize14,
//                           fontFamily: CustomTheme.fontFamily //设置字体大小ß
//                           )),
//                   Text(
//                       _rechargePageController.total == null
//                           ? "666"
//                           : _rechargePageController.total.toString(),
//                       style: TextStyle(
//                           color: Colors.white, //设置字体颜色
//                           fontSize: CustomTheme.fontSize18,
//                           fontFamily: CustomTheme.fontFamily //设置字体大小ß
//                           ))
//                 ],
//               ),
//               SizedBox(
//                 height: 5,
//               ),
//               Text("当前累计充值金额",
//                   style: TextStyle(
//                       color: Colors.white, //设置字体颜色
//                       fontSize: CustomTheme.fontSize14,
//                       fontFamily: CustomTheme.fontFamily //设置字体大小ß
//                       ))
//             ],
//           ),
//           Container(
//             width: 1,
//             height: 56,
//             color: Color(0xff7BC4FB),
//           ),
//           Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text("￥",
//                       style: TextStyle(
//                           color: Colors.white, //设置字体颜色
//                           fontSize: CustomTheme.fontSize14,
//                           fontFamily: CustomTheme.fontFamily //设置字体大小ß
//                           )),
//                   Text(
//                       _rechargePageController.balance == null
//                           ? "666"
//                           : _rechargePageController.balance.toString(),
//                       style: TextStyle(
//                           color: Colors.white, //设置字体颜色
//                           fontSize: CustomTheme.fontSize18,
//                           fontFamily: CustomTheme.fontFamily //设置字体大小ß
//                           ))
//                 ],
//               ),
//               SizedBox(
//                 height: 5,
//               ),
//               Text("当前可用预充值",
//                   style: TextStyle(
//                       color: Colors.white, //设置字体颜色
//                       fontSize: CustomTheme.fontSize14,
//                       fontFamily: CustomTheme.fontFamily //设置字体大小ß
//                       ))
//             ],
//           )
//         ],
//       ),
//     );
//   }
//
//   // 列表项
//   Widget MemberCardListCellTap(BuildContext context, int index) {
//     return GestureDetector(
//       onTap: () {
//         Get.toNamed<dynamic>(MemberCardManagerKeys.recordDetailsPage,
//             parameters: {"title": (dic["title"] as String)});
//       },
//       child: Container(
//         // color: Colors.red,
//         padding: EdgeInsets.only(left: 16, right: 16),
//         child: Expanded(
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Container(
//               color: Colors.white,
//               child: Column(
//                 children: [
//                   SizedBox(
//                     height: 16,
//                   ),
//                   Wrap(
//                     runSpacing: 8,
//                     spacing:
//                         (MediaQuery.of(context).size.width - 32 - 98 * 3) / 5,
//                     direction: Axis.horizontal,
//                     alignment: WrapAlignment.start,
//                     runAlignment: WrapAlignment.start,
//                     children: layoutItemList(context),
//                   ),
//                   SizedBox(
//                     height: 10,
//                   ),
//                   Obx(() {
//                     return Container(
//                       padding: EdgeInsets.only(left: 10, right: 10),
//                       width: MediaQuery.of(context).size.width - 64,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         color: Colors.white, // 底色
//                         border: Border.all(
//                           color: this.selectedIndex == 6
//                               ? Color(0xff2F95FB)
//                               : Color(0xffD8D8D8), //边框颜色
//                           width: 0.5, //边框宽度
//                         ), // 边色与边宽度
//                         borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
//                         //borderRadius: BorderRadius.only(
//                         //  topRight: Radius.circular(10),
//                         // bottomRight: Radius.circular(10)) //单独加某一边圆角
//                         // boxShadow: const [BoxShadow(
//                         //   color: Color(0xfff0f0f0), //阴影颜色
//                         //   blurRadius: 2, //阴影范围
//                         //   spreadRadius: 12, //阴影浓度
//                         // ),
//                         // ]
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             width: MediaQuery.of(context).size.width -
//                                 64 -
//                                 40 -
//                                 20,
//                             child: TextField(
//                               onChanged: (String text) => {
//                                 print(text),
//                                 this.selectedPrice(text),
//                               },
//                               // key: tfKey ,
//                               // maxLength:12,
//                               keyboardType: TextInputType.number,
//                               decoration: const InputDecoration(
//                                   hintText: "自定义金额",
//                                   // border: OutlineInputBorder(
//                                   //     borderRadius:
//                                   //         BorderRadius.circular(5.0),
//                                   //     borderSide:  BorderSide()),
//                                   enabledBorder: UnderlineInputBorder(
//                                     borderSide:
//                                         BorderSide(color: Colors.transparent),
//                                   ),
//                                   focusedBorder: UnderlineInputBorder(
//                                     borderSide:
//                                         BorderSide(color: Colors.transparent),
//                                   )),
//                             ),
//                           ),
//                           Container(
//                             width: 30,
//                             child: Text("元",
//                                 overflow: TextOverflow.ellipsis,
//                                 maxLines: 1,
//                                 style: TextStyle(
//                                     color: Color(0xff37424D), fontSize: 14),
//                                 textAlign: TextAlign.center),
//                           ),
//                         ],
//                       ),
//                     );
//                   }),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
// // 列表项
//   Widget Cell2(BuildContext context, int index) {
//     return GestureDetector(
//       onTap: () {
//         Get.toNamed<dynamic>(MemberCardManagerKeys.ticketListPage, parameters: {
//           "title": (dic["title"] as String),
//           "select": "true",
//           "id": (selectedModel.value == null || selectedModel.value.id == null)
//               ? "0"
//               : selectedModel.value.id.toString(),
//           "storeCode": (dic["storeCode"] as String),
//           "price": this.selectedPrice.value
//         }, arguments: (dynamic v) {
//           this.selectedModel(v as CouponList);
//         });
//       },
//       child: Container(
//         // color: Colors.red,
//         padding: EdgeInsets.only(left: 16, right: 16),
//         child: Expanded(
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Container(
//               color: Colors.white,
//               padding: EdgeInsets.only(left: 16, right: 16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("我的券",
//                       overflow: TextOverflow.ellipsis,
//                       maxLines: 1,
//                       style: TextStyle(color: Color(0xff37424D), fontSize: 14),
//                       textAlign: TextAlign.center),
//                   Row(
//                     children: [
//                       Obx(() {
//                         return Text(
//                             selectedModel.value != null &&
//                                     selectedModel.value.id != null
//                                 ? "-" +
//                                     selectedModel.value.rebatePriceYuan
//                                         .toString()
//                                 : "不使用优惠",
//                             overflow: TextOverflow.ellipsis,
//                             maxLines: 1,
//                             style: TextStyle(
//                                 color: Color(0xffA0A0A0), fontSize: 12),
//                             textAlign: TextAlign.center);
//                       }),
//                       Icon(
//                         Icons.arrow_forward_ios,
//                         size: 14.0,
//                         color: Color(0xffA0A0A0),
//                       )
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
// // 列表项
//   Widget Cell3(BuildContext context, int index) {
//     return GestureDetector(
//       onTap: () {
//         if (index == 1) {
//           Get.toNamed<dynamic>(UserPageKeys.bankCardList)!
//               .then((dynamic value) {
//             if (value != null) {
//               _rechargePageController.getBankerCardListAction();
//             }
//           });
//         } else {
//           this.payType(cellList[index]);
//         }
//
//         // Get.toNamed<dynamic>(MemberCardManagerKeys.recordDetailsPage,parameters:{"title":(dic["title"] as String)});
//       },
//       child: Container(
//         // color: Colors.red,
//         padding: EdgeInsets.only(left: 16, right: 16),
//         child: Expanded(
//           child: ClipRRect(
//             // borderRadius: BorderRadius.circular(12),
//             child: Container(
//               color: Colors.white,
//               padding: EdgeInsets.only(left: 16, right: 16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Image.asset(
//                         index == 0
//                             ? "assets/images/membercard/icon_wechatpay.png"
//                             : "assets/images/membercard/icon_bankcard.png",
//                         width: 20,
//                         height: 20,
//                       ),
//                       SizedBox(
//                         width: 8,
//                       ),
//                       Text(
//                         cellList[index],
//                         overflow: TextOverflow.ellipsis,
//                         maxLines: 1,
//                         style:
//                             TextStyle(color: Color(0xff37424D), fontSize: 16),
//                         textAlign: TextAlign.center,
//                       ),
//                     ],
//                   ),
//                   index == 0
//                       ? Obx(() {
//                           return this.payType.value == "微信支付"
//                               ? Row(
//                                   children: [
//                                     // Icon(
//                                     //   Icons.select_all,
//                                     //   size: 14.0,
//                                     //   color: Color(0xff2F95FB),
//                                     // )
//                                     Image.asset(
//                                       "assets/images/membercard/建设银行.png",
//                                       width: 20,
//                                       height: 20,
//                                     )
//                                   ],
//                                 )
//                               : SizedBox();
//                         })
//                       : Row(
//                           children: [
//                             Text("更多银行卡",
//                                 overflow: TextOverflow.ellipsis,
//                                 maxLines: 1,
//                                 style: TextStyle(
//                                     color: Color(0xffA0A0A0), fontSize: 12),
//                                 textAlign: TextAlign.center),
//                             Icon(
//                               Icons.arrow_forward_ios,
//                               size: 14.0,
//                               color: Color(0xffA0A0A0),
//                             )
//                           ],
//                         )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // 列表项
//   Widget Cell4(BuildContext context, int index) {
//     return GestureDetector(
//       onTap: () {
//         bankCardNomber(
//             (_rechargePageController.bankEntityList.value[index] as BankEntity)
//                         .bankCard !=
//                     null
//                 ? (_rechargePageController.bankEntityList.value[index]
//                         as BankEntity)
//                     .bankCard
//                 : "");
//         this.payType(((_rechargePageController.bankEntityList.value[index] as BankEntity).bank != null
//                 ? (_rechargePageController.bankEntityList.value[index] as BankEntity)
//                     .bank
//                     .toString()
//                 : "") +
//             (_rechargePageController.bankEntityList.value[index] as BankEntity)
//                 .bankCard!
//                 .substring(
//                     (_rechargePageController.bankEntityList.value[index] as BankEntity)
//                                 .bankCard!
//                                 .length >=
//                             4
//                         ? (_rechargePageController.bankEntityList.value[index]
//                                     as BankEntity)
//                                 .bankCard!
//                                 .length -
//                             4
//                         : 0,
//                     (_rechargePageController.bankEntityList.value[index]
//                             as BankEntity)
//                         .bankCard!
//                         .length)
//                 .toString());
//         // Get.toNamed<dynamic>(MemberCardManagerKeys.recordDetailsPage,parameters:{"title":(dic["title"] as String)});
//       },
//       child: Container(
//         // color: Colors.red,
//         padding: EdgeInsets.only(left: 16, right: 16),
//         child: Expanded(
//           child: ClipRRect(
//             // borderRadius: BorderRadius.circular(12),
//             child: Container(
//               color: Colors.white,
//               padding: EdgeInsets.only(left: 16, right: 16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       SizedBox(
//                         width: 28,
//                       ),
//                       Image.asset(
//                         "assets/images/membercard/建设银行.png",
//                         width: 16,
//                         height: 16,
//                       ),
//                       SizedBox(
//                         width: 8,
//                       ),
//                       Obx(() {
//                         return Text(
//                             ((_rechargePageController.bankEntityList.value[index] as BankEntity).bank != null
//                                     ? (_rechargePageController.bankEntityList.value[index]
//                                             as BankEntity)
//                                         .bank
//                                         .toString()
//                                     : "") +
//                                 (_rechargePageController.bankEntityList.value[index]
//                                         as BankEntity)
//                                     .bankCard!
//                                     .substring(
//                                         (_rechargePageController.bankEntityList.value[index] as BankEntity).bankCard!.length >= 4
//                                             ? (_rechargePageController
//                                                             .bankEntityList
//                                                             .value[index]
//                                                         as BankEntity)
//                                                     .bankCard!
//                                                     .length -
//                                                 4
//                                             : 0,
//                                         (_rechargePageController.bankEntityList
//                                                 .value[index] as BankEntity)
//                                             .bankCard!
//                                             .length)
//                                     .toString(),
//                             overflow: TextOverflow.ellipsis,
//                             maxLines: 1,
//                             style: TextStyle(color: Color(0xff37424D), fontSize: 14),
//                             textAlign: TextAlign.center);
//                       }),
//                     ],
//                   ),
//                   Obx(() {
//                     return this.payType.value ==
//                             ((_rechargePageController.bankEntityList.value[index] as BankEntity).bank != null
//                                     ? (_rechargePageController.bankEntityList.value[index]
//                                             as BankEntity)
//                                         .bank
//                                         .toString()
//                                     : "") +
//                                 (_rechargePageController.bankEntityList.value[index]
//                                         as BankEntity)
//                                     .bankCard!
//                                     .substring(
//                                         (_rechargePageController.bankEntityList.value[index] as BankEntity).bankCard!.length >= 4
//                                             ? (_rechargePageController
//                                                             .bankEntityList
//                                                             .value[index]
//                                                         as BankEntity)
//                                                     .bankCard!
//                                                     .length -
//                                                 4
//                                             : 0,
//                                         (_rechargePageController.bankEntityList
//                                                 .value[index] as BankEntity)
//                                             .bankCard!
//                                             .length)
//                                     .toString()
//                         ? Row(
//                             children: [
//                               Icon(
//                                 Icons.select_all,
//                                 size: 14.0,
//                                 color: Color(0xff2F95FB),
//                               )
//                             ],
//                           )
//                         : SizedBox();
//                   })
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
