import 'dart:ui';

import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/commons/styles/my_icon.dart';
import 'package:military_training/constants/app_config.dart';
import 'package:military_training/widgets/custom_sliver_delegate.dart';
import 'package:military_training/widgets/loader.dart';
import 'package:military_training/widgets/page_widget.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 消息
class TabHome extends StatefulWidget {
  ///
  const TabHome({Key? key}) : super(key: key);

  @override
  _TabHomeState createState() => _TabHomeState();
}

class _TabHomeState extends State<TabHome>
    with KeepAliveParentDataMixin, SingleTickerProviderStateMixin {
  @override
  bool get keptAlive => true;

  TabController? _tabController;

  final msgTypeList = <String>["全部动态", "新闻资讯", "活动动态", "分类1", "分类2", "分类3"].obs;

  final _tabIndex = 0.obs;

  final loaderController = LoaderController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(showAppBar: false, body: getContent());
  }

  Future<void> _refresh() async {
    await _getData(isRefresh: true);
  }

  Future<void> _getData({bool isRefresh = false}) async {
    await Future<dynamic>.delayed(const Duration(seconds: 2));
    loaderController.loadFinish();
    return;
  }

  Widget getTemp() {
    /*
    return RefreshIndicator(
      notificationPredicate: (ScrollNotification notifation) {
        //该属性包含当前ViewPort及滚动位置等信息
        ScrollMetrics scrollMetrics = notifation.metrics;
        if (scrollMetrics.minScrollExtent == 0) {
          return true;
        } else {
          return false;
        }
      },
      onRefresh: () async {
        await Future<dynamic>.delayed(Duration(seconds: 2));
        return;
      },
      child: ExtendedNestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Container(
                height: 500,
                color: Colors.blue,
              ),
            )
          ];
        },
        body: getTabBarView(),
        /*
        body: DSListView(
          controller: null,
          child: Container(
            height: 500,
            color: Colors.red,
          ),
        ),

         */
      ),
    );

     */

    return EasyRefresh.builder(
      builder: (BuildContext context, ScrollPhysics physics, Widget? header,
          Widget? footer) {
        return NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(
                child: Container(
                  height: 500,
                  color: Colors.blue,
                ),
              )
            ];
          },
          body: getTabBarView(),
          /*
        body: DSListView(
          controller: null,
          child: Container(
            height: 500,
            color: Colors.red,
          ),
        ),

         */
        );
      },
    );

    /*
    return EasyRefresh(
        child: NestedScrollView(
      body: Container(),
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return [];
      },
    ));

     */
  }

  Widget getContent() {
    return Loader(
        controller: loaderController,
        onRefresh: _refresh,
        child: ExtendedNestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              SliverPersistentHeader(
                delegate: MerchantHeaderDelegate(
                  minHeight: MediaQueryData.fromWindow(window).padding.top + 50,
                  maxHeight: 380,
                  minWidget: getSearch(),
                  maxWidget: getHeader(),
                ),
                pinned: true,
              ),
              SliverToBoxAdapter(
                child: getSchoolElegant(),
              ),
              SliverToBoxAdapter(
                child: getExcellentEnterprise(),
              ),
              SliverPersistentHeader(
                delegate: CustomSliverDelegate(
                  minHeight: 44,
                  maxHeight: 44,
                  child: getTabBar(),
                ),
                pinned: true,
              ),
              const SliverToBoxAdapter(
                child: SizedBox(
                  height: 4,
                ),
              )
            ];
          },
          body: getTabBarView(),
        ));
  }

  Widget getSearch() {
    return Container(
      margin: EdgeInsets.only(
          top: MediaQueryData.fromWindow(window).padding.top + 8,
          left: 12,
          right: 12,
          bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          color: DSColors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Icon(
            MyIcon.icon_search_outline,
            size: 15,
            color: DSColors.black9,
          ),
          const SizedBox(width: 8),
          Text(
            "请输入关键字",
            style: TextStyle(color: DSColors.describe, fontSize: 12),
          )
        ],
      ),
    );
  }

  Widget getHeader() {
    final titles = [
      {"title": "军训业务", "icon": "assets/images/icon_action1.png"},
      {"title": "研学游", "icon": "assets/images/icon_action2.png"},
      {"title": "安保业务", "icon": "assets/images/icon_action3.png"},
    ];

    return Stack(
      children: [
        SizedBox(
          height: 300,
          child: Image.asset(
            "assets/images/icon_home_head.png",
            fit: BoxFit.cover,
            height: 300,
          ),
        ),
        /*
        Container(
          margin: EdgeInsets.only(
              top: MediaQueryData.fromWindow(window).padding.top,
              left: 12,
              right: 12),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
              color: DSColors.white, borderRadius: BorderRadius.circular(20)),
          child: Row(
            children: [
              Icon(
                MyIcon.icon_search,
                size: 15,
                color: DSColors.black9,
              ),
              const SizedBox(width: 8),
              Text(
                "请输入关键字",
                style: TextStyle(color: DSColors.describe, fontSize: 12),
              )
            ],
          ),
        ),
        */
        Container(
          height: 120,
          margin: const EdgeInsets.only(top: 260, left: 12, right: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8), color: DSColors.white),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: titles.asMap().keys.map((index) {
              return InkWell(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      titles[index]["icon"].toString(),
                      width: 46,
                      fit: BoxFit.cover,
                    ),
                    // const SizedBox(height: 8),
                    Text(
                      titles[index]["title"].toString(),
                      style: TextStyle(color: DSColors.title),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        )
      ],
    );
  }

  Widget getSchoolElegant() {
    return Container(
      height: 185,
      margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Container(
            height: 63,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  DSColors.red1,
                  Colors.white,
                ],
              ),
            ),
            child: Row(
              children: [
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "学校风采",
                      style: TextStyle(
                          color: DSColors.title,
                          fontSize: 17,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "提高政治觉悟，激发爱国热情",
                      style: TextStyle(color: DSColors.subTitle, fontSize: 12),
                    ),
                  ],
                )),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      "assets/images/icon_tab_home_school.png",
                      width: 55,
                      height: 55,
                      fit: BoxFit.cover,
                    ),
                    Text(
                      "查看更多",
                      style: TextStyle(color: DSColors.subTitle, fontSize: 13),
                    )
                  ],
                )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Wrap(
                spacing: 8,
                children: AppConfig.imageArray.asMap().keys.map((index) {
                  return InkWell(
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            AppConfig.imageArray[index],
                            width: 110,
                            height: 110,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          left: 10,
                          right: 10,
                          bottom: 2,
                          child: Row(
                            children: [
                              Flexible(
                                  child: Text(
                                "上海浦东新区民 办宏文学校",
                                style: TextStyle(
                                    color: DSColors.white, fontSize: 13),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ))
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget getExcellentEnterprise() {
    return Container(
      height: 185,
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Container(
            height: 63,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  DSColors.red1,
                  Colors.white,
                ],
              ),
            ),
            child: Row(
              children: [
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "优秀企业",
                      style: TextStyle(
                          color: DSColors.title,
                          fontSize: 17,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "提高政治觉悟，激发爱国热情",
                      style: TextStyle(color: DSColors.subTitle, fontSize: 12),
                    ),
                  ],
                )),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      "assets/images/icon_tab_home_company.png",
                      width: 55,
                      height: 55,
                      fit: BoxFit.cover,
                    ),
                    Text(
                      "查看更多",
                      style: TextStyle(color: DSColors.subTitle, fontSize: 13),
                    )
                  ],
                )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Wrap(
                spacing: 8,
                children: AppConfig.imageArray.asMap().keys.map((index) {
                  return InkWell(
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            AppConfig.imageArray[index],
                            width: 110,
                            height: 110,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          left: 10,
                          right: 10,
                          bottom: 2,
                          child: Row(
                            children: [
                              Flexible(
                                  child: Text(
                                "上海浦东新区民 办宏文学校",
                                style: TextStyle(
                                    color: DSColors.white, fontSize: 13),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ))
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget getTabBar() {
    return Obx(() {
      if (msgTypeList.isEmpty) {
        return Container();
      }
      final list = msgTypeList.asMap().keys.map((index) {
        return InkWell(
          onTap: () {
            _tabIndex(index);
          },
          child: Container(
            constraints: const BoxConstraints(minWidth: 60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  msgTypeList[index],
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: _tabIndex.value == index
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: _tabIndex.value == index
                        ? DSColors.primaryColor
                        : DSColors.subTitle,
                  ),
                ),
                const SizedBox(height: 4),
                if (index == _tabIndex.value)
                  Container(
                    width: context.wbSize.s20,
                    height: context.wbSize.s4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: DSColors.primaryColor,
                    ),
                  )
              ],
            ),
          ),
        );
      }).toList();
      if (msgTypeList.length < 4) {
        return Container(
          color: DSColors.f8,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: list,
          ),
        );
      } else {
        return Container(
          color: DSColors.f8,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Wrap(
              spacing: 48,
              children: list,
            ),
          ),
        );
      }
    });
  }

  Widget getTabBarView() {
    return Obx(() {
      if (msgTypeList.isEmpty) {
        return Container();
      } else {
        _tabController ??=
            TabController(length: msgTypeList.length, vsync: this);
      }
      return TabBarView(
          controller: _tabController,
          children: msgTypeList.asMap().keys.map((index) {
            return getNewsView(index);
          }).toList());
    });
  }

  Widget getNewsView(int index) {
    return NewsView(
      index: index,
    );
  }

  @override
  void detach() {}
}

///
class NewsView extends StatefulWidget {
  ///
  const NewsView({Key? key, required this.index}) : super(key: key);

  ///
  final int index;

  @override
  _NewsViewState createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> with KeepAliveParentDataMixin {
  final dataList = <String>[].obs;

  final loaderController = LoaderController();

  Future<void> getData({bool isRefresh = false}) async {
    await Future<dynamic>.delayed(const Duration(seconds: 10));

    final list = <String>[];
    for (int i = 0; i < 15; i++) {
      list.add(i.toString());
    }
    if (isRefresh) {
      dataList.clear();
    }
    dataList.addAll(list);

    loaderController.loadFinish(data: dataList, noMore: dataList.length > 30);
  }

  Future<void> refresh() async {
    await getData(isRefresh: true);
  }

  @override
  void initState() {
    refresh();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      removeBottom: true,
      child: Loader(
        controller: loaderController,
        onLoad: getData,
        child: Obx(() {
          return ListView.builder(
              itemCount: dataList.length,
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: () {},
                  child: getItem(index),
                );
              });
        }),
      ),
    );
  }

  Widget getItem(int index) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: index == 0
            ? LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  DSColors.f8,
                  Colors.white,
                ],
              )
            : null,
        color: index == 0 ? null : DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "军训图片集锦（一）训练风采",
            style: TextStyle(
                color: DSColors.title,
                fontSize: 16,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            "昨天14:02",
            style: TextStyle(color: DSColors.describe, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                  child: Text(
                "我们，或许曾是家养无忧的白菊，是父母掌中的宠儿，曾是校园争芳的花雏，是同学眼中佼佼者，但那都不重要了，重要的是，我们现在离乡背井",
                style: TextStyle(color: DSColors.title, fontSize: 15),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ))
            ],
          ),
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final count = index % 9;
              double spacing = 8;
              double cellWidth = 0;
              double cellHeight = 0;
              if (count == 1) {
                cellHeight = cellWidth / 2;
              } else if (count == 2 || count == 4) {
                cellWidth = (constraints.maxWidth - spacing) / 2;
                cellHeight = cellWidth;
              } else {
                cellWidth = (constraints.maxWidth - 2 * spacing) / 3;
                cellHeight = cellWidth;
              }
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: List.generate(count, (index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      AppConfig.squareImage,
                      width: cellWidth,
                      height: cellHeight,
                      fit: BoxFit.cover,
                    ),
                  );
                }),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  void detach() {}

  @override
  bool get keptAlive => true;
}
