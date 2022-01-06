import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/chat_detail.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/pages/merchant_details.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'merchant_type_image.dart';

/// 底部的类型
enum FooterType {
  ///
  clerk,

  ///
  merchant
}

/// 企业动态
// ignore: must_be_immutable
class CompanyNewsItem extends StatefulWidget {
  ///
  CompanyNewsItem(
      {Key? key,
      required this.dataList,
      required this.index,
      this.helper,
      this.handleTopNews,
      this.handleCancelShow,
      this.footerType = FooterType.merchant})
      : super(key: key);

  /// 底部样式类型
  final FooterType footerType;

  /// 置顶动态 于 名片详情中
  final Function(int)? handleTopNews;

  /// 取消显示在 名片详情中
  final Function(int)? handleCancelShow;

  ///
  List<CompanyNewsList> dataList;

  ///
  int index;

  ///
  final MerchantDetailsHelper? helper;

  @override
  _CompanyNewsItemState createState() => _CompanyNewsItemState();
}

class _CompanyNewsItemState extends State<CompanyNewsItem> {
  late CompanyNewsList news;

  /// 图片横竖
  final isVertical = false.obs;

  String isFavorite = "0";

  @override
  Widget build(BuildContext context) {
    news = widget.dataList[widget.index];
    if (news.action == "clerk" ||
        news.action == "clerkHot" ||
        news.action == "clerkNew") {
      return ClerkNewsItem(news: news);
    } else if (news.action == "live") {
      return widget.helper == null ? LiveNewsItem(news: news) : Container();
    } else if (news.action == "h5" || news.action == "news") {
      return WebNewsItem(news: news);
    } else {
      return Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: DSColors.white,
            ),
            child: Column(
              children: [
                DSTouchable(
                    onPress: () {
                      final params = json.decode(news.params ?? "") as Map;
                      if (params["eventCode"] != null) {
                        Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                            parameters: {
                              "code": params["eventCode"].toString()
                            });
                      } else {
                        Get.toNamed<dynamic>(
                            CompanyPageKeys.merchantNewsDetails,
                            arguments: news.id);
                      }
                    },
                    child: Column(
                      children: [
                        getHeader(),
                        RepaintBoundary(
                          child: getContent(),
                        ),
                        getGoodsItem(),
                      ],
                    )),
                SizedBox(
                  height: widget.footerType == FooterType.merchant ? 41 : 49,
                  child: widget.footerType == FooterType.merchant
                      ? getFoot()
                      : getFootByClerk(),
                  // child: CompanyNewsTool(
                  //   newsInfo: news,
                  //   showLike: false,
                  //   helper: helper,
                  //   onCollectionBack: onCollectionBack,
                  // ),
                ),
              ],
            ),
          ),
          Positioned(
              top: 0,
              right: 0,
              child: MerchantTypeImage(
                merchantType: news.merchant?.merchantType ?? "",
              )),
        ],
      );
    }
  }

  /// 动态头
  Widget getHeader() {
    final _timeNow = DateTime.now();
    final _timeService = DateTime.fromMillisecondsSinceEpoch(
            news.createdTime ?? news.createdTime ?? 0)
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

    final _merchant = news.merchant;
    final _companyName = _merchant?.name ?? "";
    final _companyImage = _merchant?.headimg ?? "";
    String _type = "";
    if ((news.params ?? "").contains("mark")) {
      _type = (json.decode(news.params!) as Map)["mark"].toString();
    } else if (news.typeName != null) {
      _type = news.typeName!;
    }
    Color _typeColor = DSColors.color_D8;
    if (news.action == "merchant") {
      _typeColor = DSColors.primaryColor;
      if (_merchant?.merchantType != null) {
        _typeColor = DSColors.color_7EA4FC;
      }
    }

    Widget tag = MerchantTypeImage(
      merchantType: news.merchant?.merchantType ?? "",
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(
                  CompanyPageKeys.companyDetailsPage,
                  arguments: news.merchant?.code ?? "",
                );
              },
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                child: Image.network(
                  _companyImage,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(left: 6),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Text(
                                  _companyName,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: DSColors.black3,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Opacity(
                                opacity: 0,
                                child: tag,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _time,
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black6),
                        ),
                        const SizedBox(width: 12),
                        if (_type.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 2),
                            constraints: const BoxConstraints(
                              minWidth: 50,
                            ),
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(20)),
                              border: Border.all(color: _typeColor),
                            ),
                            child: Center(
                              child: Text(
                                _type,
                                style:
                                    TextStyle(fontSize: 10, color: _typeColor),
                              ),
                            ),
                          )
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 动态内容
  Widget getContent() {
    /// 图片
    final List<String> fileUrls = [];
    final List<Map> fileList = [];
    String introduce = "";
    if (news.json != null) {
      news.json = news.json!.replaceAll("\t", "");
      final List jsonDataArr = json.decode(news.json ?? "") as List;
      if (jsonDataArr.isNotEmpty) {
        for (int i = 0; i < jsonDataArr.length; i++) {
          final Map map = jsonDataArr[i] as Map;
          if (map["type"].toString() == "image" &&
              (map["value"].toString().endsWith(".jpg") ||
                  map["value"].toString().endsWith(".bmp") ||
                  map["value"].toString().endsWith(".jpeg") ||
                  map["value"].toString().endsWith(".png") ||
                  map["value"].toString().endsWith(".JPG") ||
                  map["value"].toString().endsWith(".BMP") ||
                  map["value"].toString().endsWith(".JPEG") ||
                  map["value"].toString().endsWith(".PNG") ||
                  map["value"].toString().endsWith(".gif") ||
                  map["value"].toString().endsWith(".GIF"))) {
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
            map["isVideo"] = true;
            fileUrls.add(map["value"].toString());
            fileList.add(map);
          } else if (map["type"] == "link") {
            fileUrls.add(map["image"].toString());
            if (map["is3D"] != null && map["is3D"] == "true") {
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
            introduce = (map["value"] ?? "").toString();
            news.introduce = introduce;
          }
        }
      }
    }

    if (fileList.length == 1) {
      String image;
      if (fileList[0]["isVideo"] != null) {
        if (fileList[0]["image"] != null) {
          image = fileList[0]["image"].toString();
        } else {
          /// 取第一帧的图片作为封面
          image = fileList[0]["value"].toString() +
              '?x-oss-process=video/snapshot,t_' +
              "1000" +
              ',f_jpg,ar_auto';
        }
      } else {
        image = fileList[0]["value"].toString();
      }
      loadImage(image, (ImageInfo value) {
        if (value.image.width > value.image.height) {
          isVertical(false);
        } else {
          isVertical(true);
        }
      });
    }

    if (fileList.isNotEmpty) {
      news.poster = fileList[0]["image"].toString();
    }

    return Column(
      children: [
        if (introduce.isNotEmpty)
          Row(
            children: [
              Expanded(
                child: Text(
                  introduce,
                  style: TextStyle(fontSize: 15, color: DSColors.black3),
                ),
              ),
            ],
          ),
        if (fileUrls.isNotEmpty && introduce.isNotEmpty)
          const SizedBox(height: 8),
        if (fileUrls.length == 1)
          Obx(() {
            String image;
            if (fileList[0]["isVideo"] != null) {
              if (fileList[0]["image"] != null) {
                image = fileList[0]["image"].toString();
              } else {
                /// 取第一帧的图片作为封面
                image = fileList[0]["value"].toString() +
                    '?x-oss-process=video/snapshot,t_' +
                    "1000" +
                    ',f_jpg,ar_auto';
              }
            } else {
              image = fileList[0]["value"].toString();
            }
            return Row(
              children: [
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          image,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      if (fileList[0]["isVideo"] != null)
                        Center(
                          child: Icon(
                            Icons.play_circle_outline,
                            size: 30,
                            color: DSColors.white,
                          ),
                        )
                    ],
                  ),
                ),
                isVertical.value
                    ? Expanded(
                        child: Container(),
                      )
                    : Container()
              ],
            );
          })
        else if (fileList.length > 1)
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              double cell = (constraints.maxWidth -
                      ((fileList.length == 2 ? 2 : 3) - 1) * 4) /
                  (fileList.length == 2 ? 2 : 3);
              return Wrap(
                spacing: 4,
                runSpacing: 4,
                children: fileList.map((item) {
                  String image;
                  if (item["isVideo"] != null) {
                    if (item["image"] != null) {
                      image = item["image"].toString();
                    } else {
                      /// 取第一帧的图片作为封面
                      image = item["value"].toString() +
                          '?x-oss-process=video/snapshot,t_' +
                          "1000" +
                          ',f_jpg,ar_auto';
                    }
                  } else {
                    image = item["value"].toString();
                  }

                  return SizedBox(
                    width: cell,
                    height: cell,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.network(
                            image,
                            width: cell,
                            height: cell,
                            fit: BoxFit.cover,
                          ),
                        ),
                        if (item["isVideo"] != null)
                          Center(
                            child: Icon(
                              Icons.play_circle_outline,
                              size: 30,
                              color: DSColors.white,
                            ),
                          )
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          )
      ],
    );
  }

  /// 商品
  Widget getGoodsItem() {
    final params = json.decode(news.params ?? "") as Map;

    if ((news.eventList ?? []).isNotEmpty) {
      final item = news.eventList![0];
      String images = "";
      String title = item.title ?? "";
      String minPrice = item.minPriceYuan ?? "";
      try {
        images = Commons.getGoodsImg(item.fileJson)[0].toString();
      } catch (e) {
        // ignore: avoid_print
        print(e);
      }
      return DSTouchable(
        onPress: () {
          Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
              parameters: {"code": item.code ?? ""});
        },
        child: Container(
          margin: const EdgeInsets.only(top: 12),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: DSColors.color_F8),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  images,
                  width: 64,
                  height: 64,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black3),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    TagTypeGoods(
                        goodsPay: item.typeCode,
                        addressType: item.addressType,
                        typeCode: item.product?.typeCode),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          "￥",
                          style: TextStyle(
                              fontSize: 10, color: DSColors.color_FFB74D),
                        ),
                        Text(
                          minPrice,
                          style: TextStyle(
                              fontSize: 14, color: DSColors.color_FFB74D),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      if (params["eventCode"] != null) {
        return Container(
          padding: const EdgeInsets.only(top: 24, bottom: 12),
          decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: context.color_grey5))),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "￥",
                          style: context.t12
                              .color_red(context)
                              .copyWith(fontSize: 10),
                        ),
                        Text(
                          Util.getPriceInFen2yuan(
                              (params["price"] ?? "0").toString()),
                          style: context.t14.color_red(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 10,
                          color: context.color_grey2,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          (params["activityTypeName"] ?? "").toString(),
                          style: context.t12
                              .color_grey3(context)
                              .copyWith(fontSize: 10),
                        )
                      ],
                    )
                  ],
                ),
              ),
              Container(
                width: 70,
                height: 25,
                decoration: BoxDecoration(
                    color: context.color_primary,
                    borderRadius: BorderRadius.circular(20)),
                child: Center(
                  child: Text(
                    "立即购买",
                    style: context.t12.color_white(context),
                  ),
                ),
              ),
            ],
          ),
        );
      }

      return Container();
    }
  }

  ///
  void loadImage(String url, Function loadBack) {
    final Image image = Image.network(url);
    image.image
        .resolve(const ImageConfiguration())
        .addListener(ImageStreamListener(
      (ImageInfo info, bool _) {
        loadBack(info);
      },
    ));
  }

  ///
  Widget getFoot() {
    /// 是否收藏的状态，是用实体的params里的isFavorite字段，小梁说的，前人就是这么做的
    if (news.params != null) {
      try {
        dynamic params = json.decode(news.params ?? "");
        if (params["isFavorites"] != null) {
          isFavorite = params["isFavorites"].toString();
        }
      } catch (e) {
        Logger().debug(e.toString());
      }
    }
    return Row(
      children: [
        DSTouchable(
            onPress: likeAction,
            child: Row(
              children: [
                ImageIcon(
                  const AssetImage(
                    "assets/images/merchant/icon_zan.png",
                  ),
                  size: 16,
                  color: isFavorite == "1"
                      ? DSColors.color_FF6300
                      : DSColors.black6,
                ),
                const SizedBox(width: 4),
                Text((news.likeCount ?? 0).toString(),
                    style: TextStyle(fontSize: 12, color: DSColors.black6)),
              ],
            )),
        const SizedBox(width: 24),
        DSTouchable(
            onPress: share,
            child: Row(
              children: [
                Image.asset(
                  "assets/images/merchant/icon_share.png",
                  width: 16,
                ),
                const SizedBox(width: 4),
                Text((news.shares ?? 0).toString(),
                    style: TextStyle(fontSize: 12, color: DSColors.black6)),
              ],
            )),
        Expanded(child: Container()),
        DSTouchable(
          onPress: contact,
          child: Image.asset(
            "assets/images/merchant/icon_merchant_news_cantact.png",
            width: 16,
          ),
        ),
        const SizedBox(
          width: 24,
        ),
        DSButtonTheme.merge(
          data: const DSButtonThemeData(
            normalTypeBackgroundColor: Colors.transparent,
            mediumSizePadding: EdgeInsets.zero,
          ),
          child: DSPopoverButton(
            popoverBoxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 5.0,
              )
            ],
            popoverBuilder: (context) {
              return DSPopoverActions(
                children: <Widget>[
                  if (Get.find<UserController>().userInfo.merchantCode !=
                      news.merchantCode)
                    DSPopoverAction(
                      text: news.merchant?.isFavorites == 1 ? '取消收藏' : '收藏商家',
                      onPress: collectionMerchant,
                    )
                  else
                    DSPopoverAction(
                      text: news.clerk == 1 ? '取消展示' : '展示动态',
                      onPress: merchantAction,
                    ),
                  DSPopoverAction(
                    text: '举报商家',
                    onPress: reportMerchant,
                  ),
                ],
              );
            },
            child: Image.asset(
              "assets/images/merchant/icon_more_point.png",
              width: 16,
            ),
          ),
        )
      ],
    );
  }

  /// 骚气的名片动态foote
  Widget getFootByClerk() {
    return Column(
      children: [
        SizedBox(
          height: Get.context!.wbSize.s6,
        ),
        Row(
          children: [
            DSTouchable(
                onPress: share,
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/merchant/icon_share.png",
                      width: 16,
                    ),
                    const SizedBox(width: 4),
                    Text('分享',
                        style: TextStyle(fontSize: 12, color: DSColors.black6)),
                  ],
                )),
            Expanded(child: Container()),
            Row(
              children: [
                DSButton(
                  onPress: () {
                    if (widget.handleTopNews != null) {
                      widget.handleTopNews!(widget.index);
                    }
                  },
                  text: '置顶',
                ),
                SizedBox(
                  width: Get.context!.wbSize.s4,
                ),
                DSButton(
                  onPress: () {
                    if (widget.handleCancelShow != null) {
                      widget.handleCancelShow!(widget.index);
                    }
                  },
                  text: '取消内容展示',
                ),
              ],
            )
          ],
        ),
      ],
    );
  }

  void merchantAction() async {
    if (news.syncId != null) {
      DSToast.show(text: '分店无法操作总店同步发布的动态');
      return;
    }

    if (news.clerk == 1) {
      clerkCancel();
    } else {
      if (news.status == -1) {
        DSToast.show(text: '此条动态审核不通过，无法展示');
        return;
      }
      clerkShow();
    }
  }

  /// 取消展示
  void clerkCancel() async {
    Get.find<CompanyController>()
        .merchantNewsCancel(newsId: news.id ?? "")
        .then((value) async {
      if (value) {
        DSToast.show(text: "取消在名片中显示成功");
        final value = await Get.find<CompanyController>()
            .getNewsInfoById(id: news.id ?? "");

        for (int i = 0; i < widget.dataList.length; i++) {
          if (widget.dataList[i].merchantCode == news.merchantCode) {
            widget.dataList[i] = value;
          }
        }
        setState(() {});
      } else {
        DSToast.show(text: "操作成功,请稍后再试");
      }
    });
  }

  void clerkShow() async {
    Get.find<CompanyController>()
        .merchantNewsShow(newsId: news.id ?? "")
        .then((value) async {
      if (value) {
        DSToast.show(text: "在名片中显示成功");
        final value = await Get.find<CompanyController>()
            .getNewsInfoById(id: news.id ?? "");

        for (int i = 0; i < widget.dataList.length; i++) {
          if (widget.dataList[i].merchantCode == news.merchantCode) {
            widget.dataList[i] = value;
          }
        }
        setState(() {});
      } else {
        DSToast.show(text: "操作成功,请稍后再试");
      }
    });
  }

  /// 收藏商家
  void collectionMerchant() {
    if (Get.find<SignController>().isSignIn) {
      Get.find<CompanyController>()
          .collectionNews(
              newId: news.merchant?.id ?? "",
              collection: !(news.merchant?.isFavorites == 1))
          .then((value) {
        if (value) {
          if (widget.helper != null) {
            widget.helper!.isFavorites(!(news.merchant?.isFavorites == 1));
          }

          int isFavorites = news.merchant?.isFavorites == 1 ? 0 : 1;

          for (final temp in widget.dataList) {
            if (temp.merchantCode == news.merchantCode) {
              temp.merchant?.isFavorites = isFavorites;
            }
          }
          if ((news.merchant?.isFavorites == 1)) {
            DSToast.show(text: "已收藏");
          } else {
            DSToast.show(text: "已取消收藏");
          }

          setState(() {});
        }
      });
    } else {
      DSToast.show(text: "请先登录");
      Get.toNamed<dynamic>(SignPageKeys.signIn);
    }
  }

  /// 举报商家
  void reportMerchant() {
    if (Get.find<UserController>().userInfo.id == null) {
      Get.toNamed<dynamic>(SignPageKeys.signIn);
      return;
    }
    Get.toNamed<dynamic>(UserPageKeys.promoter,
        parameters: {"code": news.merchantCode ?? ""});
  }

  /// 喜欢
  void likeAction() async {
    if (Get.find<UserController>().userInfo.id == null) {
      Get.toNamed<dynamic>(SignPageKeys.signIn);
      return;
    }

    final temp = await Get.find<CompanyController>()
        .collectionNews(newId: news.id ?? "", collection: isFavorite != "1");

    if (temp) {
      if (isFavorite == "0") {
        DSToast.show(text: "已收藏");
      } else {
        DSToast.show(text: "已取消收藏");
      }
      final value = await Get.find<CompanyController>()
          .getNewsInfoById(id: news.id ?? "");

      for (int i = 0; i < widget.dataList.length; i++) {
        if (widget.dataList[i].merchantCode == news.merchantCode) {
          widget.dataList[i] = value;
        }
      }
      setState(() {});
    } else {
      DSToast.show(text: "操作失败，请稍后再试");
    }
  }

  /// 分享
  void share() {
    if (Get.find<UserController>().userInfo.id == null) {
      Get.toNamed<dynamic>(SignPageKeys.signIn);
      return;
    }
    Share.shareNews(news: news);
  }

  /// 联系
  void contact() {
    if (Get.find<UserController>().userInfo.id == null) {
      Get.toNamed<dynamic>(SignPageKeys.signIn);
      return;
    }
    Get.toNamed<void>(
      IMPageKeys.imChatDetail,
      arguments: IMChatDetailPageProps(
        id: news.merchant!.id!,
        type: EMConversationType.GroupChat,
      ),
    );
  }
}

