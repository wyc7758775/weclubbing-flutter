import 'dart:ui';

import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:flutter_swiper_null_safety/flutter_swiper_null_safety.dart';
import 'package:military_training/commons/helpers/util.dart';
import 'package:military_training/widgets/custom_sliver_delegate.dart';
import 'package:military_training/widgets/ds_layout.dart';
import 'package:military_training/widgets/ds_listview.dart';
import 'package:military_training/widgets/my_refresh_indicator.dart';
import 'package:military_training/widgets/page_widget.dart';
import 'package:get/get.dart';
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

  final refreshControllerEx = EasyRefreshControllerEx();

  final _tabIndex = 0.obs;

  @override
  void initState() {
    super.initState();
    refreshControllerEx.loadFinish();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(showAppBar: false, body: getTemp());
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
      controller: refreshControllerEx,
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
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: getSearch(),
          ),
          SliverToBoxAdapter(
            child: getSwiper(),
          ),
          SliverToBoxAdapter(
            child: getAction(),
          ),
          SliverToBoxAdapter(
            child: getSchoolNews(),
          ),
          SliverToBoxAdapter(
            child: getExcellentEnterprise(),
          ),
          SliverPersistentHeader(
            delegate: CustomSliverDelegate(
              minHeight: 60,
              maxHeight: 60,
              child: getTabBar(),
            ),
            pinned: true,
          )
        ];
      },
      body: getTabBarView(),
    );
  }

  Widget getSearch() {
    return DSLayout(DSLayout(Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.search,
          color: context.color_black_40,
          size: context.wbSize.s20,
        ),
        Text(
          "学校、承训单位、基地",
          style: context.t14.color_black_60(context),
        ),
      ],
    ))
            .color(context.color_black_80)
            .marginAll(context.wbSize.s8)
            .tap(() {})
            .build())
        .margin(top: MediaQueryData.fromWindow(window).padding.top)
        .build();
  }

  Widget getSwiper() {
    final images = [
      "http://5b0988e595225.cdn.sohucs.com/images/20171020/f79ec9f48fe842b2bc133100648c2ac4.jpeg",
      "http://5b0988e595225.cdn.sohucs.com/images/20171020/aee82f172ec645be86a26f985688af7a.jpeg",
      "http://5b0988e595225.cdn.sohucs.com/images/20171020/232391a8eefd4637a68ff8b9e6e0bb6c.jpeg",
      "http://5b0988e595225.cdn.sohucs.com/images/20171020/01a127721e744994aa42ae0999aaae7f.jpeg",
      "http://5b0988e595225.cdn.sohucs.com/images/20171020/daf191ed084648d8af780a888d64afef.jpeg",
      "http://5b0988e595225.cdn.sohucs.com/images/20171020/3665d014f4e24a4ead86fced51916124.jpeg",
    ];
    return DSLayout(
      Swiper(
        itemCount: images.length,
        autoplay: true,
        itemBuilder: (BuildContext context, int index) {
          return Image.network(
            images[index],
            fit: BoxFit.cover,
          );
        },
      ),
    ).height(200).borderRadiusAll(context.wbSize.s12).build();
  }

  Widget getAction() {
    final titles = ["军训业务", "研学游", "安保业务"];
    const count = 3;
    final list = titles.asMap().keys.map((index) {
      return InkWell(
        child: Column(
          children: [
            DSLayout(Image.network(
              Util.squareImage,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            )).borderRadiusAll(30).margin(bottom: 8).build(),
            Text(
              titles[index],
              style: context.t12.color_black_40(context),
            ),
          ],
        ),
      );
    }).toList();
    if (titles.length > count) {
      final spacing = (MediaQuery.of(context).size.width - 16) / count - 60;
      return DSLayout(SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Wrap(
          spacing: spacing,
          children: list,
        ),
      )).paddingAll(8).build();
    } else {
      return DSLayout(Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: list,
      )).paddingAll(8).build();
    }
  }

  Widget getSchoolNews() {
    return DSLayout(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "学校风采",
          style: context.t18.fw700.black,
        ),
        const SizedBox(height: 4),
        DSLayout(ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 10,
          itemBuilder: (BuildContext context, int index) {
            return DSLayout(Column(
              children: [
                Expanded(
                    child: DSLayout(Image.network(
                  Util.squareImage,
                  fit: BoxFit.cover,
                )).borderRadiusAll(12).build()),
                const SizedBox(height: 4),
                Text(
                  "广西师范大学",
                  style: context.t14.black,
                ),
              ],
            )).build();
          },
        )).height(80).margin(right: 24).build(),
      ],
    )).margin(left: 8, right: 8, bottom: 8).build();
  }

  Widget getExcellentEnterprise() {
    return DSLayout(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "优秀企业",
          style: context.t18.fw700.black,
        ),
        const SizedBox(height: 4),
        DSLayout(ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 10,
          itemBuilder: (BuildContext context, int index) {
            return DSLayout(
              Stack(
                children: [
                  DSLayout(Image.network(Util.squareImage)).build(),
                  DSLayout(Text(
                    "三军联创集团",
                    style: context.t12.color_black_40(context),
                  ))
                      .color(context.color_black.withOpacity(0.2))
                      .positioned(right: 0, bottom: 0)
                      .build()
                ],
              ),
            ).margin(right: 12).build();
          },
        )).height(90).margin(right: 24).build(),
      ],
    )).margin(left: 8, right: 8, bottom: 8).build();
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
          child: DSLayout(Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                msgTypeList[index],
                style: _tabIndex.value == index
                    ? context.t16.color_primary(context)
                    : context.t16.color_black_40(context),
              ),
              const SizedBox(height: 4),
              if (index == _tabIndex.value)
                Container(
                  width: context.wbSize.s20,
                  height: context.wbSize.s4,
                  color: context.color_primary,
                )
            ],
          )).minWidth(60).build(),
        );
      }).toList();
      if (msgTypeList.length < 4) {
        return DSLayout(Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: list,
        ))
            .height(60)
            .paddingSymmetric(horizontal: context.wbSize.s12)
            .center()
            .build();
      } else {
        return DSLayout(SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Wrap(
            spacing: 48,
            children: list,
          ),
        ))
            .height(60)
            .paddingSymmetric(horizontal: context.wbSize.s12)
            .center()
            .build();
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
  ///
  final refreshControllerEx = EasyRefreshControllerEx();

  final dataList = <String>[].obs;

  Future<void> getData({bool isRefresh = false}) async {
    final list = <String>[];
    for (int i = 0; i < 15; i++) {
      list.add(i.toString());
    }
    if (isRefresh) {
      dataList.clear();
    }
    dataList.addAll(list);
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
    /*
    return DSListView(
        controller: refreshControllerEx,
        onRefresh: refresh,
        onLoad: getData,
        child: ListView.builder(
            itemCount: dataList.length,
            itemBuilder: (BuildContext context, int index) {
              return InkWell(
                onTap: () {},
                child: getItem(),
              );
            }));

     */
    return RefreshIndicator(
      onRefresh: refresh,
      child: ListView.builder(
          itemCount: dataList.length,
          itemBuilder: (BuildContext context, int index) {
            return InkWell(
              onTap: () {},
              child: getItem(),
            );
          }),
    );
  }

  Widget getItem() {
    return DSLayout(Row(
      children: [
        DSLayout(Image.network(
          Util.horizontalImage,
          width: 160,
          height: 90,
        ))
            .borderRadiusAll(context.wbSize.s12)
            .margin(right: context.wbSize.s12)
            .build(),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "热烈庆祝广西师范大学军训圆满成功",
                style: context.t16.color_black(context),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Row(
                children: [
                  Text("2021-12-15",
                      style: context.t12.color_black_60(context)),
                  DSLayout(Container()).expanded().build(),
                  Icon(
                    Icons.remove,
                    size: 20,
                    color: context.color_black_90,
                  ),
                  Text("999", style: context.t12.color_black_60(context))
                ],
              )
            ],
          ),
        )
      ],
    ))
        .paddingAll(context.wbSize.s12)
        .color(context.color_white)
        .borderRadiusAll(context.wbSize.s12)
        .margin(bottom: context.wbSize.s12)
        .build();
  }

  @override
  void detach() {}

  @override
  bool get keptAlive => true;
}
