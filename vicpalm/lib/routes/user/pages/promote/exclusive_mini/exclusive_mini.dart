import 'dart:typed_data';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_settle_exclusive_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_common/w_share_item_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:logger/logger.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2022/1/6 10:27
/// 说明: 个人专属小程序
@GetXRouteGetPage(
  name: UserPageKeys.exclusiveMiniPage,
)
class ExclusiveMini extends StatefulWidget {
  /// 个人专属小程序
  const ExclusiveMini({Key? key}) : super(key: key);

  @override
  _ExclusiveMiniState createState() => _ExclusiveMiniState();
}

class _ExclusiveMiniState extends State<ExclusiveMini> {
  /// 分享控制器
  final _shareController = Get.find<ShareController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 分享参数
  final _shareCallback = ShareCallbackEntity().obs;

  /// 截图key
  GlobalKey repaint = GlobalKey();

  @override
  void initState() {
    super.initState();
    _shareController.getShareParams(
      model: ShareSettleExclusiveEntity(
        userId: _userController.userId,
        promoterCode: _userController.userInfo.promoterCode,
      ),
      path: SharePath.mini,
      type: ShareType.settleExclusive,
      callBack: (ShareCallbackEntity result) {
        _shareCallback(result);
      },
    );
  }

  /// 点击事件
  Future<void> click(int index) async {
    final title = "${_userController.userInfo.nickname}邀请开通个人专属小程序";

    const bg = IndustryConstant.link_personalInvite;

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
          Get.toNamed<dynamic>(UserPageKeys.inviteExclusiveMiniPage);
        }
      }
    } catch (e) {
      Logger().i(e.toString());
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
    /// 图宽: 405
    /// 图高: 880
    /// 左宽: 50
    /// 底高: 35
    final width = MediaQuery.of(context).size.width;

    final height = width * 880 / 405;

    final bottom = height * 35 / 880;

    final left = width * 50 / 405;

    final qrWidth = width * 72 / 405;

    return PageWidget(
      titleLabel: "邀请专属小程序",
      action: [
        GestureDetector(
          onTap: handleShare,
          child: const Icon(
            Icons.ios_share,
            color: Colors.black,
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
                      "assets/images/user/promote/inviteExclysive.jpg",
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
                                      // _inviteCardController.getParamsSaves();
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
                                      "${_userController.userInfo.nickname} 邀请开通个人专属小程序",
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
