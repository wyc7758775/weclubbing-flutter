import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/pages/search.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/live_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_tab_first_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

///
class HomeTabPage extends StatefulWidget {
  ///
  const HomeTabPage({Key? key}) : super(key: key);

  @override
  _HomeTabPageState createState() => _HomeTabPageState();
}

class _HomeTabPageState extends State<HomeTabPage>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  late TabController tabController;

  ScrollController scrollController = ScrollController();

  final _homeController = Get.find<HomeTabFirstController>();

  @override
  void initState() {
    super.initState();

    tabController = TabController(length: 2, vsync: this);

    tabController.addListener(() {
      if (tabController.index == 0) {
        _homeController.currentIndex = 0;
      } else {
        _homeController.currentIndex = 1;
      }
    });
  }

//  /// 刷新
  // Future<bool> _onRefresh() async {
  //   await Future.delayed(const Duration(seconds: 2), () {
  //     return true;
  //   });
  //   return true;
  // }

  Widget getHead() {
    return SizedBox(
      height: 450,
      child: Column(
        children: [
          getSwiper(),
          getActionView(),
        ],
      ),
    );
  }

  Widget getContent(BuildContext context) {
    return Column(
      children: [
        getAppBar(),
        Expanded(
            child: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverToBoxAdapter(
                child: getHead(),
              ),
              SliverPersistentHeader(
                delegate: _SliverAppBarDelegate(getTabBar()),
                pinned: true,
              ),
            ];
          },
          body: getGoods(context),
        ))
      ],
    );
  }

  Widget getGoods(BuildContext context) {
    return Column(
      children: [
        getClassBar(),
        Expanded(
          child: TabBarView(controller: tabController, children: const [
            VideoGoodsList(),
            LiveGoodsList(),
          ]),
        )
      ],
    );
  }

  /// 搜索
  Widget getAppBar() {
    return AppBar(
      backgroundColor: DSColors.primaryColor,
      titleSpacing: 0,
      title: DSTouchable(
        onPress: () {
          Get.to<dynamic>(Search());
        },
        child: SizedBox(
            height: 44,
            child: DSSearchTheme(
              data: DSSearchThemeData(
                  color: DSColors.primaryColor,
                  padding: 16,
                  backgroundColor: DSColors.white,
                  iconColor: DSColors.primaryColor),
              child: DSSearch(
                enable: false,
                placeholder: "搜索商品",
                showIcon: true,
                rightIcon: Icon(
                  Icons.crop_free,
                  color: DSColors.color_858C96,
                ),
              ),
            )),
      ),
    );
  }

  /// 轮播
  Widget getSwiper() {
    return SizedBox(
      height: 152,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: 30,
            child: Container(
              color: DSColors.primaryColor,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(16)),
              child: Obx(() {
                return DSSwipe(
                  autoPlay: false,
                  styles: DSSwipeStyles(
                      containerStyles: DSSwipeContainerStyles(
                        height: 152,
                      ),
                      indicatorStyles: DSSwipeIndicatorStyles(
                        width: 4,
                        height: 4,
                      )),
                  children:
                      _homeController.advertList.asMap().keys.map((index) {
                    final String? url = _homeController.advertList[index].url;
                    return Image.network(
                      url ?? "",
                      height: 152,
                      fit: BoxFit.cover,
                      scale: 1 - index / 10,
                    );
                  }).toList(),
                );
              }),
            ),
          )
        ],
      ),
    );
  }

  /// 金刚区
  Widget getActionView() {
    final List<Color> colors = [
      DSColors.color_7EA4FC,
      DSColors.color_5ABDFF,
      DSColors.color_FFB74D
    ];
    final List<String> titles = ["掌创推荐", "企业招聘", "企业排名"];
    final List<String> subTitles = ["精选推荐", "招兵买马", "TOP展示"];
    final List<Widget> list = [];
    for (int i = 0; i < colors.length; i++) {
      list.add(DSTouchable(
        onPress: () {
          if (i == 0) {
            Get.toNamed<dynamic>(GoodsPageKeys.goodsRecommend);
          } else if (i == 1) {
            Get.toNamed<dynamic>(GoodsManagePageKeys.businessIndustry);
          } else if (i == 2) {
            Get.toNamed<dynamic>(GoodsPageKeys.goodsSourceSquare);
          }
        },
        child: SizedBox(
          height: 80,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  color: colors[i],
                ),
              ),
              Row(
                children: [
                  Expanded(child: Container()),
                  Expanded(
                      child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSText(
                        data: titles[i],
                        style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 12, top: 4),
                        width: 52,
                        height: 16,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                          color: Colors.white,
                        ),
                        child: Center(
                          child: DSText(
                            data: subTitles[i],
                            style: TextStyle(fontSize: 10, color: colors[i]),
                          ),
                        ),
                      )
                    ],
                  ))
                ],
              )
            ],
          ),
        ),
      ));
    }

    return Container(
      height: 270,
      margin: const EdgeInsets.only(top: 24, left: 16, right: 16),
      child: Column(
        children: [
          SizedBox(
            height: 80,
            child: Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                    child: Stack(
                      children: [
                        Obx(() {
                          return DSSwipe(
                            autoPlay: false,
                            styles: DSSwipeStyles(
                                containerStyles:
                                    DSSwipeContainerStyles(height: 80),
                                indicatorStyles: DSSwipeIndicatorStyles(
                                    width: 4, height: 4)),
                            children: _homeController.recommendMerchantList
                                .asMap()
                                .keys
                                .map((index) {
                              return DSTouchable(
                                onPress: () {
                                  Get.toNamed<dynamic>(
                                      CompanyPageKeys.benchmarkingBusinessPage);
                                },
                                child: Image.network(
                                    _homeController
                                            .recommendMerchantList[index].url ??
                                        "",
                                    height: 80,
                                    fit: BoxFit.cover),
                              );
                            }).toList(),
                          );
                        }),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 1, horizontal: 4),
                          decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  bottomRight: Radius.circular(8))),
                          child: DSText(
                            data: "标杆企业",
                            style:
                                TextStyle(fontSize: 10, color: DSColors.white),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                // FlatButton(
                //   textColor: Colors.blue,
                //   onPressed: () {
                //     //导航到新路由
                //     Navigator.push<dynamic>(context, MaterialPageRoute<dynamic>(builder: (BuildContext context) => SettingPage()));
                //     // Navigator.push<dynamic>( context,
                //     //     MaterialPageRoute<dynamic>(builder: (context) {
                //     //       return SettingPage();
                //     //     }));
                //   },
                //   child: const Text("open new route"),
                // ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(child: list[0]),
              ],
            ),
          ),
          Container(
            height: 80,
            margin: const EdgeInsets.only(top: 7, bottom: 16),
            child: Row(
              children: [
                Expanded(child: list[1]),
                const SizedBox(
                  width: 10,
                ),
                Expanded(child: list[2]),
              ],
            ),
          ),
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(UserPageKeys.collectionPage);
            },
            child: Container(
              height: 87,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  color: Colors.blue),
            ),
          )
        ],
      ),
    );
  }

  PreferredSize getTabBar() {
    return PreferredSize(
        preferredSize: const Size.fromHeight(50), child: getTabBars());
  }

  /// tabBar
  Widget getTabBars() {
    return Obx(() {
      final List<String> titles = ["商品列表", "直播间"];

      final List<Widget> list = [];

      for (int i = 0; i < titles.length; i++) {
        list.add(DSTouchable(
          onPress: () {
            _homeController.currentIndex = i;
            tabController.index = i;
          },
          child: Column(
            children: [
              DSText(
                data: titles[i],
                style: TextStyle(
                    fontSize: 18,
                    color: _homeController.currentIndex == i
                        ? DSColors.color_27292B
                        : DSColors.color_858C96,
                    fontWeight: FontWeight.bold),
              ),
              if (_homeController.currentIndex == i)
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

      return Container(
        padding: const EdgeInsets.only(left: 20, bottom: 6, top: 16),
        color: DSColors.color_F8,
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

  /// 商品分类
  Widget getClassBar() {
    final List<String> title = ["全部商品", "到店商品", "物流商品"];
    return Obx(() {
      if (_homeController.currentIndex == 0) {
        return Container(
          margin: const EdgeInsets.only(left: 12),
          child: Row(
            children: title.asMap().keys.map((i) {
              return Container(
                padding: const EdgeInsets.only(right: 16),
                child: DSTagTheme(
                  data: DSTagThemeData(
                      titleStyle: TextStyle(
                          fontSize: 12,
                          color: i == _homeController.classIndex
                              ? DSColors.black3
                              : DSColors.black9),
                      color: DSColors.color_F5,
                      borderRadius: 5,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 3)),
                  child: DSTag(
                    click: () {
                      _homeController.classIndex = i;
                    },
                    title: title[i],
                  ),
                ),
              );
            }).toList(),
          ),
        );
      } else {
        return Container();
      }
    });
  }

  // Future<RequestNetworkResult<String>> getData() async {
  //   await Future<void>.delayed(const Duration(seconds: 1));
  //   for (int i = 0; i < 15; i++) {
  //     _homeController.addGoods(_homeController.goodsList.length.toString());
  //   }
  //   return RequestNetworkResult<String>(data: _homeController.goodsList);
  // }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: getContent(context),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);

  final Widget _tabBar;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return _tabBar;
  }

  @override
  double get maxExtent => 55;

  @override
  double get minExtent => 55;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}

/// 视频商品
class VideoGoodsList extends StatefulWidget {
  ///
  const VideoGoodsList({Key? key}) : super(key: key);

  @override
  _VideoGoodsListState createState() => _VideoGoodsListState();
}

class _VideoGoodsListState extends State<VideoGoodsList>
    with AutomaticKeepAliveClientMixin {
  final _homeController = Get.find<HomeTabFirstController>();

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: Obx(() {
          return DSWaterfallFlow.builder(
            itemCount: _homeController.productList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
                const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemBuilder: (BuildContext context, int index) {
              final _goods = _homeController.productList[index];
              final _company = _goods.merchant;
              final Map _goodsImages = json.decode(
                _goods.fileJson.toString(),
              ) as Map;
              final List images = _goodsImages["illustration"] as List;
              return DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                      parameters: {
                        "code": _goods.code!,
                        "image": images[0].toString()
                      });
                },
                child: VideoGoodsView(
                  // id: _goods.id!,
                  companyName: _company?.name,
                  goodsName: _goods.title,
                  companyImage: _company?.bgUrls?[0] ?? "",
                  price: _goods.minPriceYuan,
                  goodsImage: images.isNotEmpty ? images[0].toString() : "",
                  logistics: _goods.product?.typeCode,
                  typeCode: _goods.typeCode,
                  typeCodeName: _goods.typeCodeName,
                ),
              );
            },
          );
        }),
        // child: DSList.waterfallFlow(
        //
        //   dataToJson: (item) {
        //
        // }, itemBuilder: (Object? item, int index) {
        //
        // }, dataFromJson: (Map<String, dynamic> ) {
        //
        // }, requestNetworkData: (int pageIndex) {
        //
        // },
        //
        // ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

/// 直播商品
class LiveGoodsList extends StatefulWidget {
  ///
  const LiveGoodsList({Key? key}) : super(key: key);

  @override
  _LiveGoodsListState createState() => _LiveGoodsListState();
}

class _LiveGoodsListState extends State<LiveGoodsList>
    with AutomaticKeepAliveClientMixin {
  final _homeController = Get.find<HomeTabFirstController>();

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: Obx(() {
          return GridView.builder(
            itemCount: _homeController.liveList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.66,
              mainAxisSpacing: 10,
              crossAxisSpacing: 6,
            ),
            itemBuilder: (BuildContext context, int index) {
              final GetChatroomListResponseData live =
                  _homeController.liveList[index];
              // print(live.toJson());
              return LiveGoodsView(
                liveTitle: live.description ?? "",
                name: live.name ?? "",
                headImg: live.userHeadimg ?? "",
                bg: live.bgUrl ?? "",
                live: live.status ?? 0,
                isPrivate: live.isPrivate ?? 0,
                hot: live.affiliationsCount ?? 0,
              );
            },
          );
        }),
      ),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
