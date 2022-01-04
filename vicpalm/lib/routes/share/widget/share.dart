import 'dart:ui';
import 'dart:ui' as ui;

import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_cover_share.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/share_card_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_card_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_dynamic_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_live_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_merchant_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_product_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

/// 分享
enum ShareTypes {
  /// 海报
  post,

  /// 微信
  wechat,

  /// 朋友圈
  moments,

  /// 链接
  link,

  /// 企业群
  team,

  /// 短信
  msg,

  /// 名片商城
  cardShop,
}

/// 分享对话框
class Share {
  ///
  static void show({
    List<ShareTypes>? types,
    int action = 0,
    String? code,
    GetGoodsInfoResponseData? goodsData,
    CompanyInfo? merchantData,
    ChatroomInfo? chatroomInfo,
    MerchantInfo? liveMerchantInfo,
    CardInfoResponseData? cardInfoResponseData,
    CompanyNewsList? news,
    String? merchantCode,
    String? imageUrl,
  }) {
    types ??= [
      ShareTypes.post,
      ShareTypes.wechat,
      ShareTypes.moments,
      ShareTypes.link,
      ShareTypes.team,
    ];
    Get.bottomSheet<dynamic>(ShareDialog(
      types: types,
      action: action,
      goodsData: goodsData,
      merchantData: merchantData,
      chatroomInfo: chatroomInfo,
      liveMerchantInfo: liveMerchantInfo,
      cardInfoResponseData: cardInfoResponseData,
      merchantCode: merchantCode,
      news: news,
      imageUrl: imageUrl,
    ));
  }

  /// 分享商品
  static void shareGoods({required GetGoodsInfoResponseData data}) {
    show(action: 0, goodsData: data);
  }

  /// 分享企业
  static void shareMerchant({required CompanyInfo merchantData}) {
    show(action: 1, merchantData: merchantData);
  }

  /// 分享名片
  static void shareCard({required CardInfoResponseData cardData}) {
    show(
      action: 3,
      cardInfoResponseData: cardData,
      types: [
        ShareTypes.cardShop,
        ShareTypes.post,
        ShareTypes.wechat,
        ShareTypes.moments,
        ShareTypes.link,
        ShareTypes.team,
      ],
    );
  }

  /// 分享直播间
  /// merchantCode  要分享的商家身份
  static void shareLive(
      {required ChatroomInfo chatroomInfo,
      required MerchantInfo liveMerchantInfo,
      required String merchantCode}) {
    show(
      action: 2,
      types: [
        ShareTypes.post,
        ShareTypes.wechat,
        ShareTypes.moments,
        ShareTypes.link,
        ShareTypes.team,
      ],
      chatroomInfo: chatroomInfo,
      liveMerchantInfo: liveMerchantInfo,
      merchantCode: merchantCode,
    );
  }

  /// 分享动态
  static void shareNews({
    required CompanyNewsList news,
  }) {
    show(
        action: 4,
        types: [
          ShareTypes.wechat,
          ShareTypes.moments,
          ShareTypes.link,
          ShareTypes.team,
        ],
        news: news);
  }

  /// 分享图片
  static void shareImage({
    required List<ShareTypes> types,
    required String imageUrl,
  }) {
    show(
      action: 5,
      types: types,
      imageUrl: imageUrl,
    );
  }
}

///
class ShareDialog extends StatefulWidget {
  ///
  const ShareDialog({
    Key? key,
    this.goodsData,
    this.merchantData,
    this.chatroomInfo,
    this.liveMerchantInfo,
    this.cardInfoResponseData,
    this.merchantCode,
    this.news,
    this.imageUrl,
    required this.action,
    required this.types,
  }) : super(key: key);

  /// 分享类型对话框
  final List<ShareTypes> types;

  /// 分享内容 0,商品，1，企业，2直播间,3,名片,4,动态
  final int action;

  /// 商品数据
  final GetGoodsInfoResponseData? goodsData;

  /// 企业数据
  final CompanyInfo? merchantData;

  /// 直播间数据
  final ChatroomInfo? chatroomInfo;

  /// 直播间的企业数据
  final MerchantInfo? liveMerchantInfo;

  ///  分享直播间的身份
  final String? merchantCode;

  /// 名片数据
  final CardInfoResponseData? cardInfoResponseData;

