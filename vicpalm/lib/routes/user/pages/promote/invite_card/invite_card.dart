import 'dart:typed_data';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/invite_card_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/invite_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:logger/logger.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/invite_card_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/8/19 15:02
/// 说明: 邀请名片
@GetXRouteGetPage(
  name: UserPageKeys.inviteCardPage,
  binding: InviteCardBinding,
)
class InviteCardPage extends StatefulWidget {
  /// 构造函数
  const InviteCardPage({Key? key}) : super(key: key);

  @override
  _InviteCardPageState createState() => _InviteCardPageState();
}

class _InviteCardPageState extends State<InviteCardPage> {
  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 邀请名片控制器
  final _inviteCardController = Get.find<InviteCardController>();

  /// 截图key
  GlobalKey repaint = GlobalKey();

  /// 配置的分享视图
  final shareList = [
    {
      "text": "微信",
      "icon": CardCommon.wxIcon,
    },
    {
      "text": "海报",
      "icon": CardCommon.pyqIcon,
    },
    {
      "text": "下载",
      "icon": CardCommon.hpIcon,
    },
    {
      "text": "一键邀请",
      "icon": CardCommon.wxIcon,
    },
  ];

  /// 点击事件
  Future<void> click() async {
    try {
      RenderRepaintBoundary boundary =
          repaint.currentContext!.findRenderObject() as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      if (byteData != null) {
        Uint8List pngBytes = byteData.buffer.asUint8List();
        await ImageGallerySaver.saveImage(pngBytes);
        DSToast.show(
          text: '海报已保存到相册',
        );
      }
    } catch (e) {
      Logger().i(e.toString());
    }
  }

  /// 处理点击事件
  void handleTap({int index = 0}) {
    if (index == 3) {
      Navigator.pop(context);
      Get.toNamed<dynamic>(UserPageKeys.inviteIntelligentCard);
    }
  }

  /// 分享视图
  void shareView() {
    showModalBottomSheet<Widget>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      builder: (BuildContext context) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 48,
                  color: Colors.transparent,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        color: Colors.transparent,
                        child: const Icon(
                          Icons.close,
                          color: Colors.transparent,
                        ),
                      ),
                      const Text("分享至"),
                      DSTouchable(
                        onPress: () async {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 48,
                          height: 48,
                          color: Colors.transparent,
                          child: Icon(
                            Icons.close,
                            color: DSColors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // GridView.builder(
                //   shrinkWrap: true,
                //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                //     crossAxisCount: 4,
                //     // crossAxisSpacing: 20,
                //     // mainAxisSpacing: context.wbSize.s12,
                //     // childAspectRatio: 1.5,
                //   ),
                //   itemBuilder: (BuildContext context, int index) {
                //     return DSTouchable(
                //       onPress: () {},
                //       child: Container(
                //         color: Colors.orange,
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           children: [
                //             DSImage.asset(
                //               shareList[index]["icon"] as String,
                //               width: 30,
                //               height: 30,
                //             ),
                //             SizedBox(
                //               height: context.wbSize.s4,
                //             ),
                //             Text(
                //               shareList[index]["text"] as String,
                //               overflow: TextOverflow.ellipsis,
                //               style: context.t14,
                //             ),
                //           ],
                //         ),
                //       ),
                //     );
                //   },
                //   itemCount: shareList.length,
                // ),
                GridView.custom(
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                  ),
                  childrenDelegate: SliverChildBuilderDelegate(
                    (
                      context,
                      index,
                    ) {
                      return DSTouchable(
                        onPress: () {
                          handleTap(index: index);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            DSImage.asset(
                              shareList[index]["icon"] as String,
                              width: 30,
                              height: 30,
                            ),
                            SizedBox(
                              height: context.wbSize.s4,
                            ),
                            Text(
                              shareList[index]["text"] as String,
                              overflow: TextOverflow.ellipsis,
                              style: context.t14,
                            ),
                          ],
                        ),
                      );
                    },
                    childCount: shareList.length,
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final height = width * 2001 / 1125;

    final bottom = height * 35 / 720;

    final left = width * 40 / 410;

    final qrWidth = width * 72 / 410;

    return PageWidget(
      titleLabel: "邀请开通名片",
      action: [
        GestureDetector(
          onTap: () {
            shareView();
          },
          child: Icon(
            Icons.ios_share,
            color: DSColors.black,
            size: 20,
          ),
        )
      ],
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        // color: Colors.deepOrange,
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        alignment: Alignment.center,
        child: RepaintBoundary(
          key: repaint,
          child: SingleChildScrollView(
            child: SizedBox(
              width: width,
              height: height,
              child: Stack(
                // alignment: Alignment.bottomCenter,
                children: [
                  DSImage.asset(
                    "assets/images/user/promote/invite365.png",
                    width: width,
                    height: height,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    left: left,
                    right: left,
                    bottom: bottom,
                    child: Row(
                      children: [
                        Obx(() {
                          return _inviteCardController.qrUrl.isEmpty
                              ? DSTouchable(
                                  onPress: () {
                                    _inviteCardController.getParamsSaves();
                                  },
                                  child: Container(
                                    width: qrWidth,
                                    height: qrWidth,
                                    alignment: Alignment.center,
                                    // color: DSColors.white,
                                    color: context.color_858c96,
                                    child: Text(
                                      "二维码为空",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: DSColors.black,
                                      ),
                                    ),
                                  ),
                                )
                              : DSImage.network(
                                  CardCommon.imgUrlOne,
                                  width: qrWidth,
                                  height: qrWidth,
                                  fit: BoxFit.cover,
                                );
                        }),
                        const SizedBox(
                          width: 8,
                        ),
                        Expanded(
                          child: DSTouchable(
                            onLongPress: () {
                              shareView();
                            },
                            child: Container(
                              height: qrWidth,
                              width: MediaQuery.of(context).size.width,
                              // color: Colors.orange,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Flexible(
                                    child: Text(
                                      "${_userController.userInfo.name} 邀请您开通智能名片",
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: DSColors.black,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "长按识别图中二维码申请名片",
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: DSColors.color_767676,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
