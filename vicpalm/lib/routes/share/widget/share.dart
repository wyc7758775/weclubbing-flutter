import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_card_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_live_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_merchant_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_product_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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
  static void shareLive(
      {required ChatroomInfo chatroomInfo,
      required MerchantInfo liveMerchantInfo}) {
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
    );
  }

  /// 分享图片
  static void shareImage() {}
}

///
class ShareDialog extends StatelessWidget {
  ///
  ShareDialog({
    Key? key,
    this.goodsData,
    this.merchantData,
    this.chatroomInfo,
    this.liveMerchantInfo,
    this.cardInfoResponseData,
    required this.action,
    required this.types,
  }) : super(key: key);

  /// 分享类型对话框
  final List<ShareTypes> types;

  /// 分享内容 0,商品，1，企业，2直播间,3,名片
  final int action;

  /// 商品数据
  final GetGoodsInfoResponseData? goodsData;

  /// 企业数据
  final CompanyInfo? merchantData;

  /// 直播间数据
  final ChatroomInfo? chatroomInfo;

  /// 直播间的企业数据
  final MerchantInfo? liveMerchantInfo;

  /// 名片数据
  final CardInfoResponseData? cardInfoResponseData;

  ///
  final GlobalKey repaintKey = GlobalKey();

  late BuildContext _context;

  final _shareController = Get.put(ShareController());

  ///用户信息
  final _userController = Get.find<UserController>();

  final temp = 0.obs;

  late ui.Image bg;

