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
import 'package:weclubbing_design/widgets/tab_bar/tab_bar.dart';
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

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: Center(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: <Widget>[
      //       DSButton(
      //         onPress: _sign,
      //         children: [
      //           Obx(
      //             () => Text(
      //               _signController.isSignIn && controller.userInfo.id != null
      //                   ? '${controller.userInfo.nickname ?? '未知'}, 退出登录'
      //                   : '登录',
      //             ),
      //           ),
      //         ],
      //       ),
      //     ],
      //   ),
      // ),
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

  Widget getContent(BuildContext context) {
    return Column(
      children: [
        getAppBar(),
        Expanded(
            child: SingleChildScrollView(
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
        ))
      ],
    );
  }

  /// 搜索
  Widget getAppBar() {
    return AppBar(
      backgroundColor: Colors.blue,
      titleSpacing: 0,
      title: Container(
          height: 44,
          child: DSSearchTheme(
            data: DSSearchThemeData(
                color: Colors.blue,
                padding: 16,
                backgroundColor: Colors.white,
                iconColor: Color(0xff2E6DFF)),
            child: DSSearch(
              placeholder: "搜索商品",
              showIcon: true,
              rightIcon: const Icon(
                Icons.crop_free,
                color: Color(0xff858C96),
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
          Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: 30,
              child: Container(
                color: Colors.blue,
              )),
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
      const Color(0xff7EA4FC),
      const Color(0xff5ABDFF),
      const Color(0xffFFC637)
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
      margin: const EdgeInsets.only(top: 24, bottom: 16, left: 16, right: 16),
      child: Column(
        children: [
          Container(
            height: 80,
            child: Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                    child: DSSwipe(
                      styles: DSSwipeStyles(
                          containerStyles: DSSwipeContainerStyles(height: 80),
                          indicatorStyles:
                              DSSwipeIndicatorStyles(width: 4, height: 4)),
                      children: images.asMap().keys.map((index) {
                        return Image.network(images[index],
                            height: 80, fit: BoxFit.cover);
                      }).toList(),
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
        margin: const EdgeInsets.only(left: 20, bottom: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                _homeController.currentIndex = 0;
              },
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    DSText(
                      data: "商品列表",
                      style: TextStyle(
                          fontSize: 18,
                          color: _homeController.currentIndex == 0
                              ? const Color(0xff27292B)
                              : const Color(0xff858C96),
                          fontWeight: FontWeight.bold),
                    ),
                    if (_homeController.currentIndex == 0)
                      Container(
                        height: 4,
                        width: 24,
                        margin: const EdgeInsets.only(top: 2),
                        decoration: const BoxDecoration(
                          color: Color(0xff2E6DFF),
                          borderRadius: BorderRadius.all(Radius.circular(2)),
                        ),
                      )
                  ],
                ),
              ),
            ),
            const SizedBox(
              width: 24,
            ),
            InkWell(
              onTap: () {
                _homeController.currentIndex = 1;
              },
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    DSText(
                      data: "直播间",
                      style: TextStyle(
                          fontSize: 18,
                          color: _homeController.currentIndex == 1
                              ? const Color(0xff27292B)
                              : const Color(0xff858C96),
                          fontWeight: FontWeight.bold),
                    ),
                    if (_homeController.currentIndex == 1)
                      Container(
                        height: 4,
                        width: 24,
                        margin: const EdgeInsets.only(top: 2),
                        decoration: const BoxDecoration(
                          color: Color(0xff2E6DFF),
                          borderRadius: BorderRadius.all(Radius.circular(2)),
                        ),
                      )
                  ],
                ),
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
                padding: EdgeInsets.only(right: 16),
                child: DSTagTheme(
                  data: DSTagThemeData(
                    titleStyle: TextStyle(
                        fontSize: 12,
                        color: i == _homeController.classIndex
                            ? const Color(0xff333333)
                            : const Color(0xff999999)),
                    color: Color(0xfff5f5f5),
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

  Widget getGoods() {
    return Obx(() {
      return Container(
        margin: EdgeInsets.only(top: 16),
        child: IndexedStack(
          index: _homeController.currentIndex,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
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
                  return GoodsVideoView();
                  // return Container(height: index * 50,color: Colors.blue,margin: EdgeInsets.all(10),);
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ListView.builder(
                itemCount: 20,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    height: 100,
                    color: Colors.blue,
                    margin: EdgeInsets.only(bottom: 10),
                  );
                },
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
  const GoodsVideoView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String url =
        "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg";
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        color: Colors.white,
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
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        child: DSText(
                      data: "Dior迪奥桀骜男士淡香氛",
                      style: TextStyle(fontSize: 14, color: Color(0xff27292B)),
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
                      style: TextStyle(color: Color(0xffFF6300), fontSize: 14),
                    ),
                    DSText(
                      data: "945.00",
                      style: TextStyle(color: Color(0xffFF6300), fontSize: 14),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 2, horizontal: 5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          color: Color(0xff2F95FB).withOpacity(0.05)),
                      child: DSText(
                        data: "到店自提",
                        style:
                            TextStyle(color: Color(0xff2F95FB), fontSize: 10),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 2, horizontal: 5),
                      margin: EdgeInsets.only(left: 5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          color: Color(0xffFF6F00).withOpacity(0.05)),
                      child: DSText(
                        data: "全民赚佣",
                        style:
                            TextStyle(color: Color(0xffFF6300), fontSize: 10),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(right: 6),
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(9)),
                          color: Colors.black),
                    ),
                    Expanded(
                      child: DSText(
                        data: "Dior迪奥官方旗舰店",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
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
  const GoodsLineView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
