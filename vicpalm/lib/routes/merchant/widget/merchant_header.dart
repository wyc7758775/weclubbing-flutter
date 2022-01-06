import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/pages/merchant_details.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_type_image.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';

/// 企业头
class MerchantHeader extends StatelessWidget {
  ///
  MerchantHeader({
    Key? key,
    required this.merchantInfo,
    required this.helper,
  }) : super(key: key);

  ///
  double maxHeight = 350;

  /// 企业实体
  final CompanyInfo merchantInfo;

  /// 企业详情工具类
  final MerchantDetailsHelper helper;

  /// 企业数据控制器
  final controller = Get.find<CompanyController>();

  /// 是否展示简介
  final showDetail = false.obs;

  @override
  Widget build(BuildContext context) {
    helper.isFavorites(merchantInfo.merchant?.isFavorites == 1);
    return SliverPinnedPersistentHeader(
        delegate: MySliverPinnedPersistentHeaderDelegate(
            maxExtentProtoType: getHeader(),
            minExtentProtoType: getNav(context),
            changeBack: (value, offset, height) {
              maxHeight = height;
              helper.headerOffset(offset);
            }));
  }

  /// 导航
  Widget getNav(BuildContext context) {
    return Container(
      padding:
          EdgeInsets.only(top: MediaQueryData.fromWindow(window).padding.top),
      height: MediaQueryData.fromWindow(window).padding.top + 50,
      child: Obx(() {
        double opacity = helper.headerOffset.value <= maxHeight
            ? helper.headerOffset.value / (maxHeight)
            : 1;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: Container(
                margin: const EdgeInsets.only(left: 12, right: 30),
                width: 32,
                height: 32,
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
            if (merchantInfo.merchant?.template?.templateCode == "estate")
              getTabBar(context),
            Row(
              children: [
                if (merchantInfo.merchant?.template?.templateCode == "estate")
                  DSTouchable(
                    onPress: () {
                      controller
                          .collectionMerchant(
                              merchantCode: merchantInfo.merchant?.code ?? "",
                              collection: !helper.isFavorites.value)
                          .then((value) {
                        if (value) {
                          helper.isFavorites(!helper.isFavorites.value);
                        }
                      });
                    },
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
                        child: Obx(() {
                          return DSIcon(
                            icon: helper.isFavorites.value
                                ? Icons.favorite
                                : Icons.favorite_border,
                            size: 20,
                            color: opacity == 1
                                ? (helper.isFavorites.value
                                    ? DSColors.yellow_600
                                    : DSColors.black)
                                : (helper.isFavorites.value
                                    ? DSColors.yellow_600
                                    : DSColors.white),
                          );
                        }),
                      ),
                    ),
                  )
                else
                  DSTouchable(
                    onPress: () {
                      Get.toNamed<dynamic>(GoodsPageKeys.shoppingCartPage);
                    },
                    child: DSBadge(
                      content: Get.find<ShoppingCartController>().count,
                      child: Container(
                        width: 32,
                        height: 32,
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
                            color:
                                opacity == 1 ? DSColors.black : DSColors.white,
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
                      Share.shareMerchant(merchantData: merchantInfo);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(left: 10, right: 12),
                    width: 32,
                    height: 32,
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
  Widget getTabBar(BuildContext context) {
    final List<String> titles = ["房产项目", "资讯"];

    final List<Widget> list = [];

    for (int i = 0; i < titles.length; i++) {
      list.add(DSTouchable(
        onPress: () {
          if (i == 0) {
            helper.scrollController.animateTo(0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.ease);
          } else {
            if (helper.tabIndex.value == 1) {
              return;
            }

            final map = helper.getNewsY();

            double y = map["height"]!;

            // double y = map["y"]! +
            //     helper.headerOffset.value -
            //     map["height"]! -
            //     MediaQueryData.fromWindow(window).padding.top -
            //     10;

            // if (helper.scrollController.position.maxScrollExtent <
            //     y + MediaQuery.of(context).size.height) {
            //   y = helper.scrollController.position.maxScrollExtent;
            // }

            helper.scrollController.animateTo(y,
                duration: const Duration(seconds: 1), curve: Curves.ease);
          }
          helper.tabIndex(i);
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              titles[i],
              style: TextStyle(
                fontSize: 17,
                color: helper.tabIndex.value == i
                    ? DSColors.primaryColor
                    : DSColors.color_858C96,
              ),
            ),
            if (helper.tabIndex.value == i)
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

    return Obx(() {
      double opacity = helper.headerOffset.value <= maxHeight
          ? helper.headerOffset.value / maxHeight
          : 1;
      return Opacity(
        opacity: opacity,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            list[0],
            const SizedBox(
              width: 32,
            ),
            list[1],
          ],
        ),
      );
    });
  }

  /// 企业头背景
  Widget getHeader() {
    return Obx(() {
      double opacity = helper.headerOffset.value <= maxHeight
          ? helper.headerOffset.value / maxHeight
          : 1;

      final company = merchantInfo.merchant;
      if (company == null || (company.albumBg ?? []).isEmpty) {
        return Container(
          height: 270,
        );
      }

      return Opacity(
        opacity: 1 - opacity,
        child: Container(
          color: DSColors.color_F8,
          child: Stack(
            children: [
              DSSwipe(
                autoPlay: false,
                styles: DSSwipeStyles(
                  containerStyles: DSSwipeContainerStyles(
                    height: 270,
                  ),
                  indicatorStyles: DSSwipeIndicatorStyles(
                    width: 4,
                    height: 4,
                  ),
                ),
                children: (company.albumBg ?? []).asMap().keys.map((index) {
                  final String url = company.albumBg![index].toString();
                  return Image.network(
                    url,
                    height: 270,
                    fit: BoxFit.cover,
                    scale: 1 - index / 10,
                  );
                }).toList(),
              ),
              if (merchantInfo.merchant?.template?.templateCode == "estate")
                getEstateIntro()
              else
                getMerchantIntro(),
            ],
          ),
        ),
      );
    });
  }

  /// 房地产首页简介
  Widget getEstateIntro() {
    final headImage = (merchantInfo.merchant?.bgUrls ?? []).isNotEmpty
        ? merchantInfo.merchant!.bgUrls![0]
        : "";

    final name = merchantInfo.merchant?.name ?? "";

    final follow = "${merchantInfo.merchant?.followCount ?? 0}关注";

    final tagName = merchantInfo.merchant?.tagName ?? "";

    final shortName = merchantInfo.merchant?.shortName ?? "";

    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, top: 240),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(alignment: Alignment.topRight, children: [
        Container(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  headImage,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                  child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                          child: Text(
                        name,
                        style: TextStyle(
                            color: DSColors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      )),
                      Opacity(
                        opacity: 0,
                        child: MerchantTypeImage(
                          merchantType:
                              merchantInfo.merchant?.merchantType ?? "",
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      Text(
                        tagName,
                        style: TextStyle(color: DSColors.black9, fontSize: 12),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 10,
                        width: 1,
                        color: DSColors.black9,
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Text(
                        follow,
                        style: TextStyle(color: DSColors.black9, fontSize: 12),
                      ),
                    ],
                  )
                ],
              ))
            ],
          ),
        ),
        MerchantTypeImage(
          merchantType: merchantInfo.merchant?.merchantType ?? "",
        )
      ]),
    );
  }

  /// 普通企业首页简介
  Widget getMerchantIntro() {
    final headImage = (merchantInfo.merchant?.bgUrls ?? []).isNotEmpty
        ? merchantInfo.merchant!.bgUrls![0]
        : "";

    final name = merchantInfo.merchant?.name ?? "";

    final follow = "${merchantInfo.merchant?.followCount ?? 0}关注";

    final tagName = merchantInfo.merchant?.tagName ?? "";

    // final shortName = merchantInfo.merchant?.shortName ?? "";

    return Container(
      margin: const EdgeInsets.only(top: 240, left: 12, right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: DSColors.white,
      ),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            width: 0.5, color: DSColors.borderColor))),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Image.network(headImage,
                            width: 40, height: 40, fit: BoxFit.cover),
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.only(left: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      name,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: DSColors.black3,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Opacity(
                                    opacity: 0,
                                    child: MerchantTypeImage(
                                        merchantType: (merchantInfo
                                                        .companyStatus
                                                        ?.official ==
                                                    1 &&
                                                merchantInfo.merchant
                                                        ?.merchantType ==
                                                    "merchant")
                                            ? "official"
                                            : merchantInfo
                                                    .merchant?.merchantType ??
                                                ""),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  Text(
                                    tagName,
                                    style: TextStyle(
                                        fontSize: 12, color: DSColors.black6),
                                  ),
                                  const SizedBox(width: 16),
                                  Text(
                                    follow,
                                    style: TextStyle(
                                        fontSize: 12, color: DSColors.black6),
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
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (Get.find<UserController>().userInfo.merchantCode !=
                        merchantInfo.merchant?.code)
                      DSTouchable(
                        onPress: () {
                          controller
                              .collectionMerchant(
                                  merchantCode:
                                      merchantInfo.merchant?.code ?? "",
                                  collection: !helper.isFavorites.value)
                              .then((value) {
                            if (value) {
                              helper.isFavorites(!helper.isFavorites.value);
                              if (helper.isFavorites.value) {
                                DSToast.show(text: "已收藏");
                              } else {
                                DSToast.show(text: "已取消收藏");
                              }
                            }
                          });
                        },
                        child: Row(
                          children: [
                            helper.isFavorites.value
                                ? Image.asset(
                                    "assets/images/merchant/icon_merchant_favorites.png",
                                    width: 20,
                                  )
                                : Image.asset(
                                    "assets/images/icon_like.png",
                                    width: 20,
                                  ),
                            const SizedBox(width: 4),
                            Text(
                              helper.isFavorites.value ? "已收藏" : "收藏企业",
                              style: TextStyle(
                                  color: helper.isFavorites.value
                                      ? DSColors.red
                                      : DSColors.black6,
                                  fontSize: 13),
                            )
                          ],
                        ),
                      ),
                    DSTouchable(
                      onPress: () async {
                        launch("tel:${merchantInfo.merchant?.phone ?? ''}");
                      },
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/icon_call.png",
                            width: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "致电联系",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 13),
                          )
                        ],
                      ),
                    ),
                    DSTouchable(
                      onPress: () {
                        Get.toNamed<dynamic>(CompanyPageKeys.merchantNewsList,
                            arguments: merchantInfo.merchant?.code ?? "");
                      },
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/icon_earth.png",
                            width: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "企业展示",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          MerchantTypeImage(
            merchantType:
                (merchantInfo.merchant?.tagCodeBig ?? "").contains("official")
                    ? "official"
                    : merchantInfo.merchant?.merchantType ?? "",
          ),
        ],
      ),
    );
  }
}