/// 企业类型动态 action = "merchant"
class MerchantNewsItem extends StatelessWidget {
  ///
  MerchantNewsItem(
      {Key? key, required this.news, required this.time, this.onCollectionBack})
      : super(key: key) {
    isLike(news.isLike);
  }

  /// 动态
  final CompanyNewsList news;

  /// 发布时间
  final String time;

  /// 是否收藏
  final isLike = false.obs;

  /// 收藏回调
  final Function? onCollectionBack;

  @override
  Widget build(BuildContext context) {
    final _merchant = news.merchant;

    if (_merchant == null) {
      return Container();
    }

    final Map paramsData = json.decode(news.params ?? "") as Map;

    final _companyName = _merchant.name;
    final _companyImage = _merchant.headimg ?? "";
    // final _typeName = news.typeName;
    final _type = news.type;
    Color _typeColor = DSColors.color_D8;
    if (news.action == "merchant") {
      _typeColor = DSColors.primaryColor;
      if (paramsData["merchantType"] != null) {
        _typeColor = DSColors.color_7EA4FC;
      }
    }
    String _introduce = "";
    final List data = json.decode(news.json ?? "") as List;
    for (int i = 0; i < data.length; i++) {
      final Map map = data[i] as Map;
      if (map["type"] == "text") {
        _introduce = map["value"].toString();
      }
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(12),
        ),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                child: Image.network(
                  _companyImage,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(left: 6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Text(
                                  _companyName ?? '',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: DSColors.black,
                                      fontWeight: FontWeight.bold),
                                ),
                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 3),
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(20)),
                                      color: DSColors.color_FFB74D),
                                  child: const Text(
                                    "智控",
                                    style: TextStyle(fontSize: 6),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Container(
                            width: 60,
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(20)),
                              border: Border.all(color: _typeColor),
                            ),
                            child: Center(
                              child: Text(
                                _type ?? '',
                                style:
                                    TextStyle(fontSize: 10, color: _typeColor),
                              ),
                            ),
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            time,
                            style:
                                TextStyle(fontSize: 10, color: DSColors.black6),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          Text(
            _introduce,
            style: TextStyle(fontSize: 14, color: DSColors.black),
          ),
          Row(
            children: [
              Expanded(
                child: Image.network(
                  "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
                  fit: BoxFit.fitWidth,
                ),
              )
            ],
          ),
          Container(
            height: 45,
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: DSColors.color_E5),
              ),
            ),
            child: Obx(() {
              return CompanyNewsTool(
                newsInfo: news,
                showLike: true,
                like: isLike.value,
                onCollectionBack: () {},
              );
            }),
          )
        ],
      ),
    );
  }
}

