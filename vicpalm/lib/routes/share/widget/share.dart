import 'dart:math';
import 'dart:typed_data';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_merchant_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_product_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:path/path.dart';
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
}

/// 分享对话框
class Share {
  ///
  static void show({
    List<ShareTypes>? types,
    int action = 0,
    String? code,
    GetGoodsInfoResponseData? goodsData,
    CompanyInfoMerchant? merchantData,
    ChatroomInfo? chatroomInfo,
    MerchantInfo? liveMerchantInfo,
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
    ));
  }

  /// 分享商品
  static void shareGoods({required GetGoodsInfoResponseData data}) {
    show(action: 0, goodsData: data);
  }

  /// 分享企业
  static void shareMerchant({required CompanyInfoMerchant merchantData}) {
    show(action: 1, merchantData: merchantData);
  }

  /// 分享名片
  static void shareCard({required String cardCode}) {
    show(action: 2);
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
  final CompanyInfoMerchant? merchantData;

  /// 直播间数据
  final ChatroomInfo? chatroomInfo;

  /// 直播间的企业数据
  final MerchantInfo? liveMerchantInfo;

  ///
  final GlobalKey repaintKey = GlobalKey();

  late BuildContext _context;

  @override
  Widget build(BuildContext context) {
    _context = context;
    const shareData = {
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
              Positioned(right: 500, child: getShareView()),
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
    } else {
      return Container();
    }
  }

  /// 获取商品分享图片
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

  void getGoodsShareData(ShareTypes types) {
    ///分享参数拼接控制器,先放这里测试一下，急用测试
    final _shareController = Get.put(ShareController());

    ///用户信息
    final _userController = Get.find<UserController>();

    final goods = goodsData;
    if (goods != null) {
      final param = ShareProductEntity(
        code: goodsData!.code,
        eventCode: goodsData!.code,
        merchantCode: goodsData!.merchant!.code,
        userId: _userController.userInfo.id,
        clerkCode: _userController.userInfo.code,
      );
      _shareController.getShareProduct(
          type: ShareType.product,
          path: SharePath.mini,
          model: param,
          callBack: (ShareCallbackEntity result) async {
            switch (types) {
              case ShareTypes.wechat:
                showGoodsWechat(result);
                break;
            }
          });
    }
  }

  void getMerchantShareData(ShareTypes types) {
    ///分享参数拼接控制器,先放这里测试一下，急用测试
    final _shareController = Get.put(ShareController());

    ///用户信息
    final _userController = Get.find<UserController>();

    final goods = goodsData;
    if (goods != null) {
      // final param = ShareMerchantEntity(
      //   code: goodsData!.code,
      //   eventCode: goodsData!.code,
      //   merchantCode: goodsData!.merchant!.code,
      //   userId: _userController.userInfo.id,
      //   clerkCode: _userController.userInfo.code,
      // );
      // _shareController.getShareMerchant(
      //     type: ShareType.product,
      //     path: SharePath.mini,
      //     model: param,
      //     callBack: (ShareCallbackEntity result) async {
      //       switch (types) {
      //         case ShareTypes.wechat:
      //           showGoodsWechat(result);
      //           break;
      //       }
      //     });
    }
  }

  void getLiveShareData(ShareTypes types) {}

  void getCardShareData(ShareTypes types) {}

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

    switch (types) {
      case ShareTypes.post:
        if (action == 0) {
          showGoodsPost();
        } else if (action == 1) {
          showMerchantPost();
        } else if (action == 2) {
          showLivePost();
        } else if (action == 3) {
          showCardPost();
        }
        break;
      case ShareTypes.wechat:
        if (action == 0) {
        } else if (action == 1) {
          showMerchantWechat();
        } else if (action == 2) {
          showLiveWechat();
        } else if (action == 3) {
          showCardWechat();
        }
        break;
      case ShareTypes.moments:
        if (action == 0) {
          showGoodsMoments();
        } else if (action == 1) {
          showMerchantMoments();
        } else if (action == 2) {
          showLiveMoments();
        } else if (action == 3) {
          showCardLive();
        }
        break;
      case ShareTypes.link:
        if (action == 0) {
          showGoodsLink();
        } else if (action == 1) {
          showMerchantLink();
        } else if (action == 2) {
          showLiveLink();
        } else if (action == 3) {
          showCardLink();
        }
        break;
      case ShareTypes.team:
        if (action == 0) {
          showGoodsTeam();
        } else if (action == 1) {
          showMerchantTeam();
        } else if (action == 2) {
          showLiveTeam();
        } else if (action == 2) {
          showCardTeam();
        }
        break;
    }
  }

  /// 商品海报
  void showGoodsPost() {
    Get.toNamed<dynamic>(SharePageKeys.goodsPost,
        arguments: {"action": 0, "data": goodsData});
  }

  /// 企业海报
  void showMerchantPost() {
    Get.toNamed<dynamic>(SharePageKeys.merchantPost,
        arguments: {"action": 1, "data": merchantData?.code ?? ""});
  }

  /// 直播海报
  void showLivePost() {
    Get.toNamed<dynamic>(SharePageKeys.livePoster,
        arguments: {"data": chatroomInfo, "merchant": liveMerchantInfo});
  }

  /// 名片海报
  void showCardPost() {}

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
  void showMerchantWechat() {}

  /// 直播对话
  void showLiveWechat() {}

  /// 名片对话
  void showCardWechat() {}

  /// 商品朋友圈
  void showGoodsMoments() {}

  /// 企业朋友圈
  void showMerchantMoments() {}

  /// 直播朋友圈
  void showLiveMoments() {}

  /// 名片朋友圈
  void showCardLive() {}

  /// 商品链接
  void showGoodsLink() {}

  /// 企业链接
  void showMerchantLink() {}

  /// 直播链接
  void showLiveLink() {}

  /// 名片链接
  void showCardLink() {}

  /// 商品企业群
  void showGoodsTeam() {}

  /// 企业企业群
  void showMerchantTeam() {}

  /// 直播企业群
  void showLiveTeam() {}

  /// 名片企业群
  void showCardTeam() {}
}
