import 'dart:typed_data';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_settle_365_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/invite_card_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/invite_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_common/w_share_item_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:logger/logger.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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
  /// 分享控制器
  final _shareController = Get.find<ShareController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 邀请名片控制器
  final _inviteCardController = Get.find<InviteCardController>();

  /// 截图key
  GlobalKey repaint = GlobalKey();

  /// 分享参数
  final _shareCallback = ShareCallbackEntity().obs;

  @override
  void initState() {
    super.initState();
    _shareController.getShareParams(
      model: ShareSettle365Entity(
        userId: _userController.userId,
        promoterCode: _userController.userInfo.promoterCode,
      ),
      path: SharePath.mini,
      type: ShareType.settle365,
      callBack: (ShareCallbackEntity result) {
        _shareCallback(result);
      },
    );
  }

  /// 点击事件
  Future<void> click(int index) async {
    final title = "${_userController.userInfo.nickname}邀请您开通智能名片";
    const bg = IndustryConstant.link_365Invite;
    try {
      RenderRepaintBoundary boundary =
          repaint.currentContext!.findRenderObject() as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      if (byteData != null) {
        Uint8List pngBytes = byteData.buffer.asUint8List();

        if (index == 0) {
          if ((_shareCallback.value.webPageUrl ?? "").isEmpty ||
              (_shareCallback.value.userName ?? "").isEmpty) {
            DSToast.show(text: "分享参数未生成,请稍后");
            return;
          }

          /// 会话
          ShareUtil().shareMiniProgram(
            userName: _shareCallback.value.userName!,
            webPageUrl: _shareCallback.value.webPageUrl!,
            title: title,
            image: bg,
          );
        } else if (index == 1) {
          /// 海报
          ShareUtil().shareImage(source: pngBytes, scene: WXScene.SESSION);
        } else if (index == 2) {
          /// 朋友圈
          ShareUtil().shareImage(source: pngBytes, scene: WXScene.TIMELINE);
        } else if (index == 3) {
          Navigator.pop(context);
          Get.toNamed<dynamic>(UserPageKeys.inviteIntelligentCard);
        }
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

  void handleShare() {
    ShareItem.show(
      types: [
        ShareItemTypes.wechat,
        ShareItemTypes.post,
        ShareItemTypes.moments,
        ShareItemTypes.invite,
      ],
      onTapCallBack: (index, type) {
        click(index);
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
          onTap: handleShare,
          child: Icon(
            Icons.ios_share,
            color: DSColors.black,
            size: 20,
          ),
        )
      ],
      body: GestureDetector(
        onTap: handleShare,
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          // color: Colors.deepOrange,
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom,
          ),
          alignment: Alignment.center,
          child: SingleChildScrollView(
            child: RepaintBoundary(
              key: repaint,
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
                            // return _inviteCardController.qrUrl.isEmpty
                            return (_shareCallback.value.miniQrcode ?? "")
                                    .isEmpty
                                ? DSTouchable(
                                    onPress: () {
                                      _inviteCardController.getParamsSaves();
                                    },
                                    child: Container(
                                      width: qrWidth,
                                      height: qrWidth,
                                      alignment: Alignment.center,
                                      // color: DSColors.white,
                                      color: context.color_f1f2f5,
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
                                    _shareCallback.value.miniQrcode!,
                                    width: qrWidth,
                                    height: qrWidth,
                                    fit: BoxFit.cover,
                                  );
                          }),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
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
                                      "${_userController.userInfo.nickname} 邀请您开通智能名片",
                                      overflow: TextOverflow.ellipsis,
                                      style: context.t14.bold
                                          .color_27292b(context),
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
      ),
    );
  }
}