/// 名片类型动态 action = "clerk","clerkHot","clerkNew"
class ClerkNewsItem extends StatelessWidget {
  ///
  const ClerkNewsItem({Key? key, required this.news}) : super(key: key);

  /// 动态
  final CompanyNewsList news;

  @override
  Widget build(BuildContext context) {
    final String? action = news.action; // 类型
    final Map params = json.decode(news.params ?? "") as Map;
    final String title = action == "clerkHot"
        ? "每日最热合伙人"
        : action == "clerkNew"
            ? "新的合伙人"
            : ""; // 标题
    final String roleName = params["roleName"].toString(); //合伙人类型
    final String name = params["name"].toString(); // 合伙人名字
    final String time = params["headimg"].toString(); // 发布时间
    final String share = params["count"].toString(); // 分享点击
    final String todayNew = params["count"].toString(); // 今日新增
    final String image = params["headimg"].toString(); // 头像
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: DSColors.white),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 12, color: DSColors.black6),
              ),
              Text(
                time,
                style: TextStyle(fontSize: 12, color: DSColors.black6),
              ),
            ],
          ),
          IntrinsicHeight(
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(3)),
                  child: Image.network(
                    image,
                    width: 40,
                    height: 40,
                  ),
                ),
                const SizedBox(
                  width: 6,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        name,
                        style: TextStyle(fontSize: 14, color: DSColors.black),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            roleName,
                            style:
                                TextStyle(fontSize: 12, color: DSColors.black6),
                          ),
                          if (action == "clerkHot")
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "浏览次数",
                                  style: TextStyle(
                                      fontSize: 12, color: DSColors.black6),
                                ),
                                Text(
                                  share,
                                  style: TextStyle(
                                      fontSize: 14, color: DSColors.blue),
                                ),
                                Text(
                                  "次",
                                  style: TextStyle(
                                      fontSize: 12, color: DSColors.black6),
                                )
                              ],
                            )
                        ],
                      )
                    ],
                  ),
                ),
                if (action == "clerkNew")
                  Text(
                    "今日新增$todayNew人",
                    style: TextStyle(fontSize: 12, color: DSColors.blue),
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

/// 商品类型动态 action = "event"
class GoodsNewsItem extends StatelessWidget {
  ///
  const GoodsNewsItem({
    Key? key,
    required this.news,
    required this.time,
    this.onCollectionBack,
  }) : super(key: key);

  /// 动态
  final CompanyNewsList news;

  /// 发布时间
  final String time;

  /// 收藏回调
  final Function? onCollectionBack;

  @override
  Widget build(BuildContext context) {
    final String? action = news.action; // 类型

    // final Map params = json.decode(news.params ?? "") as Map;

    final CompanyInfoMerchant? merchant = news.merchant;
    final String companyName = merchant?.name ?? "";
    final String companyImage = (merchant?.bgUrls ?? []).isNotEmpty
        ? merchant!.bgUrls![0].toString()
        : "";

    String minPrice = "";
    String activityTypeName = "";
    String addressTypeName = "";
    String images = "";
    String introduce = "";

    /// 图片
    final List<String> fileUrls = [];
    final List<Map> fileList = [];
    if (news.json != null) {
      final List jsonDataArr = json.decode(news.json ?? "") as List;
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

    images = fileUrls.isNotEmpty ? fileUrls[0].toString() : "";

    String type = news.type ?? "";

    if (news.params != null) {
      final Map jsonData = json.decode(news.params ?? "") as Map;
      if (jsonData["price"] != null) {
        minPrice = ((jsonData["price"] as int) / 100).toDouble().toString();
      }
      if (jsonData["addressTypeName"] != null) {
        addressTypeName = jsonData["addressTypeName"].toString();
      }
      if (jsonData["activityTypeName"] != null) {
        activityTypeName = jsonData["activityTypeName"].toString();
      }
      if (jsonData["images"] != null) {
        images = jsonData["images"].toString().startsWith("[") &&
                jsonData["images"].toString().endsWith("]")
            ? (jsonData["images"] as List)[0].toString()
            : jsonData["images"].toString();
      }
      if (jsonData["mark"] != null) {
        type = jsonData["mark"].toString();
      }
    }

    // String tag = "智控";
    Color typeColor = DSColors.color_D8;
    if (action == "event") {
      typeColor = DSColors.primaryColor;
    }

    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
            arguments: news.eventCodes ?? "");
      },
      child: Container(
        padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: const BorderRadius.all(Radius.circular(12)),
        ),
        child: Column(
          children: [
            IntrinsicHeight(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                    child: Image.network(
                      companyImage,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.only(left: 6),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Text(
                                      companyName,
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: DSColors.black,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 3),
                                      decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(20)),
                                          color: DSColors.color_FFB74D),
                                      child: const Text(
                                        "智控",
                                        style: TextStyle(fontSize: 6),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Container(
                                constraints: const BoxConstraints(minWidth: 50),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 2),
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(20)),
                                  border: Border.all(color: typeColor),
                                ),
                                child: Center(
                                  child: Text(
                                    type,
                                    style: TextStyle(
                                        fontSize: 10, color: typeColor),
                                  ),
                                ),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                time,
                                style: TextStyle(
                                    fontSize: 10, color: DSColors.black6),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      introduce,
                      style: TextStyle(fontSize: 14, color: DSColors.black3),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Image.network(
                    images,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Container(),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.only(top: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "￥",
                              style: TextStyle(
                                  fontSize: 10, color: DSColors.color_FFB74D),
                            ),
                            Text(
                              minPrice,
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.color_FFB74D),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            if (addressTypeName.isNotEmpty)
                              Container(
                                margin: const EdgeInsets.only(right: 12),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline,
                                      size: 10,
                                      color: DSColors.black9,
                                    ),
                                    Text(
                                      addressTypeName,
                                      style: TextStyle(
                                          color: DSColors.black6, fontSize: 10),
                                    ),
                                  ],
                                ),
                              ),
                            if (activityTypeName.isNotEmpty)
                              Row(
                                children: [
                                  Icon(
                                    Icons.check_circle_outline,
                                    size: 10,
                                    color: DSColors.black9,
                                  ),
                                  Text(
                                    activityTypeName,
                                    style: TextStyle(
                                        color: DSColors.black6, fontSize: 10),
                                  ),
                                ],
                              )
                          ],
                        )
                      ],
                    ),
                  ),
                  Container(
                    width: 100,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(20)),
                      color: DSColors.primaryColor,
                    ),
                    child: Center(
                      child: Text(
                        "立即购买",
                        style: TextStyle(color: DSColors.white, fontSize: 12),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              height: 45,
              margin: const EdgeInsets.only(top: 12),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: DSColors.color_E5),
                ),
              ),
              child: CompanyNewsTool(
                newsInfo: news,
                showLike: false,
                onCollectionBack: onCollectionBack,
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// 直播类型动态 action = "live"
class LiveNewsItem extends StatefulWidget {
  ///
  const LiveNewsItem({Key? key, required this.news}) : super(key: key);

  /// 动态
  final CompanyNewsList news;

  @override
  _LiveNewsItemState createState() => _LiveNewsItemState();
}

class _LiveNewsItemState extends State<LiveNewsItem> {
  int isPrivate = 0;
  int live = 0;

  @override
  void initState() {
    super.initState();

    Get.find<CompanyController>()
        .getMerchantStatus(widget.news.merchantCode!)
        .then((Map value) {
      isPrivate = value["isPrivate"] as int;
      live = value["live"] as int;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isLive = isPrivate == 0 && live == 1;

    /// 不是直播中，不显示
    if (!isLive) {
      return Container();
    }
    List paramsData;
    if ((widget.news.json ?? "").isNotEmpty) {
      paramsData = json.decode(widget.news.json ?? "") as List;
    } else {
      return Container();
    }

    String image = "";
    String title = "";

    for (int i = 0; i < paramsData.length; i++) {
      final Map map = paramsData[i] as Map;
      if (map["type"] != null && map["type"] == "text") {
        title = map["value"].toString();
      } else if (map["type"] != null && map["type"] == "image") {
        image = map["value"].toString();
      }
    }

    final String timeStr = isLive ? "正在直播，快来看看 · " : "直播已结束 · ";

    return DSTouchable(
      onPress: () {
        /// 这里跳转视频直播
      },
      child: Container(
        padding: const EdgeInsets.only(right: 12),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: DSColors.white,
        ),
        child: Row(
          children: [
            Stack(
              children: [
                const SizedBox(
                  width: 65,
                  height: 65,
                ),
                SizedBox(
                  width: 65,
                  height: 65,
                  child: Center(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(8),
                      ),
                      child: Image.network(
                        image,
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Icon(
                  Icons.star,
                  size: 15,
                  color: DSColors.white.withOpacity(0.5),
                )
              ],
            ),
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: DSColors.black),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 2),
                        decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(20)),
                            color: DSColors.color_F75171),
                        child: Text(
                          isLive ? "直播中" : "已结束",
                          style: TextStyle(fontSize: 12, color: DSColors.white),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        timeStr,
                        style: TextStyle(fontSize: 14, color: DSColors.black6),
                      ),
                      Icon(
                        Icons.bar_chart,
                        size: 15,
                        color: DSColors.color_F75171,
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
}

/// 平台推荐类型动态 action = "h5","news"
class WebNewsItem extends StatelessWidget {
  ///
  const WebNewsItem({Key? key, required this.news}) : super(key: key);

  /// 动态
  final CompanyNewsList news;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

/// 商家发布及其他类型动态 action = "null"或者其他
class OtherNewsItem extends StatelessWidget {
  ///
  OtherNewsItem(
      {Key? key, required this.news, required this.time, this.onCollectionBack})
      : super(key: key);

  /// 动态
  final CompanyNewsList news;

  /// 发布时间
  final String time;

  /// 图片横竖
  final isVertical = false.obs;

  /// 收藏回调
  final Function? onCollectionBack;

  @override
  Widget build(BuildContext context) {
    final _merchant = news.merchant;

    if (_merchant == null) {
      return Container();
    }

    final _companyName = _merchant.name;
    final _companyImage = _merchant.headimg ?? "";
    // final _typeName = widget.news.typeName;
    // final _type = widget.news.type;
    String introduce = "";

    /// 图片
    final List<String> fileUrls = [];
    final List<Map> fileList = [];
    if (news.json != null) {
      news.json = news.json!.replaceAll("\t", "");
      final List jsonDataArr = json.decode(news.json ?? "") as List;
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
            fileUrls.add(map["image"].toString());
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

    String type = news.type ?? "";

    if (news.params != null) {
      final Map jsonData = json.decode(news.params ?? "") as Map;

      if (jsonData["mark"] != null) {
        type = jsonData["mark"].toString();
      }
    }

    // final String tag = "智控";
    final Color _typeColor = DSColors.color_D8;

    if (fileUrls.length == 1) {
      loadImage(fileUrls[0].toString(), (ImageInfo value) {
        if (value.image.width > value.image.height) {
          isVertical(false);
        } else {
          isVertical(true);
        }
      });

      // return Container();
    }

    return Container(
      padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                    child: Image.network(
                      _companyImage,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.only(left: 6),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Text(
                                      _companyName ?? '',
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: DSColors.black,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 3),
                                      decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(20)),
                                          color: DSColors.color_FFB74D),
                                      child: const Text(
                                        "智控",
                                        style: TextStyle(fontSize: 6),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 2),
                                constraints: const BoxConstraints(
                                  minWidth: 50,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(20)),
                                  border: Border.all(color: _typeColor),
                                ),
                                child: Center(
                                  child: Text(
                                    type,
                                    style: TextStyle(
                                        fontSize: 10, color: _typeColor),
                                  ),
                                ),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                time,
                                style: TextStyle(
                                    fontSize: 10, color: DSColors.black6),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(CompanyPageKeys.merchantNewsDetails,
                  arguments: news.id);
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      introduce,
                      style: TextStyle(fontSize: 14, color: DSColors.black3),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (fileUrls.length == 1)
            DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(CompanyPageKeys.merchantNewsDetails,
                    arguments: news.id);
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Image.network(
                            fileUrls[0],
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                        Obx(() {
                          return isVertical.value
                              ? Expanded(
                                  child: Container(),
                                )
                              : Container();
                        }),
                      ],
                    ),
                  ),
                  Center(
                    child: Icon(
                      Icons.play_circle_outline,
                      size: 30,
                      color: DSColors.white,
                    ),
                  )
                ],
              ),
            ),
          Container(
            height: 45,
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: DSColors.color_E5)),
            ),
            child: CompanyNewsTool(
              newsInfo: news,
              showLike: false,
              onCollectionBack: onCollectionBack,
            ),
          )
        ],
      ),
    );
  }

  ///
  void loadImage(String url, Function loadBack) {
    final Image image = Image.network(url);
    image.image
        .resolve(const ImageConfiguration())
        .addListener(ImageStreamListener(
      (ImageInfo info, bool _) {
        loadBack(info);
      },
    ));
  }
}