  /// 动态数据
  final CompanyNewsList? news;

  /// 直接分享的图片
  final String? imageUrl;

  @override
  _ShareDialogState createState() => _ShareDialogState();
}

class _ShareDialogState extends State<ShareDialog> {
  ///
  final GlobalKey repaintKey = GlobalKey();

  final _shareController = Get.find<ShareController>();

  ///用户信息
  final _userController = Get.find<UserController>();

  final temp = 0.obs;

  late ui.Image bg;

  late List<ShareTypes> types;

  /// 分享内容 0,商品，1，企业，2直播间,3,名片
  late int action;

  final shareData = {
    ShareTypes.cardShop: {
      "title": "名片商城",
      "icon": "assets/images/share/storeIcon@3x.png"
    },
    ShareTypes.post: {
      "title": "海报",
      "icon": "assets/images/share/sharePoster@3x.png"
    },
    ShareTypes.wechat: {
      "title": "微信",
      "icon": "assets/images/share/wfriend@3x.png"
    },
    ShareTypes.moments: {
      "title": "朋友圈",
      "icon": "assets/images/share/pengyouquan@3x.png"
    },
    ShareTypes.link: {
      "title": "链接",
      "icon": "assets/images/share/share_link@3x.png"
    },
    ShareTypes.team: {
      "title": "企业群",
      "icon": "assets/images/share/share_chat@3x.png"
    },
    ShareTypes.msg: {
      "title": "短信",
      "icon": "assets/images/share/share_chat@3x.png"
    }
  };

  /// 分享配置数据
  late ShareCallbackEntity shareConfig;

