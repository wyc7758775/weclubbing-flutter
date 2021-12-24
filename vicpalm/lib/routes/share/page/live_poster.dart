import 'dart:typed_data';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:logger/logger.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';

///
@GetXRouteGetPage(name: SharePageKeys.livePoster)
class LivePoster extends StatefulWidget {
  ///
  const LivePoster({Key? key}) : super(key: key);

  @override
  _LivePosterState createState() => _LivePosterState();
}

class _LivePosterState extends State<LivePoster> {
  final showShare = false.obs;

  /// 截图key
  GlobalKey repaint = GlobalKey();

  late PageController pageController;

  final indicatorIndex = 0.obs;

  final bgPreviews = [
    "assets/images/live/icon_live_poster_bg_blue.png",
    "assets/images/live/icon_live_poster_bg_purple.png"
  ];

  final roomInfo = Get.arguments["data"] as ChatroomInfo;

  final merchantInfo = Get.arguments["merchant"] as MerchantInfo;

  final dataList = <Map<String, dynamic>>[];

  List<Size> sizeList = [];

  List<GlobalKey> keysList = [];

  /// 分享数据
  final ShareCallbackEntity shareData =
      Get.arguments["shareData"] as ShareCallbackEntity;

  @override
  void initState() {
    super.initState();

    pageController = PageController(
      initialPage: 0,
      keepPage: true,
    );

    for (final temp in bgPreviews) {
      loadImage(temp, (String path, ImageInfo info) {
        dataList.add(<String, dynamic>{
          "bg": path,
          "key": GlobalKey(),
          "size":
              Size(info.image.width.toDouble(), info.image.height.toDouble()),
        });

        if (dataList.length == bgPreviews.length) {
          setState(() {});
        }
      });
    }
  }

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

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "邀请海报",
        backgroundColor: DSColors.color_F8,
        body: Stack(
          children: [
            getVisible(),
            Container(
              color: DSColors.color_F8,
              child: Column(
                children: [
                  Expanded(child: getContent()),
                  Obx(() {
                    return Column(
                      children: [
                        const SizedBox(height: 12),
                        if (showShare.value) getShareView(),
                        showShare.value
                            ? DSTouchable(
                                onPress: () {
                                  showShare(false);
                                },
                                child: Container(
                                  padding: EdgeInsets.only(
                                      top: 12,
                                      bottom: 12 +
                                          (MediaQueryData.fromWindow(window)
                                                      .padding
                                                      .bottom ==
                                                  0
                                              ? 12
                                              : MediaQueryData.fromWindow(
                                                      window)
                                                  .padding
                                                  .bottom)),
                                  color: DSColors.white,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "取消",
                                        style: TextStyle(
                                            color: DSColors.black6,
                                            fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ))
                            : DSTouchable(
                                onPress: () {
                                  showShare(true);
                                },
                                child: Container(
                                  padding: EdgeInsets.only(
                                      top: 12,
                                      bottom: 12 +
                                          (MediaQueryData.fromWindow(window)
                                                      .padding
                                                      .bottom ==
                                                  0
                                              ? 12
                                              : MediaQueryData.fromWindow(
                                                      window)
                                                  .padding
                                                  .bottom)),
                                  color: DSColors.white,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "分享",
                                        style: TextStyle(
                                            color: DSColors.primaryColor,
                                            fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ))
                      ],
                    );
                  })
                ],
              ),
            )
          ],
        ));
  }

  Widget getVisible() {
    return Obx(() {
      return RepaintBoundary(
        key: repaint,
        child: IndexedStack(
          children: dataList.map((item) {
            final size = item["size"] as Size;
            final width = MediaQuery.of(context).size.width;
            final height = width * size.height / size.width;

            final imgHead = 74 * width / 430;
            final qrCodeImg = 90 * width / 430;

            final margin = 28 * width / 430;

            final bottom = 15 * height / 760;
            return getShare(
                item, width, height, margin, bottom, imgHead, qrCodeImg);
          }).toList(),
          index: indicatorIndex.value,
        ),
      );
    });
  }

  Widget getContent() {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: pageController,
            itemCount: dataList.length,
            onPageChanged: (index) {
              indicatorIndex(index);
            },
            itemBuilder: (BuildContext context, int index) {
              final item = dataList[index];
              return LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  final size = item["size"] as Size;
                  final height = constraints.maxHeight;
                  final width = height * size.width / size.height;

                  final imgHead = 74 * width / 430;
                  final qrCodeImg = 90 * width / 430;

                  final margin = 28 * width / 430;

                  final bottom = 15 * height / 760;

                  return getShare(
                      item, width, height, margin, bottom, imgHead, qrCodeImg);
                },
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Obx(() {
            return Wrap(
              spacing: 12,
              children: bgPreviews.asMap().keys.map((index) {
                return Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index == indicatorIndex.value
                          ? DSColors.white
                          : DSColors.black6),
                );
              }).toList(),
            );
          }),
        )
      ],
    );
  }

  Widget getShare(
    Map<String, dynamic> item,
    double width,
    double height,
    double margin,
    double bottom,
    double imgHead,
    double qrCodeImg,
  ) {
    return SizedBox(
      width: width,
      height: height,
      child: Center(
        child: Stack(
          children: [
            Image.asset(
              item["bg"].toString(),
              width: width,
              height: height,
              fit: BoxFit.fill,
            ),
            Positioned(
              left: margin,
              right: margin,
              bottom: bottom,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: DSImage.network(
                              merchantInfo.merchant?.headimg ?? "",
                              width: imgHead,
                              height: imgHead,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        merchantInfo.merchant?.name ?? "",
                                        style: TextStyle(
                                            color: DSColors.black3,
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                Obx(() {
                                  return Text(
                                    merchantInfo.merchant?.tagName ?? "",
                                    style: TextStyle(
                                        color: indicatorIndex.value == 0
                                            ? DSColors.primaryColor
                                            : Colors.deepPurple,
                                        fontSize: 10),
                                  );
                                }),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      if ((shareData.miniQrcode ?? "").isNotEmpty)
                        DSImage.network(
                          shareData.miniQrcode ?? "",
                          width: qrCodeImg,
                          height: qrCodeImg,
                        ),
                      Text(
                        "【扫码看直播】",
                        style: TextStyle(color: DSColors.black6, fontSize: 11),
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getShareView() {
    const shareData = [
      {"title": "微信", "icon": "assets/images/share/wfriend@3x.png"},
      {"title": "朋友圈", "icon": "assets/images/share/pengyouquan@3x.png"},
      {"title": "保存海报", "icon": "assets/images/share/share_link@3x.png"},
      {"title": "保存二维码", "icon": "assets/images/share/share_link@3x.png"}
    ];

    return Container(
      color: DSColors.white,
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: DSColors.white,
            ),
            child: Column(
              children: [
                const SizedBox(height: 12),
                Text(
                  "分享",
                  style: TextStyle(color: DSColors.primaryColor, fontSize: 14),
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
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ///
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
        } else if (index == 3) {
          Util.save(url: shareData.miniQrcode ?? "");
        }
      }
    } catch (e) {
      Logger().i(e.toString());
    }
  }
}
