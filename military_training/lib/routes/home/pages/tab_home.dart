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
    return PageWidget(
      showAppBar: false,
      /*
      body: Loader(
        controller: loaderController,
        onRefresh: _refresh,
        child: getContent(),
      ),
       */
      body: getContent(),
    );
  }

  Future<void> _refresh() async {
    await _getData(isRefresh: true);
  }

  Future<void> _getData({bool isRefresh = false}) async {
    await Future<dynamic>.delayed(const Duration(seconds: 2));
    loaderController.loadFinish();
    return;
  }

  Widget getContent() {
    return ExtendedNestedScrollView(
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
    );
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

    return Container(
      color: DSColors.f8,
      child: Stack(
        children: [
          SizedBox(
            height: 300,
            child: Image.asset(
              "assets/images/icon_home_head.png",
              fit: BoxFit.cover,
              height: 300,
            ),
          ),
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
      ),
    );
  }

  /// 校园风采
  Widget getSchoolElegant() {
    return Container(
      height: 170,
      margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: DSColors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.star,
                size: 25,
                color: Colors.yellow,
              ),
              const SizedBox(width: 6),
              Text(
                "学校风采",
                style: TextStyle(
                    color: DSColors.title,
                    fontSize: 17,
                    fontWeight: FontWeight.bold),
              ),
              Expanded(child: Container()),
              InkWell(
                onTap: toSchoolMore,
                child: Text(
                  "查看更多",
                  style: TextStyle(color: DSColors.describe, fontSize: 13),
                ),
              )
            ],
          ),
          const SizedBox(height: 6),
          SingleChildScrollView(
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
          )
        ],
      ),
    );
  }

  /// 优秀企业
  Widget getExcellentEnterprise() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          image: DecorationImage(
        image: AssetImage("assets/images/icon_home_company_bg.png"),
      )),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "优秀企业盘点",
                    style: TextStyle(
                        color: DSColors.title,
                        fontSize: 17,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "军纪如铁 | 纪律如刚",
                    style: TextStyle(color: DSColors.subTitle, fontSize: 13),
                  ),
                ],
              )),
              InkWell(
                onTap: toSchoolMore,
                child: Text(
                  "查看更多",
                  style: TextStyle(color: DSColors.subTitle, fontSize: 13),
                ),
              )
            ],
          ),
          const SizedBox(height: 10),
          Column(
            children: List.generate(3, (index) {
              return InkWell(
                onTap: () {
                  toNewsDetail();
                },
                child: Container(
                  height: 75,
                  decoration: BoxDecoration(
                      border: index != 2
                          ? Border(
                              bottom: BorderSide(
                                  color: DSColors.divider, width: 0.5))
                          : null),
                  child: Row(
                    children: [
                      Image.network(
                        AppConfig.squareImage,
                        width: 70,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                          child: Text(
                        "广西广西深度拓展体验科技 有限公司",
                        style: TextStyle(
                            fontSize: 15,
                            color: DSColors.title,
                            fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      )),
                      const Icon(MyIcon.icon_arrow_right, size: 18),
                    ],
                  ),
                ),
              );
            }),
          ),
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
        if (_tabController == null) {
          _tabController =
              TabController(length: msgTypeList.length, vsync: this);
          _tabController!.addListener(() {
            _tabIndex(_tabController!.index);
          });
        }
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

  /// 更多学校
  void toSchoolMore() {}

  /// 更多企业
  void toCompanyMore() {}

  /// 跳转动态详情
  void toNewsDetail() {}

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
    await Future<dynamic>.delayed(const Duration(seconds: 2));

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
    return Obx(() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Loader(
          controller: loaderController,
          onLoad: getData,
          child: ListView.builder(
              itemCount: dataList.length,
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: () {},
                  child: getItem(index),
                );
              }),
        ),
      );
    });
  }

  Widget getItem(int index) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
          color: DSColors.white,
          border:
              Border(bottom: BorderSide(width: 0.5, color: DSColors.divider))),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "国防教育的主要内容包括国防 理论、国防精神、国防知识...",
                        style: TextStyle(
                            color: DSColors.title,
                            fontSize: 15,
                            fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                Text(
                  "2021-12-30 20:56",
                  style: TextStyle(color: DSColors.describe, fontSize: 13),
                )
              ],
            )),
            const SizedBox(width: 22),
            Image.network(
              AppConfig.squareImage,
              width: 110,
              height: 80,
              fit: BoxFit.cover,
            )
          ],
        ),
      ),
    );
  }

  @override
  void detach() {}

  @override
  bool get keptAlive => true;
}
