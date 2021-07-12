import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_tab_first_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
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
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_request_model.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 主页标签页
class HomeTabPage extends GetView<UserController> {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  final _homeController = Get.put(HomeTabFirstController());

  ScrollController? _scrollController;

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: getContent(context),
    );
  }

  void _sign() {
    DebounceHelper.debounce('text_sign', () {
      if (!_signController.isSignIn) {
        _signController.signInWithUsernameAndPassword(
          SignInRequestModel(
            username: '18074927355',
            password: 'lifehale1993',
          ),
        );
      } else {
        _signController.signOut();
      }
    });
  }

  Future<bool> _onRefresh() async {
    await Future.delayed(Duration(seconds: 2), () {
      return true;
    });
    return true;
  }

  Widget getContent(BuildContext context) {
    return Column(
      children: [
        getAppBar(),
        Expanded(
          child: Stack(
            children: [
              Obx((){
                return Positioned(
                  left: 0,
                  right: 0,
                  top: _homeController.tagY,
                  height: 30,
                  child: Container(
                    color: DSColors.primaryColor,
                  ),
                );
              }),
              Container(
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: SingleChildScrollView(
                    controller: _homeController.scrollController,
                    child: Column(
                      children: [
                        getSwiper(),
                        getActionView(),
                        getTabBar(),
                        getClassBar(),
                        MediaQuery.removePadding(
                            context: context,
                            removeTop: true,
                            removeBottom: true,
                            child: getGoods()),
                      ],
                    ),
                  ),
                ),
              ),
              Obx(() {
                if (_homeController.showTab) {
                  return Positioned(child: getTabBar(),left: 0,right: 0,height: 53,);
                } else {
                  return Positioned(
                    child: Container(),
                    height: 0,
                    left: 0,
                    right: 0,
                  );
                }
              })
            ],
          ),
        ),
      ],
    );
  }

  /// 搜索
  Widget getAppBar() {
    return AppBar(
      backgroundColor: DSColors.primaryColor,
      titleSpacing: 0,
      title: Container(
          height: 44,
          child: DSSearchTheme(
            data: DSSearchThemeData(
                color: DSColors.primaryColor,
                padding: 16,
                backgroundColor: Colors.white,
                iconColor: DSColors.primaryColor),
            child: DSSearch(
              placeholder: "搜索商品",
              showIcon: true,
              rightIcon: Icon(
                Icons.crop_free,
                color: DSColors.color_858C96,
              ),
            ),
          )),
    );
  }

  /// 轮播
  Widget getSwiper() {
    final List<String> images = [
      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
      "http://img3.100bt.com/upload/ttq/20131130/1385814977414_middle.jpg"
    ];
    return Container(
      height: 152,
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(16)),
              child: DSSwipe(
                styles: DSSwipeStyles(
                    containerStyles: DSSwipeContainerStyles(
                      height: 152,
                    ),
                    indicatorStyles: DSSwipeIndicatorStyles(
                      width: 4,
                      height: 4,
                    )),
                children: images.asMap().keys.map((index) {
                  return Image.network(
                    images[index],
                    height: 152,
                    fit: BoxFit.cover,
                    scale: 1 - index / 10,
                  );
                }).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 金刚区
  Widget getActionView() {
    final List<String> images = [
      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
      "http://img3.100bt.com/upload/ttq/20131130/1385814977414_middle.jpg"
    ];
    final List<Color> colors = [
      DSColors.color_7EA4FC,
      DSColors.color_5ABDFF,
      DSColors.color_FFC637
    ];
    final List<String> titles = ["掌创推荐", "企业招聘", "企业排名"];
    final List<String> subTitles = ["精选推荐", "招兵买马", "TOP展示"];
    final List<Widget> list = [];
    for (int i = 0; i < colors.length; i++) {
      list.add(DSTouchable(
        onPress: () {},
        child: Container(
          height: 80,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  color: colors[i],
                ),
              ),
              Container(
                child: Row(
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
                ),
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
          Container(
            height: 80,
            child: Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                    child: Stack(
                      children: [
                        DSSwipe(
                          styles: DSSwipeStyles(
                              containerStyles:
                                  DSSwipeContainerStyles(height: 80),
                              indicatorStyles:
                                  DSSwipeIndicatorStyles(width: 4, height: 4)),
                          children: images.asMap().keys.map((index) {
                            return Image.network(images[index],
                                height: 80, fit: BoxFit.cover);
                          }).toList(),
                        ),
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
            onPress: () {},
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

  /// tabBar
  Widget getTabBar() {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.only(left: 20, bottom: 6,top: 16),
        color: DSColors.color_F8,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                _homeController.currentIndex = 0;
              },
              child: Column(
                children: [
                  DSText(
                    data: "商品列表",
                    style: TextStyle(
                        fontSize: 18,
                        color: _homeController.currentIndex == 0
                            ? DSColors.color_27292B
                            : DSColors.color_858C96,
                        fontWeight: FontWeight.bold),
                  ),
                  if (_homeController.currentIndex == 0)
                    Container(
                      height: 4,
                      width: 24,
                      margin: const EdgeInsets.only(top: 2),
                      decoration: BoxDecoration(
                        color: DSColors.primaryColor,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(2)),
                      ),
                    )
                ],
              ),
            ),
            const SizedBox(
              width: 24,
            ),
            InkWell(
              onTap: () {
                _homeController.currentIndex = 1;
              },
              child: Column(
                children: [
                  DSText(
                    data: "直播间",
                    style: TextStyle(
                        fontSize: 18,
                        color: _homeController.currentIndex == 1
                            ? DSColors.color_27292B
                            : DSColors.color_858C96,
                        fontWeight: FontWeight.bold),
                  ),
                  if (_homeController.currentIndex == 1)
                    Container(
                      height: 4,
                      width: 24,
                      margin: const EdgeInsets.only(top: 2),
                      decoration: BoxDecoration(
                        color: DSColors.primaryColor,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(2)),
                      ),
                    )
                ],
              ),
            ),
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
                  ),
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

  ///
  Widget getGoods() {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.only(top: 16),
        child: IndexedStack(
          index: _homeController.currentIndex,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DSWaterfallFlow.builder(
                itemCount: 30,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate:
                    const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return const GoodsVideoView();
                  // return Container(height: index * 50,color: Colors.blue,margin: EdgeInsets.all(10),);
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                itemCount: 20,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return const GoodsLineView();
                },
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.66,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 6,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Future<RequestNetworkResult<String>> getData() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    for (int i = 0; i < 15; i++) {
      _homeController.addGoods(_homeController.goodsList.length.toString());
    }
    return RequestNetworkResult<String>(data: _homeController.goodsList);
  }
}

///
class GoodsVideoView extends StatelessWidget {
  ///
  const GoodsVideoView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String url =
        "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg";
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12), topRight: Radius.circular(12)),
            child: Image.network(
              url,
              height: 170,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        child: DSText(
                      data: "Dior迪奥桀骜男士淡香氛",
                      style:
                          TextStyle(fontSize: 14, color: DSColors.color_27292B),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ))
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    DSText(
                      data: "￥",
                      style:
                          TextStyle(color: DSColors.color_FF6300, fontSize: 14),
                    ),
                    DSText(
                      data: "945.00",
                      style:
                          TextStyle(color: DSColors.color_FF6300, fontSize: 14),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 5),
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20)),
                          color: DSColors.color_2F95FB.withOpacity(0.05)),
                      child: DSText(
                        data: "到店自提",
                        style: TextStyle(
                            color: DSColors.color_2F95FB, fontSize: 10),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 5),
                      margin: const EdgeInsets.only(left: 5),
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20)),
                          color: DSColors.color_FF6300.withOpacity(0.05)),
                      child: DSText(
                        data: "全民赚佣",
                        style: TextStyle(
                            color: DSColors.color_FF6300, fontSize: 10),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 6),
                      width: 18,
                      height: 18,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(9)),
                          color: Colors.black),
                    ),
                    Expanded(
                      child: DSText(
                        data: "Dior迪奥官方旗舰店",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                            fontSize: 12, color: DSColors.color_858C96),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class GoodsLineView extends StatelessWidget {
  ///
  const GoodsLineView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String url =
        "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg";

    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(8)),
      child: Container(
        child: Stack(
          children: [
            Container(
              color: Colors.blue,
              child: Column(
                children: [
                  Expanded(
                    child: Image.network(
                      url,
                      fit: BoxFit.fitHeight,
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(left: 6, bottom: 6, top: 8),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: DSColors.black6),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 2, horizontal: 5),
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                                color: DSColors.red,
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.camera),
                                  DSText(
                                    data: "直播中",
                                    style: TextStyle(
                                        color: DSColors.white, fontSize: 10),
                                  )
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 2, horizontal: 5),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.fire_extinguisher,
                                  ),
                                  DSText(
                                    data: "61",
                                    style: TextStyle(
                                        color: DSColors.white, fontSize: 10),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Container()
                    ],
                  ),
                  Expanded(child: Container()),
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                            child: DSText(
                          data: "掌创人生App演练",
                          style: TextStyle(fontSize: 12, color: DSColors.white),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )),
                        Icon(Icons.whatshot),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          border: Border.all(width: 1, color: DSColors.white),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          child: Image.network(
                            url,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Expanded(
                          child: DSText(
                        data: "掌胜科技商学院",
                        style: TextStyle(fontSize: 12, color: DSColors.white),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      )),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
