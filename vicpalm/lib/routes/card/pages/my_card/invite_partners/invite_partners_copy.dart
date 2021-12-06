// import 'dart:math';
//
// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/bindings/invite_partners_bindings.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/controllers/invite_partners/invite_partners_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/models/invite_partners/invite_partners_request.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/invite_partners/invite_partners_test.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
// import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
// import 'package:com_weclubbing_vicpalm/routes/scan/page/qr_code_page.dart';
// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:qr_flutter/qr_flutter.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_theme/weclubbing_theme.dart';
//
// export 'package:com_weclubbing_vicpalm/routes/card/bindings/invite_partners_bindings.dart';
// export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
//
// /// create by 韦斌 on 2021/12/1 20:42
// /// 说明: 邀请海报
// ///
// @GetXRouteGetPage(
//   name: CardPageKeys.invitePartners,
//   binding: InvitePartnersBinding,
// )
// class InvitePartners extends StatefulWidget {
//   /// 邀请海报
//   const InvitePartners({Key? key}) : super(key: key);
//
//   @override
//   _InvitePartnersState createState() => _InvitePartnersState();
// }
//
// class _InvitePartnersState extends State<InvitePartners> {
//   /// 控制器
//   final _invitePartnersController = Get.find<InvitePartnersController>();
//
//   // 进度监听对象
//   final ValueNotifier<double> factor = ValueNotifier<double>(1 / 2);
//
//   // 页数监听对象
//   final ValueNotifier<int> page = ValueNotifier<int>(1);
//
//   // 页面滑动控制器
//   late PageController _ctrl;
//
//   Color get startColor => Colors.red; // 起点颜色
//   Color get endColor => Colors.blue; // 终点颜色
//
//   @override
//   void initState() {
//     super.initState();
//
//     _ctrl = PageController()
//       ..addListener(() {
//         double value = (_ctrl.page! + 1) % 2 / 2;
//         factor.value = value == 0 ? 1 : value;
//       });
//   }
//
//   Widget _buildProgress() => Container(
//         margin: const EdgeInsets.only(bottom: 12, left: 48, right: 48, top: 10),
//         height: 2,
//         child: ValueListenableBuilder(
//           valueListenable: factor,
//           builder: (context, value, child) {
//             return LinearProgressIndicator(
//               value: factor.value,
//               valueColor: AlwaysStoppedAnimation(
//                 Color.lerp(
//                   startColor,
//                   endColor,
//                   factor.value,
//                 ),
//               ),
//             );
//           },
//         ),
//       );
//
//   Widget _buildAnimOfItem(
//     BuildContext context,
//     Widget child,
//     int index,
//   ) {
//     double value;
//     if (_ctrl.position.haveDimensions) {
//       value = (_ctrl.page! - index);
//     } else {
//       value = index.toDouble();
//     }
//     value = (1 - ((value.abs()) * .5)).clamp(0, 1).toDouble();
//     value = Curves.easeOut.transform(value);
//     return Transform(
//       transform: Matrix4.diagonal3Values(1.0, value, 1.0),
//       alignment: Alignment.center,
//       child: child,
//     );
//   }
//
//   /// item
//   Widget itemView({
//     String? text,
//     Function()? onTap,
//   }) {
//     return Expanded(
//       child: DSTouchable(
//         onPress: onTap,
//         child: Column(
//           children: [
//             Image.asset(
//               "assets/images/merchant/icon_merchant_call.png",
//               width: 35,
//               height: 35,
//             ),
//             SizedBox(
//               height: context.wbSize.s8,
//             ),
//             Text(
//               text ?? "",
//               style: context.t12,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// 分享视图
//   Widget shareView() {
//     return Container(
//       width: MediaQuery.of(context).size.width,
//       decoration: BoxDecoration(
//           color: Colors.redAccent,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(context.wbSize.radius8),
//             topRight: Radius.circular(context.wbSize.radius8),
//           )),
//       child: Column(
//         children: [
//           Container(
//             height: 36,
//             alignment: Alignment.center,
//             child: Text(
//               "分享",
//               style: context.t14,
//             ),
//           ),
//           Row(
//             children: [
//               itemView(
//                 text: "微信",
//                 onTap: () {},
//               ),
//               itemView(text: "朋友圈"),
//               itemView(text: "下载"),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// 按钮
//   Widget btnView() {
//     return Container(
//       width: MediaQuery.of(context).size.width,
//       height: 48,
//       color: Colors.orange,
//       child: DSTouchable(
//         onPress: () {
//           _invitePartnersController.isShare =
//               !_invitePartnersController.isShare;
//         },
//         child: Text(
//           _invitePartnersController.isShare ? "取消" : "分享",
//           style: context.t16,
//         ),
//       ),
//     );
//   }
//
//   // Expanded(
//   //   child: Container(
//   //       // padding: EdgeInsets.only(bottom: 80, top: 40),
//   //       child: Column(
//   //     children: [
//   //       Expanded(
//   //         child: PageView.builder(
//   //           onPageChanged: (index) => page.value = index + 1,
//   //           controller: _ctrl,
//   //           itemCount: testWidgets.length,
//   //           itemBuilder: (_, index) => AnimatedBuilder(
//   //               child: LayoutBuilder(
//   //                 builder: (
//   //                   BuildContext context,
//   //                   BoxConstraints constraints,
//   //                 ) {
//   //                   return SizedBox(
//   //                     width: constraints.maxWidth,
//   //                     height: constraints.maxHeight,
//   //                     child: Center(
//   //                       child: testWidgets[index],
//   //                     ),
//   //                   );
//   //                 },
//   //               ),
//   //               animation: _ctrl,
//   //               builder: (context, child) =>
//   //                   _buildAnimOfItem(context, child!, index)),
//   //         ),
//   //       ),
//   //       _buildProgress(),
//   //     ],
//   //   )),
//   // ),
//
//   @override
//   Widget build(BuildContext context) {
//     return PageWidget(
//       titleLabel: "邀请海报",
//       body: Container(
//         width: MediaQuery.of(context).size.width,
//         height: MediaQuery.of(context).size.height,
//         margin: EdgeInsets.only(
//           bottom: MediaQuery.of(context).padding.bottom,
//         ),
//         color: Colors.cyanAccent,
//         child: Stack(
//           children: [
//             Column(
//               children: [
//                 Expanded(
//                   child: LayoutBuilder(
//                     builder:
//                         (BuildContext context, BoxConstraints constraints) {
//                       return PageView.builder(
//                         onPageChanged: (index) => page.value = index + 1,
//                         controller: _ctrl,
//                         itemCount: 2,
//                         itemBuilder: (context, index) {
//                           return [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Stack(
//                                   children: [
//                                     Image.asset(
//                                       "assets/images/card/invite_partners/salesmanPosterBlue.png",
//                                       fit: BoxFit.fitHeight,
//                                       height: constraints.maxHeight,
//                                     ),
//                                     Positioned(
//                                       left: 0,
//                                       right: 0,
//                                       bottom: 0,
//                                       child: Column(
//                                         children: [
//                                           Row(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               Expanded(
//                                                 child: Container(
//                                                   height: 64,
//                                                   child: Row(
//                                                     children: [
//                                                       DSImage.asset(
//                                                         "assets/images/card/invite_partners/salesmanPosterBlue.png",
//                                                         fit: BoxFit.cover,
//                                                         width: 64,
//                                                         height: 64,
//                                                       ),
//                                                       Column(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text(
//                                                             _invitePartnersController
//                                                                     .merchantInfo
//                                                                     .name ??
//                                                                 "名字",
//                                                           ),
//                                                           Text(_invitePartnersController
//                                                                   .merchantInfo
//                                                                   .tagName ??
//                                                               "药材"),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                               QrImage(
//                                                 data: "qrData",
//                                                 version: QrVersions.auto,
//                                                 padding: EdgeInsets.zero,
//                                                 size: 76,
//                                                 gapless: false,
//                                               ),
//                                             ],
//                                           ),
//                                           Text("长按识别二维码, 成为共享合伙人"),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Stack(
//                                   children: [
//                                     Image.asset(
//                                       "assets/images/card/invite_partners/salesmanPosterPurple.png",
//                                       fit: BoxFit.fitHeight,
//                                       height: constraints.maxHeight,
//                                     ),
//                                     Positioned(
//                                       left: 0,
//                                       right: 0,
//                                       bottom: 0,
//                                       child: Column(
//                                         children: [
//                                           Row(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               Expanded(
//                                                 child: Container(
//                                                   height: 64,
//                                                   child: Row(
//                                                     children: [
//                                                       DSImage.asset(
//                                                         "assets/images/card/invite_partners/salesmanPosterBlue.png",
//                                                         fit: BoxFit.cover,
//                                                         width: 64,
//                                                         height: 64,
//                                                       ),
//                                                       Column(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         children: [
//                                                           Text(
//                                                             _invitePartnersController
//                                                                     .merchantInfo
//                                                                     .name ??
//                                                                 "名字",
//                                                           ),
//                                                           Text(_invitePartnersController
//                                                                   .merchantInfo
//                                                                   .tagName ??
//                                                               "药材"),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                               QrImage(
//                                                 data: "qrData",
//                                                 version: QrVersions.auto,
//                                                 padding: EdgeInsets.zero,
//                                                 size: 76,
//                                                 gapless: false,
//                                               ),
//                                             ],
//                                           ),
//                                           Text("长按识别二维码, 成为共享合伙人"),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ][index];
//                         },
//                       );
//                     },
//                   ),
//                 ),
//                 Obx(() {
//                   return Visibility(
//                     visible: _invitePartnersController.isShare,
//                     child: shareView(),
//                   );
//                 }),
//                 Obx(() {
//                   return btnView();
//                 })
//               ],
//             ),
//             Center(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   DSTouchable(
//                     onPress: () {
//                       _ctrl.animateToPage(
//                         0,
//                         duration: Duration(seconds: 1),
//                         curve: Curves.ease,
//                       );
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.all(8.0),
//                       color: Colors.deepOrange,
//                       child: const Icon(
//                         Icons.arrow_back_ios,
//                       ),
//                     ),
//                   ),
//                   DSTouchable(
//                     onPress: () {
//                       _ctrl.animateToPage(
//                         1,
//                         duration: const Duration(seconds: 1),
//                         curve: Curves.ease,
//                       );
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.all(8.0),
//                       color: Colors.deepOrange,
//                       child: const Icon(
//                         Icons.arrow_forward_ios,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//   }
// }
