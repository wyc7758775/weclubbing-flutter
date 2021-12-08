import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_header.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

///
class GoodsHeader extends StatefulWidget {
  ///
  const GoodsHeader(
      {Key? key, required this.goodsInfo, required this.maxHeight})
      : super(key: key);

  ///
  final GetGoodsInfoResponseData goodsInfo;

  ///
  final double maxHeight;

  @override
  _GoodsHeaderState createState() => _GoodsHeaderState();
}

class _GoodsHeaderState extends State<GoodsHeader> {
  /// 当前显示哪个？0，图片，1，视频，2，VR
  final showIndex = 0.obs;

  final shrinkOffset = 0.0.obs;

  final opCity = 0.0.obs;

  /// 控制器
  final _goodsController = Get.find<GoodsInfoController>();

  AliPlayerController? _controller;

  String? _snapshot;

  /// 视频连接
  String? videoUlr;

  @override
  void initState() {
    super.initState();

    videoUlr = Commons.getGoodsVideo(widget.goodsInfo.fileJson);

    if ((videoUlr ?? "").isNotEmpty) {
      _controller = AliPlayerController(
        url: videoUlr!,
        autoPlay: true,
        looping: true,
      );
      _snapshot = OssHelper.snapshotVideo(_controller!.url);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return SliverPersistentHeader(
        pinned: true,
        delegate: MerchantHeaderDelegate(
            maxWidget: getSwiper(),
            minWidget: getNav(),
            maxHeight: widget.maxHeight,
            minHeight: MediaQuery.of(context).padding.top + 50,
            changeBack: (value, offset) {
              opCity(value);
            }));
  }

  /// 商品轮播
  Widget getSwiper() {
    return Obx(() {
      final _goods = widget.goodsInfo;

      final List images =
          Commons.checkGoodsImages(Commons.getGoodsImg(_goods.fileJson ?? ""));
      return Opacity(
        opacity: 1 - opCity.value,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            if (showIndex.value == 0)
              DSSwipe(
                autoPlay: false,
                indicatorPosition: Alignment.bottomRight,
                styles: DSSwipeStyles(
                  containerStyles: DSSwipeContainerStyles(
                    height: 650,
                  ),
                  indicatorStyles: DSSwipeIndicatorStyles(
                    width: 4,
                    height: 4,
                  ),
                ),
                children: images.asMap().keys.map((index) {
                  final String url = images[index].toString();
                  return Image.network(
                    url,
                    height: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover,
                    scale: 1 - index / 10,
                  );
                }).toList(),
              )
            else if (showIndex.value == 1)
              Stack(
                alignment: Alignment.center,
                children: [
                  AliPlayer(
                    controller: _controller!,
                    allowFullScreen: false,
                    deviceOrientationsOnEnterFullScreen: const [
                      DeviceOrientation.landscapeLeft,
                      DeviceOrientation.landscapeRight,
                    ],
                    deviceOrientationsAfterFullScreen: const [
                      DeviceOrientation.portraitUp,
                    ],
                    firstFrameImage: _snapshot,
                  ),
                ],
              )
            else if (showIndex.value == 2)
              Container(),
            if ((_goods.product?.orderRealEstateAttach?.coverImg ?? "")
                    .isNotEmpty ||
                (videoUlr ?? "").isNotEmpty)
              Positioned(
                  bottom: 12,
                  child: Obx(() {
                    return Row(
                      children: [
                        if ((_goods.product?.orderRealEstateAttach?.coverImg ??
                                "")
                            .isNotEmpty)
                          DSTouchable(
                            onPress: () {
                              showIndex(2);
                            },
                            child: Container(
                              width: 40,
                              height: 20,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: showIndex.value == 2
                                      ? DSColors.primaryColor
                                      : DSColors.white.withOpacity(0.2)),
                              child: Center(
                                child: Text(
                                  "VR看房",
                                  style: TextStyle(
                                      color: showIndex.value == 2
                                          ? DSColors.white
                                          : DSColors.black3,
                                      fontSize: 10),
                                ),
                              ),
                            ),
                          ),
                        if ((_goods.product?.orderRealEstateAttach?.coverImg ??
                                "")
                            .isNotEmpty)
                          const SizedBox(width: 20),
                        if ((videoUlr ?? "").isNotEmpty)
                          DSTouchable(
                            onPress: () {
                              showIndex(1);
                            },
                            child: Container(
                              width: 40,
                              height: 20,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: showIndex.value == 1
                                      ? DSColors.primaryColor
                                      : DSColors.white.withOpacity(0.2)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.play_arrow,
                                    color: showIndex.value == 1
                                        ? DSColors.white
                                        : DSColors.black3,
                                    size: 9,
                                  ),
                                  Text(
                                    "视频",
                                    style: TextStyle(
                                        color: showIndex.value == 1
                                            ? DSColors.white
                                            : DSColors.black3,
                                        fontSize: 10),
                                  )
                                ],
                              ),
                            ),
                          ),
                        if ((videoUlr ?? "").isNotEmpty)
                          const SizedBox(width: 20),
                        DSTouchable(
                          onPress: () {
                            showIndex(0);
                            _controller?.stop();
                          },
                          child: Container(
                            width: 40,
                            height: 20,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: showIndex.value == 0
                                    ? DSColors.primaryColor
                                    : DSColors.white.withOpacity(0.2)),
                            child: Center(
                              child: Text(
                                "图片",
                                style: TextStyle(
                                    color: showIndex.value == 0
                                        ? DSColors.white
                                        : DSColors.black3,
                                    fontSize: 10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }))
          ],
        ),
      );
      // return Container();
    });
  }

  /// 导航
  Widget getNav() {
    return Container(
      padding:
          EdgeInsets.only(top: MediaQueryData.fromWindow(window).padding.top),
      height: MediaQueryData.fromWindow(window).padding.top + 50,
      child: Obx(() {
        double opacity = opCity.value;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: Container(
                margin: const EdgeInsets.only(left: 12),
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    color: opacity == 1
                        ? DSColors.white
                        : DSColors.black.withOpacity(0.5)),
                child: Icon(
                  Icons.keyboard_arrow_left,
                  size: 30,
                  color: opacity == 1 ? DSColors.black : DSColors.white,
                ),
              ),
            ),
            Row(
              children: [
                DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(GoodsPageKeys.shoppingCartPage);
                  },
                  child: DSBadge(
                    content: Get.find<ShoppingCartController>().count,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(50)),
                          color: opacity == 1
                              ? DSColors.white
                              : DSColors.black.withOpacity(0.5)),
                      child: Center(
                        child: DSIcon(
                          icon: Iconfont.iconShoppingCart,
                          size: 20,
                          color: opacity == 1 ? DSColors.black : DSColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                DSTouchable(
                  onPress: () {
                    if (!Get.find<SignController>().isSignIn) {
                      DSToast.show(text: "请先登录");
                      Get.toNamed<dynamic>(SignPageKeys.signIn);
                    } else {
                      Share.shareGoods(data: widget.goodsInfo);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(left: 10, right: 12),
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(50)),
                        color: opacity == 1
                            ? DSColors.white
                            : DSColors.black.withOpacity(0.5)),
                    child: DSIcon(
                      icon: Iconfont.iconShareBack,
                      size: 20,
                      color: opacity == 1 ? DSColors.black : DSColors.white,
                    ),
                  ),
                ),
              ],
            )
          ],
        );
      }),
    );
  }

  /// 标题栏tabBar
  Widget getTabBar(BuildContext context, double opacity) {
    return Obx(() {
      final List<String> titles = ["商品", "详情"];

      final List<Widget> list = [];

      for (int i = 0; i < titles.length; i++) {
        list.add(DSTouchable(
          onPress: () {
            _goodsController.currentIndex = i;
          },
          child: Column(
            children: [
              Text(
                titles[i],
                style: TextStyle(
                  fontSize: 14,
                  color: _goodsController.currentIndex == i
                      ? DSColors.color_27292B
                      : DSColors.color_858C96,
                ),
              ),
              if (_goodsController.currentIndex == i)
                Container(
                  height: 4,
                  width: 24,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(2)),
                  ),
                )
            ],
          ),
        ));
      }

      return Positioned(
        top: MediaQuery.of(context).padding.top,
        child: Opacity(
          opacity: opacity,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                list[0],
                const SizedBox(
                  width: 24,
                ),
                list[1],
                // const SizedBox(
                //   width: 24,
                // ),
                // list[2],
              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    if (_controller != null) {
      _controller!.dispose();
    }
    super.dispose();
  }
}