///
class MerchantHeaderDelegate extends SliverPersistentHeaderDelegate {
  /// 最小高度
  final double minHeight;

  /// 最大高度
  final double maxHeight;

  /// 最小组件
  final Widget minWidget;

  /// 最大组件
  final Widget maxWidget;

  /// 高度变化回调
  final Function(double opacity, double offset)? changeBack;

  ///
  MerchantHeaderDelegate(
      {required this.minHeight,
      required this.maxHeight,
      required this.maxWidget,
      required this.minWidget,
      this.changeBack});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double opacity =
        shrinkOffset / maxExtent >= 1 ? 1 : shrinkOffset / maxExtent;

    if (changeBack != null) {
      changeBack!(opacity, shrinkOffset);
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value:
          opacity == 1 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: Container(
        color: DSColors.white,
        height: maxExtent,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
                left: 0, right: 0, top: 0, height: maxExtent, child: maxWidget),
            Positioned(
                left: 0, right: 0, top: 0, height: minExtent, child: minWidget)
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

///
class MySliverPinnedPersistentHeaderDelegate
    extends SliverPinnedPersistentHeaderDelegate {
  ///
  MySliverPinnedPersistentHeaderDelegate({
    required Widget minExtentProtoType,
    required Widget maxExtentProtoType,
    required this.changeBack,
  }) : super(
          minExtentProtoType: minExtentProtoType,
          maxExtentProtoType: maxExtentProtoType,
        );

  /// 高度变化回调
  final Function(double opacity, double offset, double height)? changeBack;

  @override
  Widget build(BuildContext context, double shrinkOffset, double? minExtent,
      double maxExtent, bool overlapsContent) {
    final double opacity =
        shrinkOffset / maxExtent >= 1 ? 1 : shrinkOffset / maxExtent;
    if (changeBack != null) {
      changeBack!(opacity, shrinkOffset, maxExtent);
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value:
          opacity == 1 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: Container(
        color: DSColors.white,
        height: maxExtent,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
                left: 0,
                right: 0,
                top: 0,
                // height: maxExtent,
                child: maxExtentProtoType),
            Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: minExtent,
                child: minExtentProtoType),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(SliverPinnedPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}
