import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/bindings/real_estate_binding.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/constants/page_keys.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 房产项目主页
@GetXRouteGetPage(
    name: RealEstatePageKeys.realEstateHome, binding: RealEstateBinding)
class RealEstateHome extends StatefulWidget {
  ///
  const RealEstateHome({Key? key}) : super(key: key);

  @override
  _RealEstateHomeState createState() => _RealEstateHomeState();
}

class _RealEstateHomeState extends State<RealEstateHome> {
  final offset = 0.0.obs;

  final maxHeight = 1.0.obs;

  final currentIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      body: CustomScrollView(
        slivers: [
          SliverPinnedPersistentHeader(
            delegate: MySliverPinnedPersistentHeaderDelegate(
                maxExtentProtoType: getHeader(),
                minExtentProtoType: getNav(),
                offset: offset,
                maxHeight: maxHeight),
          ),
          SliverToBoxAdapter(
            child: Container(
              height: 1000,
              color: Colors.grey,
              child: Column(
                children: [
                  DSFilePicker(
                    max: 2,
                    fileType: FileType.video,
                    addBuilder:
                        (BuildContext context, Size size, Function action) {
                      return DSTouchable(
                        onPress: () {
                          action();
                        },
                        child: Container(
                          width: 300,
                          height: 300,
                          color: Colors.blue,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 导航
  Widget getNav() {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Obx(() {
        double opacity = offset.value / maxHeight.value;
        return Row(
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
            getTabBar(),
            Row(
              children: [
                DSTouchable(
                  onPress: () {},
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
                      child: DSIcon(
                        icon: Icons.star_border,
                        size: 20,
                        color: opacity == 1 ? DSColors.black : DSColors.white,
                      ),
                    ),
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
        );
      }),
    );
  }

  /// 标题栏tabBar
  Widget getTabBar() {
    // return Obx(() {
    final List<String> titles = ["房产项目", "资讯"];

    final List<Widget> list = [];

    for (int i = 0; i < titles.length; i++) {
      list.add(DSTouchable(
        onPress: () {
          currentIndex(i);
        },
        child: Column(
          children: [
            DSText(
              data: titles[i],
              style: TextStyle(
                  fontSize: 18,
                  color: currentIndex.value == i
                      ? DSColors.color_27292B
                      : DSColors.color_858C96,
                  fontWeight: FontWeight.bold),
            ),
            if (currentIndex.value == i)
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
      double opacity = offset.value / maxHeight.value;
      return Opacity(
        opacity: opacity,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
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
        ),
      );
    });
  }

  Widget getHeader() {
    final images = [CardCommon.longImage, CardCommon.squareImage];
    return Obx(() {
      return Opacity(
        opacity: 1 - offset.value / maxHeight.value,
        child: DSSwipe(
          styles: DSSwipeStyles(
            containerStyles: DSSwipeContainerStyles(
              height: 270,
            ),
            indicatorStyles: DSSwipeIndicatorStyles(
              width: 4,
              height: 4,
            ),
          ),
          children: images.asMap().keys.map((index) {
            final String url = images[index].toString();
            return Image.network(
              url,
              height: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
              scale: 1 - index / 10,
            );
          }).toList(),
        ),
      );
    });
  }
}

///
class MySliverPinnedPersistentHeaderDelegate
    extends SliverPinnedPersistentHeaderDelegate {
  ///
  MySliverPinnedPersistentHeaderDelegate({
    required Widget minExtentProtoType,
    required Widget maxExtentProtoType,
    required this.offset,
    required this.maxHeight,
  }) : super(
          minExtentProtoType: minExtentProtoType,
          maxExtentProtoType: maxExtentProtoType,
        );

  ///
  final RxDouble offset;

  ///
  final RxDouble maxHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, double? minExtent,
      double maxExtent, bool overlapsContent) {
    final double opacity =
        shrinkOffset / maxExtent >= 1 ? 1 : shrinkOffset / maxExtent;

    offset(shrinkOffset);
    maxHeight(maxExtent);

    // return AnnotatedRegion<SystemUiOverlayStyle>(
    //   value:
    //       opacity == 1 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
    //   child: Container(
    //     height: maxExtent,
    //     color: Colors.white,
    //     alignment: Alignment.center,
    //     child: Stack(
    //       alignment: Alignment.center,
    //       children: [
    //         if (shrinkOffset <= maxExtent)
    //           Opacity(
    //             opacity: 1 - shrinkOffset / maxExtent,
    //             child: maxExtentProtoType,
    //           ),
    //         minExtentProtoType
    //       ],
    //     ),
    //   ),
    // );

    return SizedBox(
      height: maxExtent,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: maxExtent,
              child: maxExtentProtoType),
          Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: minExtent,
              child: minExtentProtoType)
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(SliverPinnedPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}

/*
///
class RealEstateHomeHeader extends SliverPersistentHeaderDelegate {
  /// 最小高度
  final double minHeight;

  /// 最大高度
  final double maxHeight;

  /// 商品编号
  final String goodsCode;

  ///
  RealEstateHomeHeader({
    required this.minHeight,
    required this.maxHeight,
    required this.goodsCode,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double opacity = shrinkOffset / (maxHeight - 50) >= 1
        ? 1
        : shrinkOffset / (maxHeight - 50);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value:
          opacity == 1 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: Container(
        height: maxHeight,
        color: Colors.white,
        alignment: Alignment.center,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (shrinkOffset <= maxHeight - 100)
              getSwiper(context, shrinkOffset),
            getNav(context, opacity),
            getTabBar(context, opacity),
          ],
        ),
      ),
    );
  } // 头部展示

  /// 商品轮播
  Widget getSwiper(BuildContext context, double shrinkOffset) {
    final images = [CardCommon.longImage, CardCommon.squareImage];

    return Opacity(
      opacity: 1 - shrinkOffset / maxHeight,
      child: Hero(
        tag: "null",
        child: DSSwipe(
          styles: DSSwipeStyles(
            containerStyles: DSSwipeContainerStyles(
              height: 650,
            ),
            indicatorStyles: DSSwipeIndicatorStyles(
              width: 4,
              height: 4,
            ),
          ),
          children: images.asMap().keys.map((index) {
            final String url = images[index].toString();
            return Image.network(
              url,
              height: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
              scale: 1 - index / 10,
            );
          }).toList(),
        ),
      ),
    );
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
                DSTouchable(
                  onPress: () {},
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
                      child: DSIcon(
                        icon: Icons.star_border,
                        size: 20,
                        color: opacity == 1 ? DSColors.black : DSColors.white,
                      ),
                    ),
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

  /// 标题栏tabBar
  Widget getTabBar(BuildContext context, double opacity) {
    return Obx(() {
      final List<String> titles = ["房产项目", "资讯"];

      final List<Widget> list = [];

      for (int i = 0; i < titles.length; i++) {
        list.add(DSTouchable(
          onPress: () {
            _goodsController.currentIndex = i;
          },
          child: Column(
            children: [
              DSText(
                data: titles[i],
                style: TextStyle(
                    fontSize: 18,
                    color: _goodsController.currentIndex == i
                        ? DSColors.color_27292B
                        : DSColors.color_858C96,
                    fontWeight: FontWeight.bold),
              ),
              if (_goodsController.currentIndex == i)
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

      return Positioned(
        top: MediaQuery.of(context).padding.top,
        child: Opacity(
          opacity: opacity,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                list[0],
                const SizedBox(
                  width: 24,
                ),
                list[1],
                const SizedBox(
                  width: 24,
                ),
                list[2],
              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) => true;
}


 */
