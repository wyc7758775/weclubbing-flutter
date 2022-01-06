import 'dart:typed_data';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_common/w_share_item_common.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:logger/logger.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';
import 'package:flutter/services.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/12/9 14:22
/// 说明: 推广员邀请
@GetXRouteGetPage(
  name: UserPageKeys.promoterInvite,
)
class PromoterInvite extends StatefulWidget {
  /// 推广员邀请
  const PromoterInvite({Key? key}) : super(key: key);

  @override
  _PromoterInviteState createState() => _PromoterInviteState();
}

class _PromoterInviteState extends State<PromoterInvite> {
  /// 分享控制器
  final _shareController = Get.find<ShareController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 邀请码
  final promoterCode = "".obs;

  /// 截图key
  GlobalKey repaint = GlobalKey();

  @override
  void initState() {
    super.initState();

    if (Get.arguments["code"] != null) {
      promoterCode(Get.arguments["code"].toString());
    }
  }

  /// 按钮
  Widget btnView({
    double width = 0,
  }) {
    return Container(
      width: width,
      child: Row(
        children: [
          Expanded(
            child: DSTouchable(
              onPress: () {
                click(-1);
              },
              child: Container(
                height: 40,
                // width: width,
                alignment: Alignment.center,

                decoration: BoxDecoration(
                  color: context.color_ffffff,
                  borderRadius: BorderRadius.circular(context.wbSize.radius8),
                ),
                child: Text(
                  "保存至相册",
                  style: context.t16,
                ),
              ),
            ),
          ),
          SizedBox(
            width: context.wbSize.s12,
          ),
          Expanded(
            child: DSTouchable(
              onPress: () {
                ShareItem.show(
                  types: [
                    ShareItemTypes.wechat,
                    ShareItemTypes.moments,
                  ],
                  onTapCallBack: (index, type) {
                    click(index);
                  },
                );
              },
              child: Container(
                height: 40,
                // width: width,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.color_primary,
                  borderRadius: BorderRadius.circular(context.wbSize.radius8),
                ),
                child: Text(
                  "分享",
                  style: context.t16.color_ffffff(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 点击事件
  Future<void> click(int index) async {
    try {
      RenderRepaintBoundary boundary =
          repaint.currentContext!.findRenderObject() as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      if (byteData != null) {
        Uint8List pngBytes = byteData.buffer.asUint8List();
        if (index == -1) {
          await ImageGallerySaver.saveImage(pngBytes);
          DSToast.show(
            text: '海报已保存到相册',
          );
        } else if (index == 0) {
          /// 微信
          ShareUtil().shareImage(source: pngBytes, scene: WXScene.SESSION);
        } else if (index == 1) {
          /// 朋友圈
          ShareUtil().shareImage(source: pngBytes, scene: WXScene.TIMELINE);
        }
      }
    } catch (e) {
      Logger().i(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * 0.8;
    final distance = MediaQuery.of(context).size.width * 0.6 / 2 -
        MediaQuery.of(context).size.width * 0.1 / 2;
    return PageWidget(
      titleLabel: "推广员邀请",
      action: [
        DSTouchable(
          onPress: () {
            if (promoterCode.value.isNotEmpty) {
              DSToast.show(text: "已复制邀请码");
              Clipboard.setData(ClipboardData(text: promoterCode.value));
            }
          },
          child: const Text("复制邀请码"),
        ),
      ],
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: Colors.transparent,
        child: Column(
          children: [
            RepaintBoundary(
              key: repaint,
              child: Container(
                width: width,
                padding: EdgeInsets.symmetric(
                  vertical: context.wbSize.s24,
                ),
                margin: EdgeInsets.only(
                  top: context.wbSize.s24,
                ),
                decoration: BoxDecoration(
                  color: context.color_ffffff,
                  borderRadius: BorderRadius.circular(context.wbSize.radius8),
                ),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Obx(() {
                          if (_userController.userInfo.code == null) {
                            return Container();
                          }
                          var qrDataStr = IndustryConstant.minCode_promoter +
                              "?" +
                              "user=" +
                              _userController.userInfo.code! +
                              "&code=" +
                              promoterCode.value;

                          return QrImage(
                            data: qrDataStr,
                            version: 4,
                            padding: EdgeInsets.zero,
                            size: MediaQuery.of(context).size.width * 0.6,
                            gapless: false,
                          );
                        }),
                        Positioned(
                          left: distance,
                          top: distance,
                          child: DSImage.asset(
                            CardCommon.logo,
                            width: MediaQuery.of(context).size.width * 0.1,
                            height: MediaQuery.of(context).size.width * 0.1,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: context.wbSize.s10,
                    ),
                    Text(
                      "我的邀请码: ${promoterCode.value}",
                      style: context.t16,
                    ),
                    SizedBox(
                      height: context.wbSize.s10,
                    ),
                    Text(
                      "掌创人生扫一扫成为推广员",
                      style: context.t16,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: context.wbSize.s20,
            ),
            btnView(width: width),
          ],
        ),
      ),
    );
  }
}
