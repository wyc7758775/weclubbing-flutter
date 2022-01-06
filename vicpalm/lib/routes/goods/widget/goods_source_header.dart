import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

///
class GoodsSourceHeader extends SliverPersistentHeaderDelegate {
  /// 最小高度
  final double minHeight;

  /// 最大高度
  final double maxHeight;

  /// 货源商品
  GoodsSourceEntity? goods;

  AliPlayerController? _controller;

  String? _snapshot;

  /// 视频连接
  String? videoUlr;

  ///
  final index = 0.obs;

  ///
  GoodsSourceHeader({
    required this.minHeight,
    required this.maxHeight,
    this.goods,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    if (_controller == null) {
      videoUlr = Commons.getGoodsVideo(goods?.fileJson);

      if ((videoUlr ?? "").isNotEmpty) {
        _controller = AliPlayerController(
          url: videoUlr!,
          autoPlay: true,
          looping: true,
        );
        _snapshot = OssHelper.snapshotVideo(_controller!.url);
        index(1);
      }
    }

    final double opacity = shrinkOffset / (maxHeight - 50) >= 1
        ? 1
        : shrinkOffset / (maxHeight - 50);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value:
          opacity == 1 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: Container(
        height: maxHeight,
        color: Colors.white,
        alignment: Alignment.center,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (shrinkOffset <= maxHeight - 100)
              getSwiper(context, shrinkOffset),
            getNav(context, opacity),
          ],
        ),
      ),
    );
  } // 头部展示

  /// 商品轮播
  Widget getSwiper(BuildContext context, double shrinkOffset) {
    // final String key = Get.parameters["goodsSourceImage"] == null
    //     ? ""
    //     : Get.parameters["goodsSourceImage"]!;

    if (goods == null) {
      // return SizedBox(
      //   width: MediaQuery.of(context).size.width,
      //   height: maxHeight,
      //   child: Image.network(
      //     key,
      //     height: MediaQuery.of(context).size.width,
      //     fit: BoxFit.cover,
      //   ),
      // );
      return Container();
    }

    final List images = Commons.getGoodsImg(goods?.fileJson ?? "");
    final tempList = <int>[];
    for (int i = 0; i < images.length; i++) {
      if (images[i].toString().endsWith("mp4")) {
        tempList.add(i);
      }
    }
    for (final temp in tempList) {
      images.removeAt(temp);
    }
    return Opacity(
      opacity: 1 - shrinkOffset / maxHeight,
      child: Obx(() {
        return Stack(
          children: [
            if (index.value == 0)
              DSSwipe(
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
              ),
            if (index.value == 1)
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
              ),
            if ((videoUlr ?? "").isNotEmpty)
              Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSTouchable(
                        onPress: () {
                          index(1);
                        },
                        child: Container(
                          width: 40,
                          height: 20,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: index.value == 1
                                  ? DSColors.primaryColor
                                  : DSColors.white.withOpacity(0.2)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.play_arrow,
                                color: index.value == 1
                                    ? DSColors.white
                                    : DSColors.black3,
                                size: 9,
                              ),
                              Text(
                                "视频",
                                style: TextStyle(
                                    color: index.value == 1
                                        ? DSColors.white
                                        : DSColors.black3,
                                    fontSize: 10),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      DSTouchable(
                        onPress: () {
                          index(0);
                          _controller?.stop();
                        },
                        child: Container(
                          width: 40,
                          height: 20,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: index.value == 0
                                  ? DSColors.primaryColor
                                  : DSColors.white.withOpacity(0.2)),
                          child: Center(
                            child: Text(
                              "图片",
                              style: TextStyle(
                                  color: index.value == 0
                                      ? DSColors.white
                                      : DSColors.black3,
                                  fontSize: 10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ))
          ],
        );
      }),
    );
  }

  /// 导航
  Widget getNav(BuildContext context, double opacity) {
    return Positioned(
      top: MediaQuery.of(context).padding.top,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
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
          ],
        ),
      ),
    );
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) => true;
}