  @override
  void initState() {
    super.initState();

    types = widget.types;
    action = widget.action;

    switch (action) {
      case 0:
        getGoodsShareData();
        break;
      case 1:
        getMerchantShareData();
        break;
      case 2:
        getLiveShareData();
        break;
      case 3:
        getCardShareData();
        break;
      case 4:
        getNewsShareData();
        break;
      case 5:
        print('我要分享图片');
        break;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isVertical =
        MediaQuery.of(context).size.height > MediaQuery.of(context).size.width;

    List<Widget> item = [];
    int count = types.length;
    if (isVertical) {
      count = types.length > 4 ? 4 : types.length;
    }
    final cellWidth = (MediaQuery.of(context).size.width - 24) / count;
    for (int i = 0; i < types.length; i++) {
      item.add(DSTouchable(
        onPress: () {
          click(types[i]);
        },
        child: Container(
          width: cellWidth,
          alignment: Alignment.center,
          child: Column(
            children: [
              Image.asset(
                shareData[types[i]]!["icon"].toString(),
                width: 30,
              ),
              const SizedBox(height: 8),
              Text(
                shareData[types[i]]!["title"].toString(),
                style: TextStyle(color: DSColors.black3, fontSize: 12),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ));
    }
    return DSTouchable(
      onPress: () {
        Navigator.pop(context);
      },
      child: Container(
        color: Colors.transparent,
        alignment: Alignment.bottomCenter,
        child: DSTouchable(
          onPress: () {},
          child: Stack(
            children: [
              Container(
                margin: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: DSColors.white),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 8),
                    Text(
                      action == 0 ? "分享商品" : "分享企业",
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      children: item,
                    ),
                    Container(
                      height: 12,
                      color: DSColors.borderColor,
                    ),
                    DSTouchable(
                        onPress: () {
                          Get.back<dynamic>();
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(12),
                                  bottomLeft: Radius.circular(12))),
                          height: 45,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "取消",
                                style: TextStyle(
                                    color: DSColors.black6, fontSize: 14),
                              ),
                            ],
                          ),
                        ))
                  ],
                ),
              ),
              // if (action == 3) //这里多一个名片海报，与名片的会话长得不同
              //   Positioned(left: 0, child: getCardPoster()),
              Positioned(right: 1000, child: getShareView()),
            ],
          ),
        ),
      ),
    );
  }

  /// 获取名片海报
  Widget getCardPoster() {
    final item = widget.cardInfoResponseData;

    switch (item?.styleType) {
      case "business":
        return BusinessCardCoverShare(
          cardDetail: widget.cardInfoResponseData,
        );

      case "festival":
        return FestivalShareCardPage(
          headimg: item?.headimg,
          bgskinUrl: item?.bgskinUrl,
          imgUrl: item?.imgUrl,
          name: item?.name,
          position: item?.position,
          merchantName: item?.merchantName,
        );

      case "video":
        return ShareCardPage(
          headimg: item?.headimg,
          name: item?.name,
          position: item?.position,
          phone: item?.phone,
          wx: item?.wx,
          merchantName: item?.merchantName,
          merchantAddr: item?.merchantAddr,
        );

      case "placard":
        return ShareCardPage(
          headimg: item?.headimg,
          name: item?.name,
          position: item?.position,
          phone: item?.phone,
          wx: item?.wx,
          merchantName: item?.merchantName,
          merchantAddr: item?.merchantAddr,
        );

      default:
        return Container();
    }
  }

  /// 获取分享的截图？
  Widget getShareView() {
    /// 这里只有商品、企业的会话内容不是企业头像，所以单独写
    if (action == 0) {
      return getShareGoodsView();
    } else if (action == 1) {
      return getShareMerchantView();
      // } else if (action == 2) {
      //   return getShareLiveView();
      // } else if (action == 3) {
      //   return getShareCardView();
    } else if (action == 3) {
      return Container(
        alignment: Alignment.center,
        width: 250,
        height: 200,
        child: RepaintBoundary(
          key: repaintKey,
          child: Transform.scale(scale: 1, child: getCardPoster()),
        ),
      );
    } else {
      return Container();
    }
  }

  /// 读取图片信息
  void loadImage(String url, Function loadBack) {
    final Image image = Image.network(
      url,
    );
    image.image
        .resolve(const ImageConfiguration())
        .addListener(ImageStreamListener(
      (ImageInfo info, bool _) async {
        final scale = 150 / info.image.width;
        final byteData =
            await info.image.toByteData(format: ImageByteFormat.png);
        if (byteData != null) {
          final image = await loadImageByUint8List(
              byteData.buffer.asUint8List(),
              150,
              info.image.height * scale.toInt());
          temp(info.image.width);

          loadBack(image);
        }
      },
    ));
  }

  Future<ui.Image> loadImageByUint8List(
      Uint8List list, int width, int height) async {
    ui.Codec codec = await ui.instantiateImageCodec(list,
        targetHeight: height, targetWidth: width);
    ui.FrameInfo frame = await codec.getNextFrame();
    return frame.image;
  }

  /// 获取商品分享内容
  Widget getShareGoodsView() {
    int? minDamagePrice;
    int? maxDamagePrice;
    final goods = widget.goodsData;
    int minPrice = (goods?.product?.skus ?? []).isNotEmpty
        ? ((goods?.product?.skus ?? [])[0].price ?? 0)
        : 0;
    int maxPrice = 0;

    for (final GetGoodsInfoResponseDataProductSkus sku
        in goods?.product?.skus ?? []) {
      if ((sku.damagePrice ?? 0) > (maxDamagePrice ?? 0)) {
        maxDamagePrice = sku.damagePrice;
      }
      if ((sku.damagePrice ?? 0) < (minDamagePrice ?? 0)) {
        minDamagePrice = sku.damagePrice;
      }
      if ((sku.price ?? 0) > maxPrice) {
        maxPrice = sku.price ?? 0;
      }
      if ((sku.price ?? 0) < minPrice) {
        minPrice = sku.price ?? 0;
      }
    }

    /// 折扣
    final String _price = Util.getPriceInFen2yuan(minPrice.toString());

    /// 标签
    String _addressTypeStr = "";
    if (goods?.product?.typeCode != null) {
      switch (goods?.product?.typeCode) {
        case "service":
          _addressTypeStr = "到店商品";
          break;
        case "logistics":
          _addressTypeStr = "物流商品";
          if (goods?.addressType == "user") {
            _addressTypeStr = "物流商品";
          } else if (goods?.addressType == "merchant") {
            _addressTypeStr = "到店商品";
          }
          break;
        case "virtual":
          _addressTypeStr = "虚拟商品";
          break;
        case "deposit":
          _addressTypeStr = "定金";
          break;
        case "estate":
          _addressTypeStr = "定金商品";
          break;
      }
    }

    loadImage(Commons.getGoodsPoster(widget.goodsData?.fileJson),
        (ui.Image image) {
      temp(image.width);
      bg = image;
    });

    return RepaintBoundary(
      key: repaintKey,
      child: Obx(() {
        if (temp.value == 0) {
          return Container();
        }
        return CustomPaint(
          size: const Size(150, 120),
          painter: GoodsPaint(_price, _addressTypeStr, bg),
        );
      }),
    );

    /*
    return RepaintBoundary(
      key: repaintKey,
      child: Container(
          width: 250,
          height: 200,
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Text("哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈哈"))
                ],
              )
              // Row(
              //   mainAxisSize: MainAxisSize.min,
              //   crossAxisAlignment: CrossAxisAlignment.center,
              //   children: [
              //     const Text(
              //       "￥",
              //       style: TextStyle(fontSize: 12, color: Colors.red),
              //       // style: context.t11.color_red(context),
              //     ),
              //     Text(
              //       _price,
              //       style: context.t16.color_red(context),
              //     ),
              //     const SizedBox(width: 4),
              //     Text(
              //       _addressTypeStr,
              //       style:
              //           context.t12.color_black(context).copyWith(fontSize: 10),
              //     )
              //   ],
              // ),
              // Container(
              //   child: DSImage.network(
              //     Commons.getGoodsPoster(widget.goodsData?.fileJson),
              //     // "https://img2.baidu.com/it/u=413000896,573867553&fm=26&fmt=auto",
              //     fit: BoxFit.cover,
              //     height: 90,
              //     width: 230,
              //   ),
              // )
            ],
          )),
    );

     */
  }

  /// 获取企业分享内容
  Widget getShareMerchantView() {
    String headImage = (widget.merchantData?.merchant?.bgUrls ?? []).isNotEmpty
        ? widget.merchantData!.merchant!.bgUrls![0]
        : "";
    loadImage(headImage, (ui.Image image) async {
      bg = image;
      temp(image.width);
    });

    return RepaintBoundary(
      key: repaintKey,
      child: Obx(() {
        if (temp.value == 0) {
          return Container();
        }
        return CustomPaint(
          size: const Size(150, 120),
          painter: MerchantPaintView(
              bg,
              widget.merchantData?.merchant?.name ?? "",
              "${widget.merchantData?.merchant?.tagName ?? ""} | 热度${widget.merchantData?.merchant?.hot ?? 0}",
              widget.merchantData?.merchant?.addr ?? ""),
        );
      }),

      // child: RepaintBoundary(
      //   key: repaintKey,
      //   child: Transform.scale(
      //     scale: 0.5,
      //     child: Stack(
      //       alignment: Alignment.bottomLeft,
      //       children: [
      //         DSImage.network(
      //           headImage,
      //           fit: BoxFit.cover,
      //           width: 250,
      //           height: 200,
      //         ),
      //         Padding(
      //           padding: const EdgeInsets.only(left: 5, bottom: 5),
      //           child: Column(
      //             mainAxisSize: MainAxisSize.min,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Text(
      //                 widget.merchantData?.merchant?.name ?? "",
      //                 style: context.t14.color_white(context),
      //               ),
      //               Text(
      //                 "${widget.merchantData?.merchant?.tagName ?? ""} | 热度${widget.merchantData?.merchant?.hot ?? 0}",
      //                 style: context.t12
      //                     .color_white(context)
      //                     .copyWith(fontSize: 10),
      //               ),
      //               Row(
      //                 children: [
      //                   Flexible(
      //                       child: Text(
      //                     widget.merchantData?.merchant?.addr ?? "",
      //                     style: context.t12
      //                         .color_white(context)
      //                         .copyWith(fontSize: 10),
      //                   ))
      //                 ],
      //               )
      //             ],
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }

  /// 获取商品分享数据
  void getGoodsShareData() {
    final _shareController = Get.put(ShareController());

    final _userController = Get.find<UserController>();

    final goods = widget.goodsData;
    if (goods != null) {
      final param = ShareProductEntity(
        code: goods.code,
        eventCode: goods.code,
        merchantCode: goods.merchant!.code,
        userId: goods.merchant?.role == "-1"
            ? _userController.userInfo.id
            : goods.merchant?.userId ?? "",
        clerkCode: _userController.userInfo.code,
      );
      _shareController.getShareProduct(
          type: ShareType.product,
          path: SharePath.mini,
          model: param,
          callBack: (ShareCallbackEntity result) async {
            shareConfig = result;
            setState(() {});
          });
    }
  }

  /// 获取企业分享数据
  void getMerchantShareData() {
    final merchant = widget.merchantData;
    if (merchant != null) {
      final param = ShareMerchantEntity(
        merchantCode: merchant.merchant?.code ?? "",
        userId: merchant.role == "-1"
            ? _userController.userInfo.id
            : merchant.merchant?.userId ?? "",
      );
      _shareController.getShareMerchant(
          type: ShareType.merchant,
          path: SharePath.mini,
          model: param,
          callBack: (ShareCallbackEntity result) async {
            shareConfig = result;
          });
    }
  }

  /// 获取直播分享数据
  void getLiveShareData() {
    final live = widget.liveMerchantInfo;
    if (live != null) {
      final param = ShareLiveEntity(
        roomId: (widget.chatroomInfo?.id ?? 0).toString(),
        channelCode: widget.merchantCode,
        merchantCode: live.merchant?.code ?? "",
        userId: live.role == "-1"
            ? _userController.userInfo.id
            : live.merchant?.userId ?? "",
        clerkCode: _userController.userInfo.code,
      );
      _shareController.getShareLive(
          type: ShareType.pullLive,
          path: SharePath.poster,
          model: param,
          callBack: (ShareCallbackEntity result) async {
            shareConfig = result;
          });
    }
  }

  /// 获取名片分享数据
  void getCardShareData() {
    final cardData = widget.cardInfoResponseData;
    if (cardData != null) {
      final param = ShareCardEntity(
        merchantCode: cardData.merchantCode ?? "",
        userId: cardData.role == -1
            ? _userController.userInfo.id
            : cardData.userId ?? "",
        clerkCode: cardData.clerkId,
      );
      _shareController.getShareCard(
          type: ShareType.clerk,
          path: SharePath.mini,
          model: param,
          callBack: (ShareCallbackEntity result) async {
            shareConfig = result;
          });
    }
  }

  /// 获取动态分享数据
  void getNewsShareData() {
    final news = widget.news;
    if (news != null) {
      final param = ShareDynamicEntity(
        merchantCode: news.merchantCode,
        userId: _userController.userInfo.id,
        newsId: news.id,
      );
      _shareController.getShareDynamic(
          type: ShareType.clerk,
          path: SharePath.mini,
          model: param,
          callBack: (ShareCallbackEntity result) async {
            shareConfig = result;
          });
    }
  }

  /// 点击
  void click(ShareTypes types) {
    switch (types) {
      case ShareTypes.cardShop:
        shareCardShop();
        break;
      case ShareTypes.post:
        sharePoster();
        break;
      case ShareTypes.wechat:
        shareWechat();
        break;
      case ShareTypes.moments:
        shareMoments();
        break;
      case ShareTypes.link:
        shareLink();
        break;
      case ShareTypes.team:
        shareTeam();
        break;
      case ShareTypes.msg:

        /// 短信
        // TODO: Handle this case.
        break;
    }
  }

  /// 分享名片商城
  void shareCardShop() {
    String title = widget.cardInfoResponseData?.blessing ??
        "${widget.cardInfoResponseData?.merchantName} ${widget.cardInfoResponseData?.name ?? ""}的名片，请惠存";
    String image = widget.cardInfoResponseData?.merchantHeadimg ?? "";
    ShareUtil().shareMiniProgram(
      webPageUrl: shareConfig.webPageUrl!,
      userName: shareConfig.userName!,
      title: title,
      image: image,
    );
  }

  /// 分享海报
  void sharePoster() {
    switch (action) {
      case 0:
        Get.toNamed<dynamic>(SharePageKeys.goodsPost, arguments: {
          "action": 0,
          "data": widget.goodsData,
          "shareData": shareConfig
        });
        break;
      case 1:
        Get.toNamed<dynamic>(SharePageKeys.merchantPost, arguments: {
          "action": 1,
          "data": widget.merchantData?.merchant?.code ?? "",
          "shareData": shareConfig
        });
        break;
      case 2:
        Get.toNamed<dynamic>(SharePageKeys.livePoster, arguments: {
          "data": widget.chatroomInfo,
          "merchant": widget.liveMerchantInfo,
          "shareData": shareConfig
        });
        break;
      case 3:
        Get.toNamed<dynamic>(SharePageKeys.merchantPost, arguments: {
          "action": 3,
          "data": widget.cardInfoResponseData?.merchantCode ?? "",
          "clerkId": widget.cardInfoResponseData?.clerkId ?? "",
          "shareData": shareConfig
        });
        break;
    }
  }

  /// 分享会话
  void shareWechat() async {
    switch (action) {
      case 0:
      case 1:
      case 3:
        if (shareConfig.webPageUrl != null && shareConfig.userName != null) {
          RenderRepaintBoundary boundary = repaintKey.currentContext!
              .findRenderObject() as RenderRepaintBoundary;
          double dpr = 250 / MediaQuery.of(context).size.width * 3;
          dpr = window.devicePixelRatio;
          var image = await boundary.toImage(pixelRatio: dpr);
          final byteData = await image.toByteData(format: ImageByteFormat.png);

          // await ImageGallerySaver.saveImage(byteData!.buffer.asUint8List());

          ShareUtil().shareMiniProgram(
            webPageUrl: shareConfig.webPageUrl!,
            userName: shareConfig.userName!,
            title: action == 0
                ? widget.goodsData?.title ?? ""
                : action == 1
                    ? widget.merchantData?.merchant?.name ?? ""
                    : widget.cardInfoResponseData?.blessing ??
                        "${widget.cardInfoResponseData?.merchantName} ${widget.cardInfoResponseData?.name ?? ""}的名片，请惠存",
            source: byteData!.buffer.asUint8List(),
          );
        }
        break;
      case 2:
      case 4:
        String title = action == 2
            ? "${widget.chatroomInfo?.description ?? ""}的直播间,快来看!"
            : action == 3
                ? widget.cardInfoResponseData?.merchantName ?? ""
                : widget.news?.merchant?.name ?? "";
        String image = action == 2
            ? widget.chatroomInfo?.bgUrl ?? ""
            : action == 3
                ? widget.cardInfoResponseData?.headimg ?? ""
                : widget.news?.poster ?? widget.news?.merchant?.headimg ?? "";
        ShareUtil().shareMiniProgram(
          webPageUrl: shareConfig.webPageUrl!,
          userName: shareConfig.userName!,
          title: title,
          image: image,
        );
        break;
      case 5:
        ShareUtil().shareImage(
          image: widget.imageUrl,
        );
        break;
    }
  }

  /// 分享朋友圈
  void shareMoments() {
    switch (action) {
      case 0:
        ShareUtil().shareLink(
            link: shareConfig.link ?? "",
            title: widget.goodsData?.title ?? "",
            image: Commons.getGoodsPoster(widget.goodsData?.fileJson),
            scene: WXScene.TIMELINE);
        break;
      case 1:
        ShareUtil().shareLink(
            link: shareConfig.link ?? "",
            title: widget.merchantData?.merchant?.name ?? "",
            image: widget.merchantData?.merchant?.headimg ?? "",
            scene: WXScene.TIMELINE);
        break;
      case 2:
        ShareUtil().shareLink(
            link: shareConfig.link ?? "",
            title: "${widget.chatroomInfo?.description ?? ""}的直播间,快来看!",
            image: widget.chatroomInfo?.bgUrl ?? "",
            scene: WXScene.TIMELINE);
        break;
      case 3:
        ShareUtil().shareLink(
          link: shareConfig.link!,
          title: widget.cardInfoResponseData?.blessing ??
              "${widget.cardInfoResponseData?.merchantName} ${widget.cardInfoResponseData?.name ?? ""}的名片，请惠存",
          image: widget.cardInfoResponseData?.headimg ?? "",
          scene: WXScene.TIMELINE,
        );
        break;
      case 4:
        ShareUtil().shareLink(
          link: shareConfig.link ?? "",
          title: widget.news?.introduce ?? "",
          image: widget.news?.poster ?? widget.news?.merchant?.headimg ?? "",
          scene: WXScene.TIMELINE,
        );
        break;
      case 5:
        ShareUtil().shareImage(
          image: widget.imageUrl,
          scene: WXScene.TIMELINE,
        );
        break;
    }
  }

  /// 分享链接
  void shareLink() {
    switch (action) {
      case 0:
        ShareUtil().shareLink(
          link: shareConfig.link ?? "",
          title: widget.goodsData?.title ?? "",
          image: Commons.getGoodsPoster(widget.goodsData?.fileJson),
        );
        break;
      case 1:
        ShareUtil().shareLink(
          link: shareConfig.link ?? "",
          title: widget.merchantData?.merchant?.name ?? "",
          image: widget.merchantData?.merchant?.headimg ?? "",
        );
        break;
      case 2:
        ShareUtil().shareLink(
          link: shareConfig.link ?? "",
          title: "${widget.chatroomInfo?.description ?? ""}的直播间,快来看!",
          image: widget.chatroomInfo?.bgUrl ?? "",
        );
        break;
      case 3:
        ShareUtil().shareLink(
          link: shareConfig.webPageUrl!,
          title: widget.cardInfoResponseData?.blessing ??
              "${widget.cardInfoResponseData?.merchantName} ${widget.cardInfoResponseData?.name ?? ""}的名片，请惠存",
          image: widget.cardInfoResponseData?.headimg ?? "",
        );
        break;
      case 4:
        ShareUtil().shareLink(
          link: shareConfig.link ?? "",
          title: widget.news?.introduce ?? "",
          image: widget.news?.poster ?? widget.news?.merchant?.headimg ?? "",
        );
        break;
    }
  }

  /// 分享企业组
  void shareTeam() {}

  /// 商品企业群
  void showGoodsTeam() {}

  /// 企业企业群
  void showMerchantTeam() {}

  /// 直播企业群
  void showLiveTeam() {}

  /// 名片企业群
  void showCardTeam() {}
}

