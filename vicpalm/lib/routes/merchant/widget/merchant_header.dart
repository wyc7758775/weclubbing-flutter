import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/pages/merchant_details.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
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
  }) : super(key: key) {
    if (merchantInfo.merchant?.template?.templateCode != "estate") {
      maxHeight(400);
    }
  }

  /// 企业实体
  final CompanyInfo merchantInfo;

  /// 企业详情工具类
  final MerchantDetailsHelper helper;

  /// 企业数据控制器
  final controller = Get.find<CompanyController>();

  /// 最大高
  final maxHeight = 350.0.obs;

  /// 是否展示简介
  final showDetail = false.obs;

  /// 最大组件，企业头背景的key，用于计算高度
  final GlobalKey headerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SliverPersistentHeader(
          pinned: true,
          delegate: MerchantHeaderDelegate(
              maxWidget: getHeader(),
              minHeight: MediaQueryData.fromWindow(window).padding.top + 45,
              minWidget: getNav(context),
              maxHeight: maxHeight.value,
              changeBack: (value, offset) {
                helper.headerOffset(offset);
              }));
    });
  }

  /// 导航
  Widget getNav(BuildContext context) {
    return Container(
      padding:
          EdgeInsets.only(top: MediaQueryData.fromWindow(window).padding.top),
      child: Obx(() {
        double opacity = helper.headerOffset.value <= maxHeight.value
            ? helper.headerOffset.value / (maxHeight.value)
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
                Container(
                  margin: const EdgeInsets.only(left: 10, right: 12),
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                      color: opacity == 1
                          ? DSColors.white
                          : DSColors.black.withOpacity(0.5)),
                  child: DSIcon(
                    icon: Iconfont.iconShareBack,
                    size: 20,
                    color: opacity == 1 ? DSColors.black : DSColors.white,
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

            double y = map["y"]! +
                helper.headerOffset.value -
                map["height"]! -
                MediaQueryData.fromWindow(window).padding.top -
                10;

            if (helper.scrollController.position.maxScrollExtent <
                y + MediaQuery.of(context).size.height) {
              y = helper.scrollController.position.maxScrollExtent;
            }

            helper.scrollController.animateTo(y,
                duration: const Duration(seconds: 1), curve: Curves.ease);
          }
          helper.tabIndex(i);
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DSText(
              data: titles[i],
              style: TextStyle(
                  fontSize: 18,
                  color: helper.tabIndex.value == i
                      ? DSColors.color_27292B
                      : DSColors.color_858C96,
                  fontWeight: FontWeight.bold),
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
      double opacity = helper.headerOffset.value <= maxHeight.value
          ? helper.headerOffset.value / maxHeight.value
          : 1;
      return Opacity(
        opacity: opacity,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            list[0],
            const SizedBox(
              width: 24,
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
      double opacity = helper.headerOffset.value <= maxHeight.value
          ? helper.headerOffset.value / maxHeight.value
          : 1;

      final company = merchantInfo.merchant;
      if (company == null) {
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
                Positioned(left: 0, right: 0, top: 250, child: getEstateIntro())
              else
                Positioned(
                    left: 0, right: 0, top: 250, child: getMerchantIntro()),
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

    final intro = merchantInfo.merchant?.intro ?? "";
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.only(left: 16, right: 16),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    headImage,
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                    child: Column(
                  children: [
                    Row(
                      children: [
                        Flexible(
                            child: Text(
                          name,
                          style: TextStyle(
                              color: DSColors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        )),
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(
                              vertical: 3, horizontal: 6),
                          decoration: BoxDecoration(
                              color: DSColors.black3,
                              borderRadius: BorderRadius.circular(20)),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star,
                                color: DSColors.yellow_600,
                                size: 15,
                              ),
                              Text(
                                shortName,
                                style: TextStyle(
                                    fontSize: 10, color: DSColors.yellow_600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        Text(
                          tagName,
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 12),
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
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 12),
                        ),
                      ],
                    )
                  ],
                ))
              ],
            ),
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(width: 1, color: DSColors.color_F8)),
            ),
            child: Row(
              children: [
                Expanded(
                    child: Text(
                  "简介:$intro",
                  maxLines: showDetail.value ? null : 1,
                  style: TextStyle(color: DSColors.black9),
                )),
                DSTouchable(
                    onPress: () {
                      showDetail(!showDetail.value);
                      getHeaderHeight();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7),
                      child: Icon(
                        showDetail.value
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        size: 20,
                        color: DSColors.black9,
                      ),
                    ))
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 普通企业首页简介
  Widget getMerchantIntro() {
    final headImage = (merchantInfo.merchant?.bgUrls ?? []).isNotEmpty
        ? merchantInfo.merchant!.bgUrls![0]
        : "";

    final name = merchantInfo.merchant?.name ?? "";

    final follow = "${merchantInfo.merchant?.followCount ?? 0}关注";

    final tagName = merchantInfo.merchant?.tagNameBig ?? "";

    // final shortName = merchantInfo.merchant?.shortName ?? "";

    return Container(
      color: DSColors.color_F8,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      height: 130,
      child: Column(
        children: [
          Container(
            height: 84,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(8), topLeft: Radius.circular(8)),
              color: DSColors.white,
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Image.network(headImage,
                      width: 40, height: 40, fit: BoxFit.cover),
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
                                      fontSize: 14,
                                      color: DSColors.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 2, horizontal: 3),
                                decoration: BoxDecoration(
                                    color: DSColors.color_FFB74D,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(20))),
                                child: const DSText(
                                  data: "智控",
                                  style: TextStyle(fontSize: 8),
                                ),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              DSText(
                                data: tagName,
                                style: TextStyle(
                                    fontSize: 10, color: DSColors.black6),
                              ),
                              const SizedBox(
                                width: 15,
                              ),
                              DSText(
                                data: "$follow关注",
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
          Container(
            height: 1,
            color: DSColors.color_E5,
            child: Row(),
          ),
          Container(
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(8),
                  bottomLeft: Radius.circular(8)),
              color: DSColors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                DSTouchable(
                  onPress: () {
                    controller
                        .collectionMerchant(
                            merchantCode: merchantInfo.merchant?.code ?? "",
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
                      Icon(
                        helper.isFavorites.value
                            ? Icons.favorite
                            : Icons.favorite_outline,
                        color: helper.isFavorites.value
                            ? DSColors.red
                            : DSColors.black6,
                        size: 20,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      DSText(
                        data: "收藏企业",
                        style: TextStyle(
                            color: helper.isFavorites.value
                                ? DSColors.red
                                : DSColors.black6,
                            fontSize: 12),
                      )
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {},
                  child: Row(
                    children: [
                      Icon(
                        Icons.phone_in_talk_outlined,
                        color: DSColors.black6,
                        size: 20,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      DSText(
                        data: "致电联系",
                        style: TextStyle(color: DSColors.black6, fontSize: 12),
                      )
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {},
                  child: Row(
                    children: [
                      DSText(
                        data: "企业展示",
                        style: TextStyle(color: DSColors.black6, fontSize: 12),
                      ),
                      Icon(
                        Icons.keyboard_arrow_right,
                        color: DSColors.black6,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 获取实际最大高度
  void getHeaderHeight() {
    final temp = headerKey.currentContext!.findRenderObject() as RenderBox;
    maxHeight(temp.size.height);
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
