import 'dart:convert';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/pages/location_picker.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/pages/goods_source_square.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

@GetXRouteGetPage(
    name: CompanyPageKeys.merchantNewsDetails, binding: CompanyBinding)

/// 动态详情
class NewsDetails extends StatefulWidget {
  ///
  const NewsDetails({Key? key}) : super(key: key);

  @override
  _NewsDetailsState createState() => _NewsDetailsState();
}

class _NewsDetailsState extends State<NewsDetails> {
  ///
  final controller = Get.find<CompanyController>();

  /// 收藏
  final isLike = false.obs;

  /// 动态详情
  final _newsDetails = CompanyNewsList().obs;

  /// 动态详情
  CompanyNewsList get newsDetails => _newsDetails.value;

  /// 视频播放器
  List<AliPlayerController> aliPlayers = <AliPlayerController>[];

  /// 动态详情
  set newsDetails(CompanyNewsList value) {
    _newsDetails(value);
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      onWillPop: willPop,
      titleLabel: "动态详情",
      backgroundColor: DSColors.white,
      body: DSLoader(
        request: () async {
          final result =
              await controller.getNewsInfoById(id: Get.arguments.toString());

          if (result.id == null) {
            return const DSLoaderEvent.error(message: "找不到此动态");
          } else {
            /// 是否收藏的状态，是用实体的params里的isFavorite字段，小梁说的，前人就是这么做的
            newsDetails = result;
            dynamic params = json.decode(newsDetails.params ?? "");
            String isFavorite = "0";
            if (params["isFavorites"] != null) {
              isFavorite = params["isFavorites"].toString();
            }
            isLike(isFavorite == "1");
            return const DSLoaderEvent.done();
          }
        },
        builder: (BuildContext context) {
          final CompanyInfoMerchant? merchant = newsDetails.merchant;
          final String companyName = merchant?.name ?? "";
          final String companyImage = merchant?.headimg ?? "";

          final _timeNow = DateTime.now();
          final _timeService =
              DateTime.fromMillisecondsSinceEpoch(newsDetails.createdTime ?? 0)
                  .toLocal();
          final difference = _timeNow.difference(_timeService);

          String _time = "";
          if (difference.inDays == 0) {
            _time = _timeService.format(format: "HH:mm");
          } else if (difference.inDays == 1) {
            _time = "昨天${_timeService.format(format: "HH:mm")}";
          } else if (difference.inDays == 2) {
            _time = "前天${_timeService.format(format: "HH:mm")}";
          } else if (difference.inDays > 2) {
            if (_timeNow.year != _timeService.year) {
              _time = _timeService.format(format: "yyyy年MM月dd日HH:mm");
            } else {
              _time = _timeService.format(format: "MM月dd日HH:mm");
            }
          }

          /// 图片
          final List<String> fileUrls = [];
          final List<Map> fileList = [];

          String introduce = "";

          if (newsDetails.json != null) {
            final List jsonDataArr =
                json.decode(newsDetails.json ?? "") as List;
            if (jsonDataArr.isNotEmpty) {
              for (int i = 0; i < jsonDataArr.length; i++) {
                final Map map = jsonDataArr[i] as Map;
                if (map["type"].toString() == "image" &&
                    (map["value"].toString().endsWith(".jpg") ||
                        map["value"].toString().endsWith(".bmp") ||
                        map["value"].toString().endsWith(".jpeg") ||
                        map["value"].toString().endsWith(".png"))) {
                  map["isImage"] = true;
                  fileUrls.add(map["value"].toString());
                  fileList.add(map);
                } else if (map["type"].toString() == "video" ||
                    (map["type"].toString() == "image" &&
                        (map["value"].toString().endsWith(".mp4") ||
                            map["value"].toString().endsWith(".3gp") ||
                            map["value"].toString().endsWith(".avi") ||
                            map["value"].toString().endsWith(".mpeg") ||
                            map["value"].toString().endsWith(".mov") ||
                            map["value"].toString().endsWith(".m4v") ||
                            map["value"].toString().endsWith(".flv") ||
                            map["value"].toString().endsWith(".mp3")))) {
                  map["isImage"] = false;
                  map["isVideo"] = true;
                  fileUrls.add(map["value"].toString());
                  fileList.add(map);
                } else if (map["type"] == "link") {
                  fileUrls.add(map["image"].toString());
                  if (map["is3D"] != null && map["is3D"] as bool) {
                    fileList.add(<String, dynamic>{
                      "isImage": false,
                      "type": "3DImg",
                      "value": map["image"].toString()
                    });
                  } else {
                    fileList.add(<String, dynamic>{
                      "isImage": false,
                      "type": "link",
                      "value": map["image"].toString()
                    });
                  }
                } else if (map["type"] == "web" &&
                    map["value"] != null &&
                    (map["value"] as Map)["value"] != null &&
                    (map["value"] as Map)["image"] != null) {
                  fileList.add(<String, dynamic>{
                    "isImage": false,
                    "type": "3DImg",
                    "value": (map["value"] as Map)["image"].toString()
                  });
                  fileUrls.add((map["value"] as Map)["image"].toString());
                } else if (map["type"] == "text") {
                  introduce = map["value"].toString();
                }
              }
            }
          }
          return Container(
            decoration: BoxDecoration(
                border: Border(
                    top: BorderSide(width: 0.5, color: DSColors.borderColor))),
            padding: const EdgeInsets.only(top: 12),
            child: Column(
              children: [
                Container(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  DSTouchable(
                                    onPress: () {
                                      Get.toNamed<dynamic>(
                                        CompanyPageKeys.companyDetailsPage,
                                        arguments:
                                            newsDetails.merchant?.code ?? "",
                                      );
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        companyImage,
                                        width: 40,
                                        height: 40,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          companyName,
                                          style: TextStyle(
                                              fontSize: 15,
                                              color: DSColors.black3,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        Text(
                                          _time,
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: DSColors.black6),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                introduce,
                                style: TextStyle(
                                    color: DSColors.black3, fontSize: 14),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Column(
                                children: fileList.map((map) {
                                  if (map["type"].toString() == "image" &&
                                      (map["value"]
                                              .toString()
                                              .endsWith(".jpg") ||
                                          map["value"]
                                              .toString()
                                              .endsWith(".bmp") ||
                                          map["value"]
                                              .toString()
                                              .endsWith(".jpeg") ||
                                          map["value"]
                                              .toString()
                                              .endsWith(".png"))) {
                                    return Image.network(
                                      map["value"].toString(),
                                      fit: BoxFit.cover,
                                    );
                                  } else if (map["type"].toString() ==
                                          "video" ||
                                      (map["type"].toString() == "image" &&
                                          (map["value"]
                                                  .toString()
                                                  .endsWith(".mp4") ||
                                              map["value"]
                                                  .toString()
                                                  .endsWith(".3gp") ||
                                              map["value"]
                                                  .toString()
                                                  .endsWith(".avi") ||
                                              map["value"]
                                                  .toString()
                                                  .endsWith(".mpeg") ||
                                              map["value"]
                                                  .toString()
                                                  .endsWith(".mov") ||
                                              map["value"]
                                                  .toString()
                                                  .endsWith(".m4v") ||
                                              map["value"]
                                                  .toString()
                                                  .endsWith(".flv") ||
                                              map["value"]
                                                  .toString()
                                                  .endsWith(".mp3")))) {
                                    AliPlayerController _controller =
                                        AliPlayerController(
                                      url: map["value"].toString(),
                                      autoPlay: true,
                                      looping: true,
                                    );
                                    aliPlayers.add(_controller);
                                    String _snapshot = OssHelper.snapshotVideo(
                                        _controller.url);
                                    return SizedBox(
                                      width: MediaQuery.of(context).size.width -
                                          24,
                                      child: AliPlayer(
                                        controller: _controller,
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
                                    );
                                  } else {
                                    return Container();
                                  }
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 12,
                          color: DSColors.color_F8,
                        ),
                        getGoods(),
                      ],
                    ),
                  ),
                ),
                Container(
                    padding: EdgeInsets.only(
                        top: 12,
                        bottom: 12 +
                            (MediaQueryData.fromWindow(window).padding.bottom ==
                                    0
                                ? 12
                                : MediaQueryData.fromWindow(window)
                                    .padding
                                    .bottom)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        DSTouchable(
                            onPress: collection,
                            child: Obx(() {
                              return Column(
                                children: [
                                  isLike.value
                                      ? DSImage.asset(
                                          "assets/images/icon_collect_p.png",
                                          width: 20,
                                        )
                                      : DSImage.asset(
                                          "assets/images/icon_collect.png",
                                          width: 20,
                                        ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "收藏",
                                    style: TextStyle(
                                        color: isLike.value
                                            ? DSColors.color_FF6300
                                            : DSColors.black6,
                                        fontSize: 12),
                                  )
                                ],
                              );
                            })),
                        DSTouchable(
                            onPress: share,
                            child: Column(
                              children: [
                                DSIcon(
                                  icon: Iconfont.iconShareBack,
                                  color: DSColors.black6,
                                  size: 20,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  " 分享",
                                  style: TextStyle(
                                      color: DSColors.black6, fontSize: 12),
                                ),
                              ],
                            )),
                        if ((newsDetails.eventList ?? []).isNotEmpty)
                          DSTouchable(
                              onPress: () {
                                Get.toNamed<dynamic>(
                                    GoodsPageKeys.shoppingCartPage);
                              },
                              child: Stack(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(top: 8),
                                    height: 40,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24),
                                    decoration: BoxDecoration(
                                      color: DSColors.primaryColor,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.shopping_cart_outlined,
                                          size: 20,
                                          color: DSColors.white,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          "购物车",
                                          style: TextStyle(
                                              color: DSColors.white,
                                              fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Positioned(
                                    left: 20,
                                    child: DSBadge(
                                      content:
                                          Get.find<ShoppingCartController>()
                                              .count,
                                    ),
                                  ),
                                ],
                              ))
                      ],
                    ))
              ],
            ),
          );
        },
      ),
    );
  }

  /// 收藏
  void collection() {
    controller
        .collectionNews(newId: newsDetails.id ?? "", collection: !isLike.value)
        .then((value) async {
      if (value) {
        if (!isLike.value) {
          DSToast.show(text: "已收藏");
        } else {
          DSToast.show(text: "已取消收藏");
        }

        isLike(!isLike.value);

        final value = await Get.find<CompanyController>()
            .getNewsInfoById(id: newsDetails.id ?? "");

        newsDetails = value;

        setState(() {});
      } else {
        DSToast.show(text: "操作失败，请稍后再试");
      }
    });
  }

  Widget getGoods() {
    if ((newsDetails.eventList ?? []).isEmpty) {
      return Container();
    }
    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "商品",
            style: TextStyle(color: DSColors.black3, fontSize: 16),
          ),
          const SizedBox(height: 12),
          DSWaterfallFlow.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: (newsDetails.eventList ?? []).length,
            gridDelegate:
                const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
            ),
            itemBuilder: (BuildContext context, int index) {
              final _goods = newsDetails.eventList![index];
              final _company = _goods.merchant!;
              final image = Commons.getGoodsPoster(_goods.fileJson.toString());
              return DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                      parameters: {"code": _goods.code ?? ""});
                },
                child: VideoGoodsView(
                  // id: _goods.id,
                  companyName: _company.name ?? "",
                  goodsName: _goods.title,
                  companyImage: (_company.bgUrls ?? []).isNotEmpty
                      ? _company.bgUrls![0]
                      : "",
                  price: _goods.minPriceYuan,
                  goodsImage: image,
                  goodsProductType: _goods.product?.typeCode ?? "",
                  logistics: _goods.addressType,
                  typeCode: _goods.typeCode,
                  goodsLine: 1,
                ),
              );
            },
          )
        ],
      ),
    );
  }

  /// 分享
  void share() {
    if (Get.find<UserController>().userInfo.id == null) {
      Get.toNamed<dynamic>(SignPageKeys.signIn);
      return;
    }
    Share.shareNews(news: newsDetails);
  }

  /// 联系
  void contact() {}

  /// 返回
  Future<void> willPop() async {
    Get.back<dynamic>(result: isLike.value);
  }

  @override
  void dispose() {
    for (final temp in aliPlayers) {
      temp.stop();
      temp.dispose();
    }

    super.dispose();
  }
}