///
class MerchantPaintView extends CustomPainter {
  ///
  const MerchantPaintView(this.image, this.txt1, this.txt2, this.txt3);

  ///
  final ui.Image image;

  ///
  final String txt1, txt2, txt3;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
        Rect.fromPoints(Offset.zero, Offset(size.width, size.height)),
        Paint()..color = Colors.black);

    final rect = Rect.fromPoints(Offset.zero, Offset(size.width, size.height));

    canvas.drawImageRect(
        image,
        Rect.fromPoints(
          Offset.zero,
          Offset(image.width.toDouble(), image.height.toDouble()),
          // Offset(size.width, size.height),
        ),
        rect,
        Paint());

    var textPainter = TextPainter(
      text: TextSpan(children: [
        TextSpan(
            text: txt1 + "\n",
            style: const TextStyle(color: Colors.white, fontSize: 8)),
        TextSpan(
            text: txt2 + "\n",
            style: const TextStyle(color: Colors.white, fontSize: 6)),
        TextSpan(
            text: txt3,
            style: const TextStyle(color: Colors.white, fontSize: 6)),
      ]),
      textDirection: TextDirection.ltr,
      textWidthBasis: TextWidthBasis.longestLine,
    )..layout(minWidth: size.width, maxWidth: size.width);
    textPainter.paint(canvas, Offset(5, size.height - textPainter.height - 5));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