  @override
  Widget build(BuildContext context) {
    _context = context;
    const shareData = {
      ShareTypes.cardShop: {
        "title": "名片商城",
        "icon": "assets/images/share/sharePoster@3x.png"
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
              Positioned(right: 400, child: getShareView()),
            ],
          ),
        ),
      ),
    );
  }

  /// 获取分享的截图？
  Widget getShareView() {
    if (action == 0) {
      return getShareGoodsView();
    } else if (action == 1) {
      return getShareMerchantView();
    } else if (action == 2) {
      return getShareLiveView();
    } else if (action == 3) {
      return getShareCardView();
    } else {
      return Container();
    }
  }

  /// 读取图片信息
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

  /// 获取商品分享内容
  Widget getShareGoodsView() {
    int? minDamagePrice;
    int? maxDamagePrice;
    int minPrice = (goodsData?.product?.skus ?? []).isNotEmpty
        ? ((goodsData?.product?.skus ?? [])[0].price ?? 0)
        : 0;
    int maxPrice = 0;

    for (final GetGoodsInfoResponseDataProductSkus sku
        in goodsData?.product?.skus ?? []) {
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
    if (goodsData?.product?.typeCode != null) {
      switch (goodsData?.product?.typeCode) {
        case "service":
          _addressTypeStr = "到店商品";
          break;
        case "logistics":
          _addressTypeStr = "物流商品";
          if (goodsData?.addressType == "user") {
            _addressTypeStr = "物流商品";
          } else if (goodsData?.addressType == "merchant") {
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

    return SizedBox(
        width: 240,
        child: RepaintBoundary(
          key: repaintKey,
          child: Container(
            padding: const EdgeInsets.only(bottom: 12),
            color: Colors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "￥",
                      style: TextStyle(fontSize: 12, color: Colors.red),
                      // style: _context.t11.color_red(_context),
                    ),
                    Text(
                      _price,
                      style: _context.t16.color_red(_context),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _addressTypeStr,
                      style: _context.t12
                          .color_black(_context)
                          .copyWith(fontSize: 10),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Image.network(
                  Commons.getGoodsPoster(goodsData?.fileJson),
                  fit: BoxFit.fitHeight,
                  height: 200,
                )
              ],
            ),
          ),
        ));
  }

  /// 获取企业分享内容
  Widget getShareMerchantView() {
    final headImage = (merchantData?.merchant?.bgUrls ?? []).isNotEmpty
        ? merchantData!.merchant!.bgUrls![0]
        : "";

    loadImage(headImage, (ImageInfo info) {
      temp(info.image.width);
      bg = info.image;
    });

    return SizedBox(
      width: 240,
      child: RepaintBoundary(
        key: repaintKey,
        child: Obx(() {
          if (temp.value == 0) {
            return Container();
          }
          return Container(
            width: 240,
            child: AspectRatio(
              aspectRatio: 1.2,
              child: CustomPaint(
                painter: MerchantPaintView(
                    bg,
                    merchantData?.merchant?.name ?? "",
                    "${merchantData?.merchant?.tagName ?? ""} | 热度${merchantData?.merchant?.hot ?? 0}",
                    merchantData?.merchant?.addr ?? ""),
              ),
            ),
          );
        }),
        /*
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            AspectRatio(
              aspectRatio: 1.2,
              child: DSImage.network(
                headImage,
                fit: BoxFit.fill,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 5, bottom: 5),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    merchantData?.merchant?.name ?? "",
                    style: _context.t14.color_white(_context),
                  ),
                  Text(
                    "${merchantData?.merchant?.tagName ?? ""} | 热度${merchantData?.merchant?.hot ?? 0}",
                    style: _context.t12
                        .color_white(_context)
                        .copyWith(fontSize: 10),
                  ),
                  Row(
                    children: [
                      Flexible(
                          child: Text(
                        merchantData?.merchant?.addr ?? "",
                        style: _context.t12
                            .color_white(_context)
                            .copyWith(fontSize: 10),
                      ))
                    ],
                  )
                ],
              ),
            ),
          ],
        ),

         */
      ),
    );
  }

  /// 直播间分享内容
  Widget getShareLiveView() {
    final headImage = (merchantData?.merchant?.bgUrls ?? []).isNotEmpty
        ? merchantData!.merchant!.bgUrls![0]
        : "";

    loadImage(headImage, (ImageInfo info) {
      temp(info.image.width);
      bg = info.image;
    });

    return SizedBox(
      width: 240,
      child: RepaintBoundary(
        key: repaintKey,
        child: Obx(() {
          if (temp.value == 0) {
            return Container();
          }
          return SizedBox(
            width: 240,
            child: AspectRatio(
              aspectRatio: 1.2,
              child: DSImage.network(
                headImage,
                fit: BoxFit.fill,
              ),
            ),
          );
        }),
      ),
    );
  }

  ///
  Widget getShareCardView() {
    final headImage = (merchantData?.merchant?.bgUrls ?? []).isNotEmpty
        ? merchantData!.merchant!.bgUrls![0]
        : "";

    loadImage(headImage, (ImageInfo info) {
      temp(info.image.width);
      bg = info.image;
    });

    return SizedBox(
      width: 240,
      child: RepaintBoundary(
        key: repaintKey,
        child: Obx(() {
          if (temp.value == 0) {
            return Container();
          }
          return SizedBox(
            width: 240,
            child: AspectRatio(
              aspectRatio: 1.2,
              child: DSImage.network(
                headImage,
                fit: BoxFit.fill,
              ),
            ),
          );
        }),
      ),
    );
  }

  /// 获取商品分享数据
  void getGoodsShareData(ShareTypes types) {
    final _shareController = Get.put(ShareController());

    final _userController = Get.find<UserController>();

    final goods = goodsData;
    if (goods != null) {
      final param = ShareProductEntity(
        code: goodsData!.code,
        eventCode: goodsData!.code,
        merchantCode: goodsData!.merchant!.code,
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
            switch (types) {
              case ShareTypes.post:
                showGoodsPost(result);
                break;
              case ShareTypes.wechat:
                showGoodsWechat(result);
                break;
              case ShareTypes.moments:
                showGoodsMoments(result);
                break;
              case ShareTypes.link:
                showGoodsLink(result);
                break;
              case ShareTypes.team:
                showGoodsTeam();
                break;
            }
          });
    }
  }

  /// 获取企业分享数据
  void getMerchantShareData(ShareTypes types) {
    final merchant = merchantData;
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
            switch (types) {
              case ShareTypes.post:
                showMerchantPost(result);
                break;
              case ShareTypes.wechat:
                showMerchantWechat(result);
                break;
              case ShareTypes.moments:
                showMerchantMoments(result);
                break;
              case ShareTypes.link:
                showMerchantLink(result);
                break;
              case ShareTypes.team:
                showMerchantTeam();
                break;
            }
          });
    }
  }

  /// 获取直播分享数据
  void getLiveShareData(ShareTypes types) {
    final live = liveMerchantInfo;
    if (live != null) {
      final param = ShareLiveEntity(
        roomId: (chatroomInfo?.id ?? 0).toString(),
        channelCode: (live.merchant?.channel ?? 0).toString(),
        merchantCode: live.merchant?.code ?? "",
        userId: liveMerchantInfo?.role == "-1"
            ? _userController.userInfo.id
            : liveMerchantInfo?.merchant?.userId ?? "",
        clerkCode: _userController.userInfo.code,
      );
      _shareController.getShareLive(
          type: ShareType.pullLive,
          path: SharePath.mini,
          model: param,
          callBack: (ShareCallbackEntity result) async {
            switch (types) {
              case ShareTypes.post:
                showLivePost(result);
                break;
              case ShareTypes.wechat:
                showLiveWechat(result);
                break;
              case ShareTypes.moments:
                showLiveMoments(result);
                break;
              case ShareTypes.link:
                showLiveLink(result);
                break;
              case ShareTypes.team:
                showLiveTeam();
                break;
            }
          });
    }
  }

  ///
  void getCardShareData(ShareTypes types) {
    final cardData = cardInfoResponseData;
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
            switch (types) {
              case ShareTypes.cardShop:
                showCardPost(result);
                break;
              case ShareTypes.post:
                showLivePost(result);
                break;
              case ShareTypes.wechat:
                showLiveWechat(result);
                break;
              case ShareTypes.moments:
                showLiveMoments(result);
                break;
              case ShareTypes.link:
                showLiveLink(result);
                break;
              case ShareTypes.team:
                showLiveTeam();
                break;
            }
          });
    }
  }

  ///
  void click(ShareTypes types) {
    switch (action) {
      case 0:
        getGoodsShareData(types);
        break;
      case 1:
        getMerchantShareData(types);
        break;
      case 2:
        getLiveShareData(types);
        break;
      case 3:
        getCardShareData(types);
        break;
    }
  }

  /// 商品海报
  void showGoodsPost(ShareCallbackEntity result) {
    Get.toNamed<dynamic>(SharePageKeys.goodsPost,
        arguments: {"action": 0, "data": goodsData, "shareData": result});
  }

  /// 企业海报
  void showMerchantPost(ShareCallbackEntity result) {
    Get.toNamed<dynamic>(SharePageKeys.merchantPost, arguments: {
      "action": 1,
      "data": merchantData?.merchant?.code ?? "",
      "shareData": result
    });
  }

  /// 直播海报
  void showLivePost(ShareCallbackEntity result) {
    Get.toNamed<dynamic>(SharePageKeys.livePoster, arguments: {
      "data": chatroomInfo,
      "merchant": liveMerchantInfo,
      "shareData": result
    });
  }

  /// 名片海报
  void showCardPost(ShareCallbackEntity result) {
    Get.toNamed<dynamic>(SharePageKeys.merchantPost, arguments: {
      "action": 3,
      "data": cardInfoResponseData?.merchantCode ?? "",
      "clerkId": cardInfoResponseData?.clerkId ?? "",
      "shareData": result
    });
  }

  /// 商品对话
  void showGoodsWechat(ShareCallbackEntity result) async {
    if (result.webPageUrl != null && result.userName != null) {
      RenderRepaintBoundary boundary = repaintKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 1.0);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      ShareUtil().shareMiniProgram(
        webPageUrl: result.webPageUrl!,
        userName: result.userName!,
        title: goodsData?.title ?? "",
        source: byteData!.buffer.asUint8List(),
      );
    }
  }

  /// 企业对话
  void showMerchantWechat(ShareCallbackEntity result) async {
    if (result.webPageUrl != null && result.userName != null) {
      RenderRepaintBoundary boundary = repaintKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 1.0);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      final uInt8List = byteData!.buffer.asUint8List();

      // final temp = await FlutterImageCompress.compressWithList(
      //   uInt8List,
      //   minHeight: 500,
      //   minWidth: 500,
      //   quality: 50,
      //   rotate: 0,
      // );

      ShareUtil().shareMiniProgram(
        webPageUrl: result.webPageUrl!,
        userName: result.userName!,
        title: merchantData?.merchant?.name ?? "",
        // image:
        //     "https://img2.baidu.com/it/u=1906506861,3140533721&fm=26&fmt=auto"
        source: uInt8List,
      );
    }
  }

  /// 直播对话
  void showLiveWechat(ShareCallbackEntity result) {}

  /// 名片对话
  void showCardWechat() {}

  /// 商品朋友圈
  void showGoodsMoments(ShareCallbackEntity result) {
    ShareUtil().shareLink(
        link: result.link ?? "",
        title: goodsData?.title ?? "",
        scene: WXScene.TIMELINE);
  }

  /// 企业朋友圈
  void showMerchantMoments(ShareCallbackEntity result) {
    ShareUtil().shareLink(
        link: result.link ?? "",
        title: merchantData?.merchant?.name ?? "",
        scene: WXScene.TIMELINE);
  }

  /// 直播朋友圈
  void showLiveMoments(ShareCallbackEntity result) {
    ShareUtil().shareLink(
        link: result.link ?? "",
        title: chatroomInfo?.name ?? "",
        scene: WXScene.TIMELINE);
  }

  /// 名片朋友圈
  void showCardLive(ShareCallbackEntity result) {
    ShareUtil().shareLink(
      link: result.webPageUrl!,
      title: merchantData?.merchant?.name ?? "",
      scene: WXScene.TIMELINE,
    );
  }

  /// 商品链接
  void showGoodsLink(ShareCallbackEntity result) {
    ShareUtil().shareLink(
      link: result.link ?? "",
      title: goodsData?.title ?? "",
    );
  }

  /// 企业链接
  void showMerchantLink(ShareCallbackEntity result) {
    ShareUtil().shareLink(
      link: result.link ?? "",
      title: merchantData?.merchant?.name ?? "",
    );
  }

  /// 直播链接
  void showLiveLink(ShareCallbackEntity result) {
    ShareUtil().shareLink(
      link: result.link ?? "",
      title: chatroomInfo?.name ?? "",
    );
  }

  /// 名片商城
  void showCardShop(ShareCallbackEntity result) async {
    if (result.webPageUrl != null && result.userName != null) {
      RenderRepaintBoundary boundary = repaintKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 1.0);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      final uInt8List = byteData!.buffer.asUint8List();
      ShareUtil().shareMiniProgram(
        webPageUrl: result.webPageUrl!,
        userName: result.userName!,
        title: merchantData?.merchant?.name ?? "",
        source: uInt8List,
      );
    }
  }

  /// 名片链接
  void showCardLink(ShareCallbackEntity result) {
    ShareUtil().shareLink(
      link: result.webPageUrl!,
      title: merchantData?.merchant?.name ?? "",
    );
  }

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
    final rect = Rect.fromCenter(
        center: Offset(size.width / 2, size.height / 2),
        width: size.width,
        height: size.height);
    canvas.drawImageRect(
        image,
        Rect.fromPoints(Offset.zero,
            Offset(image.width.toDouble(), image.height.toDouble())),
        rect,
        Paint());

    var textPainter = TextPainter(
      text: TextSpan(children: [
        TextSpan(
            text: txt1 + "\n",
            style: const TextStyle(color: Colors.white, fontSize: 12)),
        TextSpan(
            text: txt2 + "\n",
            style: const TextStyle(color: Colors.white, fontSize: 10)),
        TextSpan(
            text: txt3,
            style: const TextStyle(color: Colors.white, fontSize: 10)),
      ]),
      textDirection: TextDirection.ltr,
      textWidthBasis: TextWidthBasis.longestLine,
    )..layout(minWidth: size.width, maxWidth: size.width);
    textPainter.paint(canvas, Offset(0, size.height - textPainter.height));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
