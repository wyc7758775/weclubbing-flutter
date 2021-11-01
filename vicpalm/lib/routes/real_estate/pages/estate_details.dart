import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_header.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/bindings/real_estate_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';

export 'package:com_weclubbing_vicpalm/routes/real_estate/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/real_estate/bindings/real_estate_binding.dart';

/// 房地产
@GetXRouteGetPage(
    name: RealEstatePageKeys.realEstateHouseDetails, binding: RealEstateBinding)
class EstateDetails extends StatefulWidget {
  ///
  const EstateDetails({Key? key}) : super(key: key);

  @override
  _EstateDetailsState createState() => _EstateDetailsState();
}

class _EstateDetailsState extends State<EstateDetails> {
  final headerOffset = 0.0.obs;

  final headerIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        body: CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: MerchantHeaderDelegate(
                minHeight: MediaQueryData.fromWindow(window).padding.top + 45,
                minWidget: getNav(),
                maxHeight: MediaQuery.of(context).size.width,
                maxWidget: getHeader(),
                changeBack: (value, offset) {
                  headerOffset(offset);
                },
              ),
            ),
            SliverToBoxAdapter(
              child: getEstateMessage(),
            ),
            SliverToBoxAdapter(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 100),
                child: Row(
                  children: [
                    Expanded(
                        child: Container(
                      height: 1,
                      color: DSColors.black9,
                    )),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                      "项目详情",
                      style: TextStyle(
                          fontSize: 16,
                          color: DSColors.black3,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Expanded(
                        child: Container(
                      height: 1,
                      color: DSColors.black9,
                    )),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: getEstateProject(),
            ),
          ],
        ));
  }

  Widget getNav() {
    return Container(
      padding:
          EdgeInsets.only(top: MediaQueryData.fromWindow(window).padding.top),
      child: Obx(() {
        double opacity = headerOffset.value <= MediaQuery.of(context).size.width
            ? headerOffset.value / MediaQuery.of(context).size.width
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
            Row(
              children: [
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
                          color: opacity == 1 ? DSColors.black : DSColors.white,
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

  Widget getHeader() {
    return Obx(() {
      double opacity = headerOffset.value <= MediaQuery.of(context).size.width
          ? headerOffset.value / MediaQuery.of(context).size.width
          : 1;

      // final company = merchantInfo.merchant;
      // if (company == null) {
      //   return Container(
      //     height: 270,
      //   );
      // }

      return Opacity(
        opacity: 1 - opacity,
        child: Container(
          color: DSColors.color_F8,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              DSSwipe(
                autoPlay: false,
                styles: DSSwipeStyles(
                  containerStyles: DSSwipeContainerStyles(
                    height: MediaQuery.of(context).size.width,
                  ),
                  indicatorStyles: DSSwipeIndicatorStyles(
                    width: 4,
                    height: 4,
                  ),
                ),
                children: [
                  Image.network(
                    CardCommon.squareImage,
                    height: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover,
                  ),
                  Image.network(
                    CardCommon.squareImage,
                    height: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover,
                  ),
                  Image.network(
                    CardCommon.squareImage,
                    height: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover,
                  ),
                  Image.network(
                    CardCommon.squareImage,
                    height: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover,
                  ),
                ],
                /*
                children: (company.albumBg ?? []).asMap().keys.map((index) {
                  final String url = company.albumBg![index].toString();
                  return Image.network(
                    url,
                    height: 270,
                    fit: BoxFit.cover,
                    scale: 1 - index / 10,
                  );
                }).toList(),

                 */
              ),
              Positioned(
                  bottom: 12,
                  child: SizedBox(
                    height: 20,
                    child: Obx(() {
                      return Wrap(
                        spacing: 16,
                        children: [
                          DSTouchable(
                            onPress: () {
                              headerIndex(0);
                            },
                            child: Container(
                              width: 40,
                              height: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: headerIndex.value == 0
                                    ? DSColors.primaryColor
                                    : DSColors.white.withOpacity(0.5),
                              ),
                              child: Center(
                                child: Text(
                                  "VR看房",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: headerIndex.value == 0
                                        ? DSColors.white
                                        : DSColors.black3,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          DSTouchable(
                            onPress: () {
                              headerIndex(0);
                            },
                            child: Container(
                              width: 40,
                              height: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: headerIndex.value == 1
                                    ? DSColors.primaryColor
                                    : DSColors.white.withOpacity(0.5),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.play_arrow,
                                    size: 10,
                                    color: DSColors.black3,
                                  ),
                                  Text(
                                    "视频",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: headerIndex.value == 1
                                          ? DSColors.white
                                          : DSColors.black3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          DSTouchable(
                            onPress: () {
                              headerIndex(2);
                            },
                            child: Container(
                              width: 40,
                              height: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: headerIndex.value == 2
                                    ? DSColors.primaryColor
                                    : DSColors.white.withOpacity(0.5),
                              ),
                              child: Center(
                                child: Text(
                                  "图片",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: headerIndex.value == 2
                                        ? DSColors.white
                                        : DSColors.black3,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ))
            ],
          ),
        ),
      );
    });
  }

  Widget getEstateMessage() {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 15, bottom: 25),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(8), bottomRight: Radius.circular(8)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("￥",
                      style: TextStyle(
                          fontSize: 14, color: DSColors.color_FF6300)),
                  Text("5000",
                      style: TextStyle(
                          fontSize: 24, color: DSColors.color_FF6300)),
                ],
              ),
              Text(
                "距结束仅剩",
                style: TextStyle(fontSize: 12, color: DSColors.black3),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: DSColors.color_FF6300.withOpacity(0.3),
                ),
                child: Text(
                  "分享成交赚佣¥10",
                  style: TextStyle(fontSize: 10, color: DSColors.color_FF6300),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "已售682",
                style: TextStyle(color: DSColors.black6, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  "万安胜天广场定金券万安胜天广场定金券万安胜天广场定金券",
                  style: TextStyle(
                      color: DSColors.black3, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              Icon(
                Icons.check_circle_outline,
                size: 10,
                color: DSColors.black6,
              ),
              const SizedBox(width: 4),
              Text(
                "定金商品",
                style: TextStyle(color: DSColors.black6, fontSize: 11),
              ),
              const SizedBox(
                width: 16,
              ),
              Icon(
                Icons.check_circle_outline,
                size: 10,
                color: DSColors.black6,
              ),
              const SizedBox(width: 4),
              Text(
                "定金商品",
                style: TextStyle(color: DSColors.black6, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(
            height: 27,
          ),
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 3),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: DSColors.black6.withOpacity(0.3)),
                child: Text(
                  "END",
                  style: TextStyle(
                      fontWeight: FontWeight.w900, color: DSColors.black6),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "商品将在2020年05月09日 10:14:00结束",
                style: TextStyle(color: DSColors.black3, fontSize: 11),
              )
            ],
          ),
          const SizedBox(
            height: 14,
          ),
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 3),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: DSColors.black6.withOpacity(0.3)),
                child: Text(
                  "不可退款",
                  style: TextStyle(fontSize: 10, color: DSColors.black6),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "此商品是定金商品，购买后不支持退款",
                style: TextStyle(color: DSColors.black3, fontSize: 11),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget getEstateProject() {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 26, bottom: 24),
      decoration: BoxDecoration(
          color: DSColors.white, borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                  child: Text(
                "万安胜天广场",
                style: TextStyle(color: DSColors.black3, fontSize: 18),
              )),
              Container(
                margin: const EdgeInsets.only(left: 4),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                child: Text(
                  "在售",
                  style: TextStyle(color: DSColors.color_FF6300, fontSize: 10),
                ),
              )
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
              spacing: 12,
              children: ["南北朝向", "精品住宅", "城市花园", "108建筑面积", "人气楼盘"].map((item) {
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: DSColors.black6.withOpacity(0.3),
                  ),
                  child: Text(
                    item,
                    style: TextStyle(color: DSColors.black6, fontSize: 10),
                  ),
                );
              }).toList()),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: DSColors.primaryColor,
                ),
                child: Text(
                  "首付",
                  style: TextStyle(color: DSColors.white, fontSize: 12),
                ),
              ),
              const SizedBox(width: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "¥1.08万",
                    style: TextStyle(color: DSColors.red, fontSize: 20),
                  ),
                  Text(
                    "起",
                    style: TextStyle(color: DSColors.black3, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 15,
                color: DSColors.black3,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  "广西壮族自治区南宁市良庆区五象大道399号龙光国际广场2号楼13楼1330",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