///
class GoodsPaint extends CustomPainter {
  ///
  GoodsPaint(this.price, this.tag, this.image);

  final String price;
  final String tag;
  final ui.Image image;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
        Rect.fromPoints(Offset.zero, Offset(size.width, size.height)),
        Paint()..color = Colors.white);

    var textPainter = TextPainter(
      text: TextSpan(children: [
        TextSpan(
            text: "￥$price  ",
            style: const TextStyle(color: Colors.red, fontSize: 10)),
        TextSpan(
            text: tag,
            style: const TextStyle(color: Colors.black, fontSize: 8)),
      ]),
      textDirection: TextDirection.ltr,
      textWidthBasis: TextWidthBasis.longestLine,
    )..layout(minWidth: size.width, maxWidth: size.width);
    textPainter.paint(canvas, Offset.zero);

    Rect rect = Rect.fromCenter(
        center: Offset(size.width / 2, (size.height - textPainter.height) / 2),
        width: size.width,
        height: size.height - textPainter.height);

    rect = Rect.fromPoints(
        Offset(0, textPainter.height), Offset(size.width, size.height));

    canvas.drawImageRect(
        image,
        Rect.fromPoints(Offset.zero,
            Offset(image.width.toDouble(), image.height.toDouble())),
        rect,
        Paint());
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
