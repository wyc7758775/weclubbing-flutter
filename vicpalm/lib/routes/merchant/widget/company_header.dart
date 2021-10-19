import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';

/// 企业头部
class CompanyHeader extends SliverPersistentHeaderDelegate {
  /// 控制器
  final _companyController = Get.find<CompanyController>();

  /// 最小高度
  final double minHeight;

  /// 最大高度
  final double maxHeight;

  ///
  final String merchantCode;

  /// 收藏
  final isLike = false.obs;

  ///
  CompanyHeader({
    required this.minHeight,
    required this.maxHeight,
    required this.merchantCode,
  }) {
    isLike(_companyController.companyMap[merchantCode]?.merchant?.isFavorites ==
        1);
  }

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double opacity = shrinkOffset / (maxHeight - 50) >= 1
        ? 1
        : shrinkOffset / (maxHeight - 50);

    return Container(
      color: DSColors.color_F8,
      child: Container(
        color: Colors.white,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (shrinkOffset <= maxHeight - 100)
              getSwiper(context, shrinkOffset),
            getNav(context, opacity),
            if (shrinkOffset <= maxHeight - 100)
              Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: getCompanyMessage(shrinkOffset))
          ],
        ),
      ),
    );
  } // 头部展示

  /// 商品轮播
  Widget getSwiper(BuildContext context, double shrinkOffset) {
    return Opacity(
      opacity: 1 - shrinkOffset / maxHeight,
      child: Container(
        padding: const EdgeInsets.only(bottom: 130),
        child: Obx(() {
          final company = _companyController.companyMap[merchantCode]?.merchant;
          if (company == null) {
            return Container();
          }
          return DSSwipe(
            styles: DSSwipeStyles(
              containerStyles: DSSwipeContainerStyles(
                height: 300,
              ),
              indicatorStyles: DSSwipeIndicatorStyles(
                width: 4,
                height: 4,
              ),
            ),
            children: (company.albumBg ?? []).asMap().keys.map((index) {
              final String url = company.albumBg![index];
              return Image.network(
                url,
                height: 300,
                fit: BoxFit.cover,
                scale: 1 - index / 10,
              );
            }).toList(),
          );
        }),
      ),
    );
  }

  /// 企业信息
  Widget getCompanyMessage(double shrinkOffset) {
    return Obx(() {
      final company = _companyController.companyMap[merchantCode]?.merchant;
      if (company == null) {
        return Container();
      }
      return Opacity(
        opacity: 1 - shrinkOffset / maxHeight,
        child: Container(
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
                      topRight: Radius.circular(8),
                      topLeft: Radius.circular(8)),
                  color: DSColors.white,
                ),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      Image.network(
                        (company.bgUrls ?? []).isNotEmpty
                            ? company.bgUrls![0]
                            : "",
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.only(left: 6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  DSText(
                                    data: company.name,
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: DSColors.black,
                                        fontWeight: FontWeight.bold),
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
                                    data: company.tagNameBig,
                                    style: TextStyle(
                                        fontSize: 10, color: DSColors.black6),
                                  ),
                                  const SizedBox(
                                    width: 15,
                                  ),
                                  DSText(
                                    data: "${company.followCount}关注",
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
                        _companyController
                            .collectionMerchant(
                                merchantCode: merchantCode,
                                collection: !isLike.value)
                            .then((value) {
                          if (value) {
                            isLike(!isLike.value);
                            if (isLike.value) {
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
                            company.isFavorites == 1
                                ? Icons.favorite
                                : Icons.favorite_outline,
                            color: company.isFavorites == 1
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
                                color: company.isFavorites == 1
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
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 12),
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
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 12),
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
        ),
      );
    });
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
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                      color: opacity == 1
                          ? DSColors.white
                          : DSColors.black.withOpacity(0.5)),
                  child: DSIcon(
                    icon: Iconfont.iconShoppingCart,
                    size: 20,
                    color: opacity == 1 ? DSColors.black : DSColors.white,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 10, right: 12),
                  width: 30,
                  height: 30,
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
