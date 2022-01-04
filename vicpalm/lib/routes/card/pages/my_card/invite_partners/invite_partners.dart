import 'dart:typed_data';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/invite_partners_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/invite_partners/invite_partners_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/invite_partners/invite_partners_request.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_card_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_invite_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:logger/logger.dart';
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

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 分享控制器
  final _shareController = Get.find<ShareController>();

  final page = 0.obs;

  /// 截图key
  GlobalKey repaint = GlobalKey();

  final sourceSalesman1 =
      "assets/images/card/invite_partners/salesmanPosterBlue.png";

  final sourceSalesman2 =
      "assets/images/card/invite_partners/salesmanPosterPurple.png";

  final sourceManager1 =
      "assets/images/card/invite_partners/managerPosterYellow.png";

  final sourceManager2 =
      "assets/images/card/invite_partners/managerPosterPink.png";

  /// 配置的分享视图
  final shareList = [
    {
      "text": "微信",
      "icon": CardCommon.wxIcon,
    },
    {
      "text": "朋友圈",
      "icon": CardCommon.pyqIcon,
    },
    {
      "text": "下载",
      "icon": CardCommon.hpIcon,
    },
  ];

  final defaultList = <Map<String, Object>>[];

  final dataList = <Map<String, dynamic>>[];

  /// role = 0
  var qrDataStr0 = "";

  /// role = 1
  var qrDataStr1 = "";

  @override
  void initState() {
    super.initState();

    _shareController.getShareParams(
      model: ShareInviteEntity(
        role: "0",
        userId: _userController.userId,
        merchantCode: _invitePartnersController.merchantCode,
        clerkCode: _userController.userInfo.code,
      ),
      path: SharePath.mini,
      type: ShareType.invite,
      callBack: (ShareCallbackEntity result) {
        if (result.qrCode != null) {
          qrDataStr0 = result.qrCode!;
          setState(() {});
        }
      },
    );

    _shareController.getShareParams(
      model: ShareInviteEntity(
        role: "1",
        userId: _userController.userId,
        merchantCode: _invitePartnersController.merchantCode,
        clerkCode: _userController.userInfo.code,
      ),
      path: SharePath.mini,
      type: ShareType.invite,
      callBack: (ShareCallbackEntity result) {
        if (result.qrCode != null) {
          qrDataStr1 = result.qrCode!;
          setState(() {});
        }
      },
    );

    if (_invitePartnersController.isShowRolesStatus == 3) {
      defaultList.addAll([
        {
          "img": sourceManager1,
          "hint": "事业合伙人",
          "size": Size.zero,
          "color": const Color(0xFFf9a62d),
          "role": 1,
        },
        {
          "img": sourceManager2,
          "hint": "事业合伙人",
          "size": Size.zero,
          "color": const Color(0xFFFF59A1),
          "role": 1,
        },
        {
          "img": sourceSalesman1,
          "hint": "共享合伙人",
          "size": Size.zero,
          "color": const Color(0xFF2E6DFF),
          "role": 0,
        },
        {
          "img": sourceSalesman2,
          "hint": "共享合伙人",
          "size": Size.zero,
          "color": const Color(0xFF6030D1),
          "role": 0,
        },
      ]);
    } else if (_invitePartnersController.isShowRolesStatus == 1) {
      defaultList.addAll([
        {
          "img": sourceSalesman1,
          "hint": "共享合伙人",
          "size": Size.zero,
          "color": const Color(0xFF2E6DFF),
          "role": 0,
        },
        {
          "img": sourceSalesman2,
          "hint": "共享合伙人",
          "size": Size.zero,
          "color": const Color(0xFF6030D1),
          "role": 0,
        },
      ]);
    } else {
      defaultList.addAll([
        {
          "img": sourceManager1,
          "hint": "事业合伙人",
          "size": Size.zero,
          "color": const Color(0xFFf9a62d),
          "role": 1,
        },
        {
          "img": sourceManager2,
          "hint": "事业合伙人",
          "size": Size.zero,
          "color": const Color(0xFFFF59A1),
          "role": 1,
        },
      ]);
    }

    for (int i = 0; i < defaultList.length; i++) {
      loadImage(
        defaultList[i]["img"].toString(),
        (String path, ImageInfo info) {
          dataList.add(<String, dynamic>{
            "img": path,
            "hint": defaultList[i]["hint"],
            "size": Size(
              info.image.width.toDouble(),
              info.image.height.toDouble(),
            ),
            "color": defaultList[i]["color"],
          });

          if (dataList.length == defaultList.length) {
            setState(() {});
          }
        },
      );
    }
  }

  /// item
  Widget itemView({
    String? text,
    String? icon,
    Function()? onTap,
  }) {
    return Expanded(
      child: DSTouchable(
        onPress: onTap,
        child: Column(
          children: [
            Image.asset(
              icon ?? "assets/images/merchant/icon_merchant_call.png",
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

  /// 获取图片宽高
  void loadImage(String path, Function loadBack) {
    final Image image = Image.asset(path);
    image.image
        .resolve(const ImageConfiguration())
        .addListener(ImageStreamListener(
      (ImageInfo info, bool _) {
        loadBack(path, info);
      },
    ));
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
              children: List.generate(shareList.length, (index) {
                return itemView(
                  text: shareList[index]["text"],
                  icon: shareList[index]["icon"],
                  onTap: () {
                    click(index);
                  },
                );
              }),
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

  /// 隐藏的视图---截图用
  Widget getVisible() {
    return Obx(() {
      return RepaintBoundary(
        key: repaint,
        child: IndexedStack(
          children: dataList.map((item) {
            final size = item["size"] as Size;

            final roles = item["role"] != null ? item["role"] as int : -1;

            final width = MediaQuery.of(context).size.width;
            final height = width * size.height / size.width;

            final imgHead = 74 * width / 430;

            final qrCodeImg = 90 * width / 430;

            final margin = 28 * width / 430;

            final bottomText = 15 * height / 720;

            final bottomQr = 70 * height / 720;

            return getShare(
              item: item,
              width: width,
              height: height,
              margin: margin,
              bottomText: bottomText,
              bottomQr: bottomQr,
              imgHead: imgHead,
              qrCodeImg: qrCodeImg,
              role: roles,
            );
          }).toList(),
          index: page.value,
        ),
      );
    });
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

        if (index == 0) {
          /// 会话
          ShareUtil().shareImage(source: pngBytes);
        } else if (index == 1) {
          /// 朋友圈
          ShareUtil().shareImage(source: pngBytes, scene: WXScene.TIMELINE);
        } else if (index == 2) {
          dynamic result = await ImageGallerySaver.saveImage(pngBytes);

          if (result["isSuccess"] as bool) {
            DSToast.show(
              text: '海报已保存到相册',
            );
          } else {
            DSToast.show(
              text: '保存失败，请检查权限',
            );
          }
        }
      }
    } catch (e) {
      Logger().i(e.toString());
    }
  }

  Widget getShare({
    required Map<String, dynamic> item,
    double width = 0,
    double height = 0,
    double margin = 0,
    double bottomQr = 0,
    double bottomText = 0,
    double imgHead = 0,
    double qrCodeImg = 0,
    double? zoom,
    int? role,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: Center(
        child: Stack(
          children: [
            Image.asset(
              item["img"].toString(),
              width: width,
              height: height,
              fit: BoxFit.fill,
            ),
            Positioned(
              left: margin,
              right: margin,
              bottom: bottomQr,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: imgHead,
                          child: Row(
                            children: [
                              Obx(() {
                                return DSImage.network(
                                  _invitePartnersController
                                          .merchantInfo.bgUrls?[0] ??
                                      "",
                                  fit: BoxFit.cover,
                                  width: imgHead,
                                  height: imgHead,
                                );
                              }),
                              SizedBox(
                                width: context.wbSize.s8,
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
                                          fontSize: 14 * (zoom ?? 1.0),
                                        ),
                                      ),
                                      Text(
                                        _invitePartnersController
                                                .merchantInfo.tagName ??
                                            "标签",
                                        style: TextStyle(
                                          fontSize: 12 * (zoom ?? 1.0),
                                          color: item["color"] as Color,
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
                        width: context.wbSize.s8,
                      ),
                      if (qrDataStr0.isNotEmpty || qrDataStr1.isNotEmpty)
                        QrImage(
                          data: role == 0 ? qrDataStr0 : qrDataStr1,
                          version: QrVersions.auto,
                          padding: EdgeInsets.zero,
                          size: qrCodeImg,
                          gapless: false,
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              left: margin,
              right: margin,
              bottom: bottomText,
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  "长按识别二维码, 成为 ${item["hint"]}",
                  style: TextStyle(
                    fontSize: 13 * (zoom ?? 1.0),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "邀请海报",
      body: Stack(
        children: [
          getVisible(),
          Container(
            color: context.color_grey6,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: PageView.builder(
                    onPageChanged: (index) {
                      page(index);
                    },
                    itemCount: dataList.length,
                    itemBuilder: (context, index) {
                      final item = dataList[index];

                      return LayoutBuilder(
                        builder: (
                          BuildContext context,
                          BoxConstraints constraints,
                        ) {
                          final size = item["size"] as Size;

                          final roles =
                              item["role"] != null ? item["role"] as int : -1;

                          final height = constraints.maxHeight;

                          final width = height * size.width / size.height;

                          final imgHead = 74 * width / 430;

                          final qrCodeImg = 90 * width / 430;

                          final margin = 28 * width / 430;

                          final bottomText = 15 * height / 720;

                          final bottomQr = 70 * height / 720;

                          final zoom =
                              width / MediaQuery.of(context).size.width;

                          return getShare(
                            item: item,
                            width: width,
                            height: height,
                            margin: margin,
                            bottomQr: bottomQr,
                            bottomText: bottomText,
                            imgHead: imgHead,
                            qrCodeImg: qrCodeImg,
                            zoom: zoom,
                            role: roles,
                          );
                        },
                      );
                    },
                  ),
                ),
                if (dataList.isNotEmpty)
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 30,
                    // color: Colors.deepOrangeAccent,
                    alignment: Alignment.center,
                    child: Obx(() {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(dataList.length, (index) {
                          return Container(
                            width: 10,
                            height: 10,
                            margin: EdgeInsets.symmetric(
                              horizontal: context.wbSize.s2,
                            ),
                            decoration: BoxDecoration(
                              color: index == page.value
                                  ? Colors.blue
                                  : Colors.grey,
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
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
