import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/bindings/real_estate_binding.dart';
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

export 'package:com_weclubbing_vicpalm/routes/real_estate/bindings/real_estate_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/real_estate/constants/page_keys.dart';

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
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height / 3 * 2,
                    color: Colors.blue,
                  ),
                  TextField(),
                  SizedBox(
                    height: 80,
                  ),
                  // Container(
                  //   height: MediaQuery.of(context).size.height / 3 * 2,
                  //   color: Colors.blue,
                  // ),
                ],
              ),
            ),
          ),
          Container(
            height: 40,
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}

/*
class _RealEstateHomeState extends State<RealEstateHome> {
  /// 滚动头滑动高度
  final offset = 0.0.obs;

  /// 滚动头总高度
  final maxHeight = 1.0.obs;

  /// 滚动控制器
  final scroll = ScrollController();

  /// 展示索引，项目或者咨询
  final currentIndex = 0.obs;

  /// 是否展示项目简介
  final showDetail = false.obs;

  /// 房产项目索引
  final houseProjectIndex = 0.obs;

  /// 项目周边索引
  final houseProjectPeripheryIndex = 0.obs;

  /// 资讯标题key
  final GlobalKey newsKey = GlobalKey();
  final GlobalKey key2 = GlobalKey();
  final GlobalKey key3 = GlobalKey();

  /// 资讯标题Y
  double newsY = 0;

  @override
  void initState() {
    super.initState();
    scroll.addListener(() {
      print(scroll.position.maxScrollExtent);
    });

    // Future.delayed(const Duration(seconds: 1), () {
    //   final temp = key2.currentContext!.findRenderObject() as RenderBox;
    //
    //   final aa = temp.localToGlobal(Offset.zero).dy;
    //
    //   final temp1 = newsKey.currentContext!.findRenderObject() as RenderBox;
    //
    //   print(aa);
    // });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      body: Container(
        padding: EdgeInsets.only(
            bottom: MediaQueryData.fromWindow(window).padding.bottom),
        child: CustomScrollView(
          key: key2,
          controller: scroll,
          slivers: [
            /*
            SliverToBoxAdapter(
              child: DSTouchable(
                onPress: () {
                  final temp =
                      newsKey.currentContext!.findRenderObject() as RenderBox;

                  final y = temp.localToGlobal(Offset.zero).dy;

                  scroll.animateTo(y,
                      duration: const Duration(seconds: 1), curve: Curves.ease);
                },
                child: Container(
                  height: 200,
                  color: Colors.red,
                ),
              ),
            ),

             */

            /*
            SliverPinnedPersistentHeader(
              delegate: MySliverPinnedPersistentHeaderDelegate(
                  maxExtentProtoType: getHeader(),
                  minExtentProtoType: getNav(),
                  offset: offset,
                  maxHeight: maxHeight),
            ),

             */

            SliverPinnedPersistentHeader(
              delegate: MySliverPinnedPersistentHeaderDelegate(
                  maxExtentProtoType: getHeader(),
                  // minExtentProtoType: DSTouchable(
                  //   onPress: () {
                  //     final temp = newsKey.currentContext!.findRenderObject()
                  //         as RenderBox;
                  //
                  //     final y = temp.localToGlobal(Offset.zero).dy;
                  //
                  //     scroll.animateTo(y,
                  //         duration: const Duration(seconds: 1),
                  //         curve: Curves.ease);
                  //   },
                  //   child: Container(
                  //     height: 50 + MediaQuery.of(context).padding.top,
                  //     color: Colors.red,
                  //   ),
                  // ),
                  minExtentProtoType: getNav(),
                  offset: offset,
                  maxHeight: maxHeight),
            ),
            SliverToBoxAdapter(
              child: getSourceList(),
            ),
            SliverToBoxAdapter(
              child: getHouseProject(),
            ),
            SliverToBoxAdapter(
              child: getProjectPeriphery(),
            ),
            SliverToBoxAdapter(
              child: getGoodsList(),
            ),
            SliverToBoxAdapter(
              child: getHouseDocument(),
            ),
            SliverToBoxAdapter(
              child: getNewsListTitle(),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 200,
                color: Colors.blue,
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 200,
                color: Colors.yellow,
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 200,
                color: Colors.green,
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 200,
                color: Colors.orange,
              ),
            ),
          ],
        ),
        /*
        child: SingleChildScrollView(
          controller: scroll,
          child: Column(
            key: key2,
            children: [
              DSTouchable(
                onPress: () {
                  final temp =
                      newsKey.currentContext!.findRenderObject() as RenderBox;

                  final y = temp.localToGlobal(Offset.zero).dy;

                  scroll.animateTo(y,
                      duration: const Duration(seconds: 1), curve: Curves.ease);
                },
                child: Container(
                  height: 200,
                  color: Colors.red,
                ),
              ),
              Container(
                height: 200,
                color: Colors.blue,
              ),
              Container(
                height: 200,
                color: Colors.yellow,
              ),
              Container(
                height: 200,
                color: Colors.green,
              ),
              Container(
                height: 200,
                color: Colors.pink,
              ),
              // Container(
              //   key: newsKey,
              //   height: 200,
              //   color: Colors.red,
              // ),
              getNewsListTitle(),
              Container(
                height: 200,
                color: Colors.blue,
              ),
              Container(
                height: 200,
                color: Colors.yellow,
              ),
              Container(
                height: 200,
                color: Colors.green,
              ),
              Container(
                height: 200,
                color: Colors.pink,
              ),
            ],
          ),
        ),

         */
        /*
        child: CustomScrollView(
          controller: scroll,
          slivers: [
            SliverPinnedPersistentHeader(
              delegate: MySliverPinnedPersistentHeaderDelegate(
                  maxExtentProtoType: getHeader(),
                  minExtentProtoType: getNav(),
                  offset: offset,
                  maxHeight: maxHeight),
            ),
            SliverToBoxAdapter(
              child: getSourceList(),
            ),
            SliverToBoxAdapter(
              child: getHouseProject(),
            ),
            SliverToBoxAdapter(
              child: getProjectPeriphery(),
            ),
            SliverToBoxAdapter(
              child: getGoodsList(),
            ),
            SliverToBoxAdapter(
              child: getHouseDocument(),
            ),
            SliverToBoxAdapter(
              child: getNewsListTitle(),
            ),
            // SliverList(
            //     delegate: SliverChildBuilderDelegate((context, index) {
            //   // CompanyNewsItem
            //   return Container(
            //     height: 80,
            //     color: DSColors.primaryColor,
            //   );
            // }, childCount: 10))
          ],
        ),

         */
      ),
    );
  }

  /// 货源列表
  Widget getSourceList() {
    return Container(
      height: 80,
      margin: const EdgeInsets.only(left: 16, right: 16, top: 12),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
    );
  }

  /// 房产项目
  Widget getHouseProject() {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, top: 34),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "房产项目",
                style: TextStyle(
                  color: DSColors.black,
                  fontSize: 16,
                ),
              ),
              Text(
                "更多项目",
                style: TextStyle(color: DSColors.black9, fontSize: 12),
              ),
            ],
          ),
          Obx(() {
            List<String> temp = [
              CardCommon.squareImage,
              CardCommon.longImage,
              CardCommon.squareImage,
              CardCommon.longImage,
              CardCommon.squareImage,
              CardCommon.longImage,
            ];

            return Container(
              margin: const EdgeInsets.only(top: 13, bottom: 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.end,
                  children: temp.asMap().keys.map((index) {
                    return DSTouchable(
                      onPress: () {
                        houseProjectIndex(index);
                      },
                      child: Container(
                        margin: EdgeInsets.only(
                            left: index == 0
                                ? 0
                                : houseProjectIndex.value == index
                                    ? 16
                                    : 12,
                            right: index == temp.length - 1
                                ? 0
                                : houseProjectIndex.value == index
                                    ? 16
                                    : 12),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                              index == houseProjectIndex.value ? 8 : 4),
                          child: Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Image.network(
                                temp[index],
                                width:
                                    index == houseProjectIndex.value ? 80 : 64,
                                height:
                                    index == houseProjectIndex.value ? 60 : 46,
                                fit: BoxFit.cover,
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            );
          }),
          const SizedBox(height: 8),
          Container(
            padding:
                const EdgeInsets.only(left: 16, right: 16, top: 18, bottom: 22),
            decoration: BoxDecoration(
              color: DSColors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "万安·天健和府",
                        style: TextStyle(color: DSColors.black, fontSize: 14),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: DSColors.primaryColor),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      child: Text(
                        "首付",
                        style: TextStyle(color: DSColors.white, fontSize: 12),
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                      "￥1.08万",
                      style: TextStyle(color: DSColors.red, fontSize: 16),
                    ),
                    Text(
                      "起",
                      style: TextStyle(color: DSColors.black, fontSize: 10),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                        child: Row(
                      children: [
                        Text(
                          "类型",
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 14),
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        Text(
                          "住宅",
                          style: TextStyle(color: DSColors.black, fontSize: 14),
                        ),
                      ],
                    )),
                    Expanded(
                        child: Row(
                      children: [
                        Text(
                          "建筑面积",
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 14),
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        Text(
                          "117-147㎡",
                          style: TextStyle(color: DSColors.black, fontSize: 14),
                        ),
                      ],
                    ))
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      "户型",
                      style: TextStyle(color: DSColors.black9, fontSize: 14),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Text(
                      "2/3/4室",
                      style: TextStyle(color: DSColors.black, fontSize: 14),
                    )
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 20,
                      color: DSColors.black3,
                    ),
                    Expanded(
                        child: Text(
                      "广西壮族自治区南宁市良庆区五象大道399号龙光国际广场2号楼13楼1330",
                      style: TextStyle(color: DSColors.black, fontSize: 14),
                    )),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 项目周边
  Widget getProjectPeriphery() {
    return Container(
      margin: const EdgeInsets.only(top: 34, left: 16, right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "项目周边",
            style: TextStyle(fontSize: 16, color: DSColors.black),
          ),
          const SizedBox(
            height: 12,
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 120,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 244,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: DSColors.white,
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 40,
                  child: Obx(() {
                    List<String> temp = ["交通", "餐饮", "学校", "机构"];
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: temp.asMap().keys.map((index) {
                        return DSTouchable(
                            onPress: () {
                              houseProjectPeripheryIndex(index);
                            },
                            child: Column(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.bus_alert_outlined,
                                        color: index ==
                                                houseProjectPeripheryIndex.value
                                            ? DSColors.primaryColor
                                            : DSColors.black9,
                                        size: 20,
                                      ),
                                      Text(
                                        temp[index],
                                        style: TextStyle(
                                            color: index ==
                                                    houseProjectPeripheryIndex
                                                        .value
                                                ? DSColors.primaryColor
                                                : DSColors.black9,
                                            fontSize: 14),
                                      )
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 2,
                                  width: 20,
                                  color:
                                      index == houseProjectPeripheryIndex.value
                                          ? DSColors.primaryColor
                                          : null,
                                )
                              ],
                            ));
                      }).toList(),
                    );
                  }),
                ),
                Expanded(
                    child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  removeBottom: true,
                  child: ListView.builder(
                    itemCount: 3,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                        height: 70,
                        decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(color: DSColors.color_E5))),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "江滨南站",
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.black),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                Text(
                                  "直线距离200m",
                                  style: TextStyle(
                                      fontSize: 12, color: DSColors.black9),
                                ),
                                const SizedBox(
                                  width: 25,
                                ),
                                Wrap(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 2, horizontal: 3),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: DSColors.primaryColor),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        "245路",
                                        style: TextStyle(
                                            color: DSColors.primaryColor,
                                            fontSize: 10),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  ),
                )),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 商品列表
  Widget getGoodsList() {
    return DSTouchable(
      child: Container(
        margin: const EdgeInsets.only(left: 16, right: 16, top: 24),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: DSColors.white,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                CardCommon.squareImage,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "商品列表",
                  style: TextStyle(fontSize: 14, color: DSColors.primaryColor),
                ),
                const SizedBox(
                  height: 6,
                ),
                Text(
                  "快来看看有没有你喜欢的",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
              ],
            )),
            Icon(
              Icons.keyboard_arrow_right,
              size: 20,
              color: DSColors.black9,
            )
          ],
        ),
      ),
    );
  }

  /// 楼市资料
  Widget getHouseDocument() {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, top: 26),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "楼市资料",
                style: TextStyle(color: DSColors.black, fontSize: 16),
              ),
              Text(
                "更多资料",
                style: TextStyle(color: DSColors.black9, fontSize: 12),
              )
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  width: 110,
                  margin: EdgeInsets.only(right: (index == 10 - 1) ? 0 : 10),
                  decoration: BoxDecoration(
                    color: DSColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.only(
                            left: 30, right: 30, top: 30, bottom: 16),
                        child: Image.asset(
                          "assets/images/icon_excel.png",
                          fit: BoxFit.fill,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "良庆镇管理工作登记表",
                                style: TextStyle(
                                    color: DSColors.black, fontSize: 12),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "2021.10.14",
                              style: TextStyle(
                                  color: DSColors.black9, fontSize: 10),
                            ),
                            Icon(
                              Icons.location_on_outlined,
                              color: DSColors.red,
                              size: 15,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 最新资讯标题
  Widget getNewsListTitle() {
    return Container(
      key: newsKey,
      margin: const EdgeInsets.only(left: 16, right: 16, top: 34),
      child: Text(
        "最新资讯",
        style: TextStyle(color: DSColors.black, fontSize: 16),
      ),
    );
  }

  /// 最新资讯
  // Widget getNewsList() {}

  /// 导航
  Widget getNav() {
    return DSTouchable(
      onPress: () {
        final parent = key2.currentContext!.findRenderObject() as RenderBox;

        final temp = newsKey.currentContext!.findRenderObject() as RenderBox;

        final y = temp.localToGlobal(parent.localToGlobal(Offset.zero)).dy;

        scroll.animateTo(y,
            duration: const Duration(seconds: 1), curve: Curves.ease);
      },
      child: Container(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: Obx(() {
          double opacity = offset.value <= maxHeight.value
              ? offset.value / maxHeight.value
              : 1;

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
                ],
              )
            ],
          );
        }),
      ),
    );
  }

  /// 标题栏tabBar
  Widget getTabBar() {
    // return Obx(() {
    final List<String> titles = ["房产项目", "资讯"];

    final List<Widget> list = [];

    for (int i = 0; i < titles.length; i++) {
      list.add(DSTouchable(
        onPress: () async {
          currentIndex(i);
          if (i == 0) {
            scroll.animateTo(0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.ease);
          } else {
            /*
            double height = 0;
            newsY = await getNewsY();
            if (scroll.position.maxScrollExtent <
                (newsY + MediaQuery.of(context).size.height)) {
              height = scroll.position.maxScrollExtent -
                  MediaQuery.of(context).size.height;
            } else {
              height = newsY;
            }
            scroll.animateTo(height,
                duration: const Duration(milliseconds: 300),
                curve: Curves.ease);

             */
            final temp =
                newsKey.currentContext!.findRenderObject() as RenderBox;

            final y = temp.localToGlobal(Offset.zero).dy -
                50 -
                MediaQuery.of(context).padding.top +
                offset.value -
                maxHeight.value;

            scroll.animateTo(y,
                duration: const Duration(seconds: 1), curve: Curves.ease);
          }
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
      double opacity =
          offset.value <= maxHeight.value ? offset.value / maxHeight.value : 1;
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
      double opacity =
          offset.value <= maxHeight.value ? offset.value / maxHeight.value : 1;

      return Opacity(
        opacity: 1 - opacity,
        child: Container(
          color: DSColors.color_F8,
          child: Stack(
            children: [
              DSSwipe(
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                margin: const EdgeInsets.only(left: 16, right: 16, top: 240),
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
                              CardCommon.squareImage,
                              width: 36,
                              height: 36,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                              child: Column(
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                      child: Text(
                                    "万安中心名宅·芙蓉滨江府",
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
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: DSColors.yellow_600,
                                          size: 15,
                                        ),
                                        Text(
                                          "品牌",
                                          style: TextStyle(
                                              fontSize: 10,
                                              color: DSColors.yellow_600),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 7,
                              ),
                              Row(
                                children: [
                                  Text(
                                    "房地产",
                                    style: TextStyle(
                                        color: DSColors.black9, fontSize: 12),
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
                                    "10.75万关注",
                                    style: TextStyle(
                                        color: DSColors.black9, fontSize: 12),
                                  ),
                                ],
                              )
                            ],
                          ))
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Container(
                      padding: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        border: Border(
                            bottom:
                                BorderSide(width: 1, color: DSColors.color_F8)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                              child: Text(
                            "简介:万安集团成立于1999年，具备房地产一级开发资质",
                            maxLines: showDetail.value ? null : 1,
                            style: TextStyle(color: DSColors.black9),
                          )),
                          DSTouchable(
                              onPress: () {
                                showDetail(!showDetail.value);
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 7),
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
                    SizedBox(
                      height: 50,
                      child: Row(
                        children: [
                          Icon(
                            Icons.video_call,
                            size: 30,
                            color: DSColors.primaryColor,
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                              child: Text(
                            "我正在直播中，快来看看吧",
                            style: TextStyle(
                                color: DSColors.primaryColor, fontSize: 12),
                          )),
                          Icon(
                            Icons.equalizer,
                            color: DSColors.primaryColor,
                            size: 20,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      );
    });
  }

  Future<double> getNewsY() async {
    await Future<dynamic>.delayed(const Duration(milliseconds: 50));

    final temp = newsKey.currentContext!.findRenderObject() as RenderBox;

    return temp.localToGlobal(Offset.zero).dy;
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
    maxHeight(maxExtent - (minExtent ?? 0));
    // if (maxExtent > (minExtent ?? 0)) {
    //   maxHeight(maxExtent - (minExtent ?? 0));
    // }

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
      ),
    );
  }

  @override
  bool shouldRebuild(SliverPinnedPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}


 */
