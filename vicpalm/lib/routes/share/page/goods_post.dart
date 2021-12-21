import 'dart:typed_data';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:logger/logger.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'dart:math';

export 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';

/// 商品海报
@GetXRouteGetPage(name: SharePageKeys.goodsPost)
class SharePost extends StatelessWidget {
  ///
  SharePost({Key? key}) : super(key: key);

  // /// 商品code
  // final String? goodsCode;
  // /// 企业code
  // final String? merchantCode;
  // /// 直播code
  // final String? liveCode;
  /// 海报类型
  final int action = Get.arguments["action"] as int;

  /// 分享数据
  final ShareCallbackEntity shareData =
      Get.arguments["shareData"] as ShareCallbackEntity;

  /// 截图key
  GlobalKey repaint = GlobalKey();

  //// 小程序码链接
  final codeImageUrl = "".obs;

  @override
  Widget build(BuildContext context) {
    const shareData = [
      {"title": "微信", "icon": "assets/images/share/wfriend@3x.png"},
      {"title": "朋友圈", "icon": "assets/images/share/pengyouquan@3x.png"},
      {"title": "保存到本地", "icon": "assets/images/share/share_link@3x.png"}
    ];
    return PageWidget(
        showAppBar: false,
        body: DSLoader(
          request: () async {
            /// 在这里获取小程序码 然后赋值给这个变量 codeImageUrl

            return const DSLoaderEvent.done();
          },
          builder: (BuildContext context) {
            return Container(
              padding: EdgeInsets.only(
                  top: 40,
                  bottom: 12 +
                      (MediaQueryData.fromWindow(window).padding.bottom == 0
                          ? 12
                          : MediaQueryData.fromWindow(window).padding.bottom)),
              child: Column(
                children: [
                  Expanded(
                    child: getContent(),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: DSColors.white,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          "分享${action == 0 ? "商品" : action == 1 ? "企业" : "直播"}海报",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: shareData.asMap().keys.map((index) {
                            return DSTouchable(
                                onPress: () {
                                  click(index);
                                },
                                child: Column(
                                  children: [
                                    Image.asset(
                                      shareData[index]["icon"].toString(),
                                      width: 30,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      shareData[index]["title"].toString(),
                                      style: TextStyle(
                                          color: DSColors.black3, fontSize: 12),
                                    ),
                                  ],
                                ));
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  DSTouchable(
                    onPress: () {
                      Get.back<dynamic>();
                    },
                    child: Container(
                      height: 45,
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: DSColors.white),
                      child: Text(
                        "取消",
                        style: TextStyle(color: DSColors.black6, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ));
  }

  ///
  Widget getContent() {
    if (action == 0) {
      return getGoodsContent();
    } else {
      return Container();
    }
  }

  ///
  Widget getGoodsContent() {
    final goods = Get.arguments["data"] as GetGoodsInfoResponseData;

    String priceStr = "";
    String title = goods.title ?? "";
    String image = Commons.getGoodsPoster(goods.fileJson ?? "");

    if ((goods.product?.skus ?? <GetGoodsInfoResponseDataProductSkus>[])
        .isNotEmpty) {
      int minP = goods.product?.skus?[0].price ?? 0;
      int maxP = goods.product?.skus?[0].price ?? 0;
      for (final temp
          in (goods.product?.skus ?? <GetGoodsInfoResponseDataProductSkus>[])) {
        minP = min(minP, temp.price ?? 0);
        maxP = max(maxP, temp.price ?? 0);
      }
      if (minP == maxP) {
        priceStr = "￥${Util.getPriceInFen2yuan(minP.toString())}";
      } else {
        priceStr =
            "￥${Util.getPriceInFen2yuan(minP.toString())}-${Util.getPriceInFen2yuan(maxP.toString())}";
      }
    }

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final padding1 = constraints.maxHeight * 0.08;
        final padding2 = constraints.maxHeight * 0.04;
        final goodsHeight = constraints.maxHeight * 0.525;
        final personalHeight = constraints.maxHeight * 0.235;

        final padding3 = constraints.maxWidth * 0.121212;
        // final padding4 = constraints.maxWidth * 0.04;

        final codeImage = constraints.maxHeight * 0.107;

        final user = Get.find<UserController>().userInfo;
        return Container(
          padding:
              EdgeInsets.symmetric(vertical: padding1, horizontal: padding3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.center,
          child: RepaintBoundary(
            key: repaint,
            child: Stack(
              children: [
                Container(
                  color: DSColors.black9,
                ),
                Container(
                  margin: EdgeInsets.all(padding2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: DSColors.white,
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: goodsHeight,
                        padding: EdgeInsets.only(
                            left: padding2, right: padding2, top: padding2),
                        decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(
                                  color: DSColors.borderColor, width: 0.5)),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              flex: 60,
                              child: AspectRatio(
                                aspectRatio: 1,
                                child: Image.network(
                                  image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Expanded(child: Container()),
                            Expanded(
                                flex: 24,
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            margin:
                                                const EdgeInsets.only(top: 12),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  priceStr,
                                                  style: TextStyle(
                                                      color:
                                                          DSColors.color_FF6300,
                                                      fontSize: 14),
                                                ),
                                                const SizedBox(width: 6),
                                                Text(
                                                  "特惠价",
                                                  style: TextStyle(
                                                      color: DSColors.black6,
                                                      fontSize: 10),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.only(
                                              left: 8,
                                              right: 1,
                                              top: 1,
                                              bottom: 1),
                                          decoration: BoxDecoration(
                                            color: DSColors.color_FF6300,
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Row(
                                            children: [
                                              Text(
                                                "详情扫码",
                                                style: TextStyle(
                                                    color: DSColors.white,
                                                    fontSize: 8),
                                              ),
                                              const SizedBox(width: 6),
                                              Container(
                                                width: 12,
                                                height: 12,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: DSColors.white),
                                                child: Center(
                                                  child: Text(
                                                    "GO",
                                                    style: TextStyle(
                                                        color: DSColors.white,
                                                        fontSize: 8),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                            child: Text(
                                          title,
                                          style: TextStyle(
                                              color: DSColors.black3,
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        )),
                                      ],
                                    ),
                                  ],
                                ))
                          ],
                        ),
                      ),
                      Container(
                        height: personalHeight,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(horizontal: padding2),
                        child: IntrinsicHeight(
                          child: Row(
                            children: [
                              Expanded(
                                  child: Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                      right: BorderSide(
                                          color: DSColors.borderColor,
                                          width: 0.5)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.network(
                                      CardCommon.longImage,
                                      height: 16,
                                      fit: BoxFit.cover,
                                    ),
                                    IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          Image.network(
                                            user.headimg ?? "",
                                            width: 40,
                                            height: 40,
                                            fit: BoxFit.cover,
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        user.nickname ?? "",
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            color: DSColors
                                                                .black3),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Text(
                                                  "分享了一个推荐商品",
                                                  style: TextStyle(
                                                      color: DSColors.black3,
                                                      fontSize: 8),
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              )),
                              const SizedBox(width: 8),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Obx(() {
                                    return DSImage.network(
                                      // codeImageUrl.value,
                                      shareData.miniQrcode ?? "",
                                      width: codeImage,
                                      height: codeImage,
                                    );
                                  }),
                                  const SizedBox(
                                    height: 12,
                                  ),
                                  Text(
                                    "长按图片查看",
                                    style: TextStyle(
                                        color: DSColors.black6, fontSize: 8),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  ///
  Future<void> click(int index) async {
    //TODO 大帝，在这里写分享商品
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
          await ImageGallerySaver.saveImage(pngBytes);
          DSToast.show(
            text: '海报已保存到相册',
          );
        }
      }
    } catch (e) {
      Logger().i(e.toString());
    }
  }
}