/// 动态下方工具类
class CompanyNewsTool extends StatelessWidget {
  ///
  CompanyNewsTool({
    Key? key,
    required CompanyNewsList newsInfo,
    required this.showLike,
    bool? like,
    required this.onCollectionBack,
    this.helper,
  }) : super(key: key) {
    isLike(like ?? false);
    news(newsInfo);
  }

  /// 动态
  final news = CompanyNewsList().obs;

  /// 是否喜欢
  final isLike = false.obs;

  /// 是否有喜欢
  final bool showLike;

  /// 收藏企业回调
  final Function? onCollectionBack;

  /// 数据工具类
  final MerchantDetailsHelper? helper;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Row(
        children: [
          DSTouchable(
              onPress: likeAction,
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/merchant/icon_zan.png",
                    width: 16,
                  ),
                  const SizedBox(width: 4),
                  Text((news.value.likeCount ?? 0).toString(),
                      style: TextStyle(fontSize: 12, color: DSColors.black6)),
                ],
              )),
          const SizedBox(width: 24),
          DSTouchable(
              onPress: share,
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/merchant/icon_share.png",
                    width: 16,
                  ),
                  const SizedBox(width: 4),
                  Text((news.value.shares ?? 0).toString(),
                      style: TextStyle(fontSize: 12, color: DSColors.black6)),
                ],
              )),
          Expanded(child: Container()),
          DSTouchable(
            onPress: contact,
            child: Image.asset(
              "assets/images/merchant/icon_merchant_news_cantact.png",
              width: 16,
            ),
          ),
          const SizedBox(
            width: 24,
          ),
          DSButtonTheme.merge(
            data: const DSButtonThemeData(
              normalTypeBackgroundColor: Colors.transparent,
              mediumSizePadding: EdgeInsets.zero,
            ),
            child: DSPopoverButton(
              popoverBoxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5.0,
                )
              ],
              popoverBuilder: (context) {
                return DSPopoverActions(
                  children: <Widget>[
                    DSPopoverAction(
                      text: '收藏商家',
                      onPress: collectionMerchant,
                    ),
                    DSPopoverAction(
                      text: '举报商家',
                      onPress: reportMerchant,
                    ),
                  ],
                );
              },
              child: Image.asset(
                "assets/images/merchant/icon_more_point.png",
                width: 16,
              ),
            ),
          )
        ],
      );
    });
  }

  /// 收藏商家
  void collectionMerchant() {
    Get.find<CompanyController>()
        .collectionNews(newId: news.value.merchant?.id ?? "", collection: true)
        .then((value) {
      if (helper != null) {
        helper!.isFavorites(true);
      }
      if (value) {
        DSToast.show(text: "已收藏");
      }
    });
  }

  /// 举报商家
  void reportMerchant() {
    if (Get.find<UserController>().userInfo.id == null) {
      Get.toNamed<dynamic>(SignPageKeys.signIn);
      return;
    }
    Get.toNamed<dynamic>(UserPageKeys.promoter,
        parameters: {"code": news.value.merchantCode ?? ""});
  }

  /// 喜欢
  void likeAction() async {
    final temp = await Get.find<CompanyController>()
        .collectionNews(newId: news.value.id ?? "", collection: !isLike.value);

    if (temp) {
      final value = await Get.find<CompanyController>()
          .getNewsInfo(id: news.value.id ?? "");

      news(value);

      isLike(!isLike.value);
      if (isLike.value) {
        DSToast.show(text: "已收藏");
      } else {
        DSToast.show(text: "已取消收藏");
      }
    }
  }

  /// 分享
  void share() {}

  /// 联系
  void contact() {}
}
