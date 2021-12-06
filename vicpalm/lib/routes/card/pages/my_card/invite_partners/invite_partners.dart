import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/invite_partners_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/invite_partners/invite_partners_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/invite_partners_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/12/1 20:42
/// 说明: 邀请海报
///
@GetXRouteGetPage(
  name: CardPageKeys.invitePartners,
  binding: InvitePartnersBinding,
)
class InvitePartners extends StatefulWidget {
  /// 邀请海报
  const InvitePartners({Key? key}) : super(key: key);

  @override
  _InvitePartnersState createState() => _InvitePartnersState();
}

class _InvitePartnersState extends State<InvitePartners> {
  /// 控制器
  final _invitePartnersController = Get.find<InvitePartnersController>();

  final page = 0.obs;

  // 页面滑动控制器
  late PageController _ctrl;

  final height = 0.0.obs;

  @override
  void initState() {
    super.initState();

    _ctrl = PageController()..addListener(() {});
  }

  /// item
  Widget itemView({
    String? text,
    Function()? onTap,
  }) {
    return Expanded(
      child: DSTouchable(
        onPress: onTap,
        child: Column(
          children: [
            Image.asset(
              "assets/images/merchant/icon_merchant_call.png",
              width: 35,
              height: 35,
            ),
            SizedBox(
              height: context.wbSize.s8,
            ),
            Text(
              text ?? "",
              style: context.t12,
            ),
          ],
        ),
      ),
    );
  }

  /// 图片item
  Widget imgItemView({
    double maxHeight = 0,
    String? img,
    String? hint = "",
  }) {
    final scale = maxHeight / height.value;

    final qrCodeHeight = maxHeight * 85 / 720;
    final qrCodeTop = maxHeight * 565 / 720;
    final imageWidth = maxHeight * 410 / 720;
    final qrCodeRight = imageWidth * 25 / 410;

    final textTop = maxHeight * 688 / 720;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          children: [
            Image.asset(
              img ?? "",
              fit: BoxFit.fitHeight,
              height: maxHeight,
            ),
            Positioned(
              left: qrCodeRight,
              right: qrCodeRight,
              top: qrCodeTop,
              bottom: 0,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          height: 64 * scale,
                          child: Row(
                            children: [
                              Obx(() {
                                return DSImage.network(
                                  _invitePartnersController
                                          .merchantInfo.bgUrls?[0] ??
                                      "",
                                  fit: BoxFit.cover,
                                  width: 64 * scale,
                                  height: 64 * scale,
                                );
                              }),
                              SizedBox(
                                width: context.wbSize.s8 * scale,
                              ),
                              Flexible(
                                child: Obx(() {
                                  return Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _invitePartnersController
                                                .merchantInfo.name ??
                                            "名字",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14 * scale,
                                        ),
                                      ),
                                      Text(
                                        _invitePartnersController
                                                .merchantInfo.tagName ??
                                            "药材",
                                        style: TextStyle(
                                          fontSize: 12 * scale,
                                        ),
                                      ),
                                    ],
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        width: context.wbSize.s8 * scale,
                      ),
                      QrImage(
                        data: "qrData",
                        version: QrVersions.auto,
                        padding: EdgeInsets.zero,
                        size: qrCodeHeight,
                        gapless: false,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              left: qrCodeRight,
              right: qrCodeRight,
              top: textTop,
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  "长按识别二维码, 成为 $hint",
                  style: TextStyle(
                    fontSize: 13 * scale,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// 分享视图
  Widget shareView() {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: context.color_ffffff,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(context.wbSize.radius8),
          topRight: Radius.circular(context.wbSize.radius8),
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 36,
            alignment: Alignment.center,
            child: Text(
              "分享",
              style: context.t14,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: context.wbSize.s12,
            ),
            child: Row(
              children: [
                itemView(
                  text: "微信",
                  onTap: () {},
                ),
                itemView(text: "朋友圈"),
                itemView(text: "下载"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 按钮
  Widget btnView() {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      color: context.color_ffffff,
      // color: Colors.deepOrangeAccent,
      alignment: Alignment.center,
      child: DSTouchable(
        onPress: () {
          _invitePartnersController.isShare =
              !_invitePartnersController.isShare;
        },
        child: Container(
          height: 48,
          alignment: Alignment.center,
          // color: Colors.blue,
          child: Text(
            _invitePartnersController.isShare ? "取消" : "分享",
            style: context.t16,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const sourceSalesman1 =
        "assets/images/card/invite_partners/salesmanPosterBlue.png";
    const sourceSalesman2 =
        "assets/images/card/invite_partners/salesmanPosterPurple.png";
    const sourceManager1 =
        "assets/images/card/invite_partners/managerPosterYellow.png";
    const sourceManager2 =
        "assets/images/card/invite_partners/managerPosterPink.png";

    final viewList = <Widget>[];
    if (_invitePartnersController.isShowRolesStatus == 3) {
    } else if (_invitePartnersController.isShowRolesStatus == 1) {
    } else {}

    return PageWidget(
      titleLabel: "邀请海报",
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        // padding: EdgeInsets.only(
        //   bottom: MediaQuery.of(context).padding.bottom,
        // ),
        // color: Colors.cyanAccent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (
                  BuildContext context,
                  BoxConstraints constraints,
                ) {
                  if (height.value == 0) {
                    height(constraints.maxHeight);
                  }

                  final scale = constraints.maxHeight / height.value;

                  final qrCodeHeight = constraints.maxHeight * 85 / 720;
                  final qrCodeTop = constraints.maxHeight * 565 / 720;
                  final imageWidth = constraints.maxHeight * 410 / 720;
                  final qrCodeRight = imageWidth * 25 / 410;

                  final textTop = constraints.maxHeight * 688 / 720;

                  return PageView.builder(
                    onPageChanged: (index) {
                      page(index);
                    },
                    controller: _ctrl,
                    itemCount: _invitePartnersController.isShowRolesStatus == 3
                        ? 4
                        : 2,
                    itemBuilder: (context, index) {
                      if (_invitePartnersController.isShowRolesStatus == 3) {
                        return [
                          imgItemView(
                            maxHeight: constraints.maxHeight,
                            img: sourceManager1,
                            hint: "事业合伙人",
                          ),
                          imgItemView(
                            maxHeight: constraints.maxHeight,
                            img: sourceManager2,
                            hint: "事业合伙人",
                          ),
                          imgItemView(
                            maxHeight: constraints.maxHeight,
                            img: sourceSalesman1,
                            hint: "共享合伙人",
                          ),
                          imgItemView(
                            maxHeight: constraints.maxHeight,
                            img: sourceSalesman2,
                            hint: "共享合伙人",
                          ),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //     Stack(
                          //       children: [
                          //         Image.asset(
                          //           "assets/images/card/invite_partners/salesmanPosterBlue.png",
                          //           fit: BoxFit.fitHeight,
                          //           height: constraints.maxHeight,
                          //         ),
                          //         Positioned(
                          //           left: qrCodeRight,
                          //           right: qrCodeRight,
                          //           top: qrCodeTop,
                          //           bottom: 0,
                          //           child: Column(
                          //             children: [
                          //               Row(
                          //                 crossAxisAlignment:
                          //                     CrossAxisAlignment.start,
                          //                 children: [
                          //                   Expanded(
                          //                     child: Container(
                          //                       height: 64 * scale,
                          //                       child: Row(
                          //                         children: [
                          //                           DSImage.network(
                          //                             _invitePartnersController
                          //                                     .merchantInfo
                          //                                     .bgUrls?[0] ??
                          //                                 "",
                          //                             fit: BoxFit.cover,
                          //                             width: 64 * scale,
                          //                             height: 64 * scale,
                          //                           ),
                          //                           SizedBox(
                          //                             width:
                          //                                 context.wbSize.s8 *
                          //                                     scale,
                          //                           ),
                          //                           Flexible(
                          //                             child: Column(
                          //                               mainAxisAlignment:
                          //                                   MainAxisAlignment
                          //                                       .spaceBetween,
                          //                               crossAxisAlignment:
                          //                                   CrossAxisAlignment
                          //                                       .start,
                          //                               children: [
                          //                                 Text(
                          //                                   _invitePartnersController
                          //                                           .merchantInfo
                          //                                           .name ??
                          //                                       "名字",
                          //                                   maxLines: 2,
                          //                                   overflow:
                          //                                       TextOverflow
                          //                                           .ellipsis,
                          //                                   style: TextStyle(
                          //                                     fontSize:
                          //                                         14 * scale,
                          //                                   ),
                          //                                 ),
                          //                                 Text(
                          //                                   _invitePartnersController
                          //                                           .merchantInfo
                          //                                           .tagName ??
                          //                                       "药材",
                          //                                   style: TextStyle(
                          //                                     fontSize:
                          //                                         12 * scale,
                          //                                   ),
                          //                                 ),
                          //                               ],
                          //                             ),
                          //                           ),
                          //                         ],
                          //                       ),
                          //                     ),
                          //                   ),
                          //                   SizedBox(
                          //                     width:
                          //                         context.wbSize.s8 * scale,
                          //                   ),
                          //                   QrImage(
                          //                     data: "qrData",
                          //                     version: QrVersions.auto,
                          //                     padding: EdgeInsets.zero,
                          //                     size: qrCodeHeight,
                          //                     gapless: false,
                          //                   ),
                          //                 ],
                          //               ),
                          //             ],
                          //           ),
                          //         ),
                          //         Positioned(
                          //           left: qrCodeRight,
                          //           right: qrCodeRight,
                          //           top: textTop,
                          //           child: Container(
                          //             alignment: Alignment.center,
                          //             child: Text(
                          //               "长按识别二维码, 成为共享合伙人",
                          //               style: TextStyle(
                          //                 fontSize: 13 * scale,
                          //               ),
                          //             ),
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ],
                          // ),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //     Stack(
                          //       children: [
                          //         Image.asset(
                          //           "assets/images/card/invite_partners/salesmanPosterPurple.png",
                          //           fit: BoxFit.fitHeight,
                          //           height: constraints.maxHeight,
                          //         ),
                          //         Positioned(
                          //           left: 0,
                          //           right: 0,
                          //           bottom: 0,
                          //           child: Column(
                          //             children: [
                          //               Row(
                          //                 crossAxisAlignment:
                          //                     CrossAxisAlignment.start,
                          //                 children: [
                          //                   Expanded(
                          //                     child: Container(
                          //                       height: 64,
                          //                       child: Row(
                          //                         children: [
                          //                           DSImage.asset(
                          //                             "assets/images/card/invite_partners/salesmanPosterBlue.png",
                          //                             fit: BoxFit.cover,
                          //                             width: 64,
                          //                             height: 64,
                          //                           ),
                          //                           Column(
                          //                             mainAxisAlignment:
                          //                                 MainAxisAlignment
                          //                                     .spaceBetween,
                          //                             crossAxisAlignment:
                          //                                 CrossAxisAlignment
                          //                                     .start,
                          //                             children: [
                          //                               Text(
                          //                                 _invitePartnersController
                          //                                         .merchantInfo
                          //                                         .name ??
                          //                                     "名字",
                          //                               ),
                          //                               Text(_invitePartnersController
                          //                                       .merchantInfo
                          //                                       .tagName ??
                          //                                   "药材"),
                          //                             ],
                          //                           ),
                          //                         ],
                          //                       ),
                          //                     ),
                          //                   ),
                          //                   QrImage(
                          //                     data: "qrData",
                          //                     version: QrVersions.auto,
                          //                     padding: EdgeInsets.zero,
                          //                     size: 76,
                          //                     gapless: false,
                          //                   ),
                          //                 ],
                          //               ),
                          //               Text("长按识别二维码, 成为共享合伙人"),
                          //             ],
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ],
                          // ),
                        ][index];
                      } else if (_invitePartnersController.isShowRolesStatus ==
                          1) {
                        return [
                          imgItemView(
                            maxHeight: constraints.maxHeight,
                            img: sourceSalesman1,
                            hint: "共享合伙人",
                          ),
                          imgItemView(
                            maxHeight: constraints.maxHeight,
                            img: sourceSalesman2,
                            hint: "共享合伙人",
                          ),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //     Stack(
                          //       children: [
                          //         Image.asset(
                          //           "assets/images/card/invite_partners/salesmanPosterBlue.png",
                          //           fit: BoxFit.fitHeight,
                          //           height: constraints.maxHeight,
                          //         ),
                          //         Positioned(
                          //           left: qrCodeRight,
                          //           right: qrCodeRight,
                          //           top: qrCodeTop,
                          //           bottom: 0,
                          //           child: Column(
                          //             children: [
                          //               Row(
                          //                 crossAxisAlignment:
                          //                     CrossAxisAlignment.start,
                          //                 children: [
                          //                   Expanded(
                          //                     child: Container(
                          //                       height: 64 * scale,
                          //                       child: Row(
                          //                         children: [
                          //                           DSImage.network(
                          //                             _invitePartnersController
                          //                                     .merchantInfo
                          //                                     .bgUrls?[0] ??
                          //                                 "",
                          //                             fit: BoxFit.cover,
                          //                             width: 64 * scale,
                          //                             height: 64 * scale,
                          //                           ),
                          //                           SizedBox(
                          //                             width:
                          //                                 context.wbSize.s8 *
                          //                                     scale,
                          //                           ),
                          //                           Flexible(
                          //                             child: Column(
                          //                               mainAxisAlignment:
                          //                                   MainAxisAlignment
                          //                                       .spaceBetween,
                          //                               crossAxisAlignment:
                          //                                   CrossAxisAlignment
                          //                                       .start,
                          //                               children: [
                          //                                 Text(
                          //                                   _invitePartnersController
                          //                                           .merchantInfo
                          //                                           .name ??
                          //                                       "名字",
                          //                                   maxLines: 2,
                          //                                   overflow:
                          //                                       TextOverflow
                          //                                           .ellipsis,
                          //                                   style: TextStyle(
                          //                                     fontSize:
                          //                                         14 * scale,
                          //                                   ),
                          //                                 ),
                          //                                 Text(
                          //                                   _invitePartnersController
                          //                                           .merchantInfo
                          //                                           .tagName ??
                          //                                       "药材",
                          //                                   style: TextStyle(
                          //                                     fontSize:
                          //                                         12 * scale,
                          //                                   ),
                          //                                 ),
                          //                               ],
                          //                             ),
                          //                           ),
                          //                         ],
                          //                       ),
                          //                     ),
                          //                   ),
                          //                   SizedBox(
                          //                     width:
                          //                         context.wbSize.s8 * scale,
                          //                   ),
                          //                   QrImage(
                          //                     data: "qrData",
                          //                     version: QrVersions.auto,
                          //                     padding: EdgeInsets.zero,
                          //                     size: qrCodeHeight,
                          //                     gapless: false,
                          //                   ),
                          //                 ],
                          //               ),
                          //             ],
                          //           ),
                          //         ),
                          //         Positioned(
                          //           left: qrCodeRight,
                          //           right: qrCodeRight,
                          //           top: textTop,
                          //           child: Container(
                          //             alignment: Alignment.center,
                          //             child: Text(
                          //               "长按识别二维码, 成为共享合伙人",
                          //               style: TextStyle(
                          //                 fontSize: 13 * scale,
                          //               ),
                          //             ),
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ],
                          // ),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //     Stack(
                          //       children: [
                          //         Image.asset(
                          //           "assets/images/card/invite_partners/salesmanPosterPurple.png",
                          //           fit: BoxFit.fitHeight,
                          //           height: constraints.maxHeight,
                          //         ),
                          //         Positioned(
                          //           left: 0,
                          //           right: 0,
                          //           bottom: 0,
                          //           child: Column(
                          //             children: [
                          //               Row(
                          //                 crossAxisAlignment:
                          //                     CrossAxisAlignment.start,
                          //                 children: [
                          //                   Expanded(
                          //                     child: Container(
                          //                       height: 64,
                          //                       child: Row(
                          //                         children: [
                          //                           DSImage.asset(
                          //                             "assets/images/card/invite_partners/salesmanPosterBlue.png",
                          //                             fit: BoxFit.cover,
                          //                             width: 64,
                          //                             height: 64,
                          //                           ),
                          //                           Column(
                          //                             mainAxisAlignment:
                          //                                 MainAxisAlignment
                          //                                     .spaceBetween,
                          //                             crossAxisAlignment:
                          //                                 CrossAxisAlignment
                          //                                     .start,
                          //                             children: [
                          //                               Text(
                          //                                 _invitePartnersController
                          //                                         .merchantInfo
                          //                                         .name ??
                          //                                     "名字",
                          //                               ),
                          //                               Text(_invitePartnersController
                          //                                       .merchantInfo
                          //                                       .tagName ??
                          //                                   "药材"),
                          //                             ],
                          //                           ),
                          //                         ],
                          //                       ),
                          //                     ),
                          //                   ),
                          //                   QrImage(
                          //                     data: "qrData",
                          //                     version: QrVersions.auto,
                          //                     padding: EdgeInsets.zero,
                          //                     size: 76,
                          //                     gapless: false,
                          //                   ),
                          //                 ],
                          //               ),
                          //               Text("长按识别二维码, 成为共享合伙人"),
                          //             ],
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ],
                          // ),
                        ][index];
                      } else {
                        return [
                          imgItemView(
                            maxHeight: constraints.maxHeight,
                            img: sourceManager1,
                            hint: "事业合伙人",
                          ),
                          imgItemView(
                            maxHeight: constraints.maxHeight,
                            img: sourceManager2,
                            hint: "事业合伙人",
                          ),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //     Stack(
                          //       children: [
                          //         Image.asset(
                          //           "assets/images/card/invite_partners/salesmanPosterBlue.png",
                          //           fit: BoxFit.fitHeight,
                          //           height: constraints.maxHeight,
                          //         ),
                          //         Positioned(
                          //           left: qrCodeRight,
                          //           right: qrCodeRight,
                          //           top: qrCodeTop,
                          //           bottom: 0,
                          //           child: Column(
                          //             children: [
                          //               Row(
                          //                 crossAxisAlignment:
                          //                     CrossAxisAlignment.start,
                          //                 children: [
                          //                   Expanded(
                          //                     child: Container(
                          //                       height: 64 * scale,
                          //                       child: Row(
                          //                         children: [
                          //                           DSImage.network(
                          //                             _invitePartnersController
                          //                                     .merchantInfo
                          //                                     .bgUrls?[0] ??
                          //                                 "",
                          //                             fit: BoxFit.cover,
                          //                             width: 64 * scale,
                          //                             height: 64 * scale,
                          //                           ),
                          //                           SizedBox(
                          //                             width:
                          //                                 context.wbSize.s8 *
                          //                                     scale,
                          //                           ),
                          //                           Flexible(
                          //                             child: Column(
                          //                               mainAxisAlignment:
                          //                                   MainAxisAlignment
                          //                                       .spaceBetween,
                          //                               crossAxisAlignment:
                          //                                   CrossAxisAlignment
                          //                                       .start,
                          //                               children: [
                          //                                 Text(
                          //                                   _invitePartnersController
                          //                                           .merchantInfo
                          //                                           .name ??
                          //                                       "名字",
                          //                                   maxLines: 2,
                          //                                   overflow:
                          //                                       TextOverflow
                          //                                           .ellipsis,
                          //                                   style: TextStyle(
                          //                                     fontSize:
                          //                                         14 * scale,
                          //                                   ),
                          //                                 ),
                          //                                 Text(
                          //                                   _invitePartnersController
                          //                                           .merchantInfo
                          //                                           .tagName ??
                          //                                       "药材",
                          //                                   style: TextStyle(
                          //                                     fontSize:
                          //                                         12 * scale,
                          //                                   ),
                          //                                 ),
                          //                               ],
                          //                             ),
                          //                           ),
                          //                         ],
                          //                       ),
                          //                     ),
                          //                   ),
                          //                   SizedBox(
                          //                     width:
                          //                         context.wbSize.s8 * scale,
                          //                   ),
                          //                   QrImage(
                          //                     data: "qrData",
                          //                     version: QrVersions.auto,
                          //                     padding: EdgeInsets.zero,
                          //                     size: qrCodeHeight,
                          //                     gapless: false,
                          //                   ),
                          //                 ],
                          //               ),
                          //             ],
                          //           ),
                          //         ),
                          //         Positioned(
                          //           left: qrCodeRight,
                          //           right: qrCodeRight,
                          //           top: textTop,
                          //           child: Container(
                          //             alignment: Alignment.center,
                          //             child: Text(
                          //               "长按识别二维码, 成为共享合伙人",
                          //               style: TextStyle(
                          //                 fontSize: 13 * scale,
                          //               ),
                          //             ),
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ],
                          // ),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //     Stack(
                          //       children: [
                          //         Image.asset(
                          //           "assets/images/card/invite_partners/salesmanPosterPurple.png",
                          //           fit: BoxFit.fitHeight,
                          //           height: constraints.maxHeight,
                          //         ),
                          //         Positioned(
                          //           left: 0,
                          //           right: 0,
                          //           bottom: 0,
                          //           child: Column(
                          //             children: [
                          //               Row(
                          //                 crossAxisAlignment:
                          //                     CrossAxisAlignment.start,
                          //                 children: [
                          //                   Expanded(
                          //                     child: Container(
                          //                       height: 64,
                          //                       child: Row(
                          //                         children: [
                          //                           DSImage.asset(
                          //                             "assets/images/card/invite_partners/salesmanPosterBlue.png",
                          //                             fit: BoxFit.cover,
                          //                             width: 64,
                          //                             height: 64,
                          //                           ),
                          //                           Column(
                          //                             mainAxisAlignment:
                          //                                 MainAxisAlignment
                          //                                     .spaceBetween,
                          //                             crossAxisAlignment:
                          //                                 CrossAxisAlignment
                          //                                     .start,
                          //                             children: [
                          //                               Text(
                          //                                 _invitePartnersController
                          //                                         .merchantInfo
                          //                                         .name ??
                          //                                     "名字",
                          //                               ),
                          //                               Text(_invitePartnersController
                          //                                       .merchantInfo
                          //                                       .tagName ??
                          //                                   "药材"),
                          //                             ],
                          //                           ),
                          //                         ],
                          //                       ),
                          //                     ),
                          //                   ),
                          //                   QrImage(
                          //                     data: "qrData",
                          //                     version: QrVersions.auto,
                          //                     padding: EdgeInsets.zero,
                          //                     size: 76,
                          //                     gapless: false,
                          //                   ),
                          //                 ],
                          //               ),
                          //               Text("长按识别二维码, 成为共享合伙人"),
                          //             ],
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ],
                          // ),
                        ][index];
                      }
                      return Container();
                    },
                  );
                },
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 30,
              // color: Colors.deepOrangeAccent,
              alignment: Alignment.center,
              child: Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                      _invitePartnersController.isShowRolesStatus == 3 ? 4 : 2,
                      (index) {
                    return Container(
                      width: 10,
                      height: 10,
                      margin: EdgeInsets.symmetric(
                        horizontal: context.wbSize.s2,
                      ),
                      decoration: BoxDecoration(
                        color: index == page.value ? Colors.blue : Colors.grey,
                        borderRadius: BorderRadius.circular(100),
                      ),
                    );
                  }),
                );
              }),
            ),
            Obx(() {
              return Visibility(
                visible: _invitePartnersController.isShare,
                child: shareView(),
              );
            }),
            SizedBox(
              height: context.wbSize.s10,
            ),
            Obx(() {
              return btnView();
            })
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
