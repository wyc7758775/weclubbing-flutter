import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/user_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/study_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/study_center_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

/// 学习园地
@GetXRouteGetPage(name: UserPageKeys.learningFieldPage, binding: UserBinding)
class LearningField extends GetView<StudyController> {
  ///
  LearningField({Key? key}) : super(key: key);

  ///滑动控制器
  final scrollController = ScrollController();

  /// 交易类型
  final typeList = <Map<String, String>>[
    {"title": "全部交易"},
    {"title": "打赏"},
    {"title": "商品购买"},
    {"title": "商品售卖"},
    {"title": "提成分润"},
    {"title": "售后退款"},
  ];

  /// 类型索引
  final typeIndex = 0.obs;

  /// 刷新
  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  /// 读数据
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      controller.pageIndex = 1;
    } else {
      controller.pageIndex++;
    }
    controller.initData();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '学习园地',
      titleStyle: TextStyle(color: DSColors.black),
      leadingColor: DSColors.black,
      appBarColor: DSColors.color_F8,
      action: [
        DSTouchable(
            onPress: () {},
            child: Icon(Icons.more_horiz, color: DSColors.black)),
      ],
      body: getContent(),
    );
  }

  /// 获取内容
  Widget getContent() {
    return EasyRefresh(
      onRefresh: refresh,
      onLoad: getData,
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          //轮播图
          SliverToBoxAdapter(
            child: _getBanner,
          ),
          //日常运营
          SliverToBoxAdapter(
            child: _getTag,
          ),
          //精选举荐
          SliverPersistentHeader(
              pinned: true,
              delegate: CustomSliverDelegate(
                maxHeight: 50,
                minHeight: 50,
                child: _getSelect,
              )),
          //精选举荐列表
          SliverToBoxAdapter(
            child: Obx(() {
              if (controller.studyResponse.isNotEmpty) {
                return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.studyResponse[2].dataList?.length,
                    itemBuilder: (BuildContext context, int index) {
                      return StudyCenterItem(
                        dataList: controller.studyResponse[2].dataList![index],
                        isPlay: index == 0,
                      );
                    });
              } else {
                return Container();
              }
            }),
          ),
        ],
      ),
    );
  }

  // 轮播图
  Widget get _getBanner {
    return Container(
      height: 150,
      margin: const EdgeInsets.all(12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(child: Obx(() {
          if (controller.studyResponse.isNotEmpty) {
            return DSSwipe(
              styles: DSSwipeStyles(
                containerStyles: DSSwipeContainerStyles(),
                indicatorStyles: DSSwipeIndicatorStyles(),
              ),
              children: controller.studyResponse[0].dataList
                  ?.asMap()
                  .keys
                  .map(
                    (index) => Image.network(
                      controller.studyResponse[0].dataList?[index].icon ?? '',
                      fit: BoxFit.cover,
                    ),
                  )
                  .toList(),
            );
          } else {
            return Container();
          }
        })),
      ),
    );
  }

  // 日常运营
  Widget get _getTag {
    return SizedBox(
      height: 100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SizedBox(
                width: 12,
              ),
              Obx(() {
                if (controller.studyResponse.isNotEmpty) {
                  return DSText(
                    data: controller.studyResponse[1].name ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  );
                } else {
                  return Container();
                }
              }),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 6),
              DSTouchable(
                onPress: () {},
                child: Obx(
                  () => Column(
                    children: [
                      Image.network(
                        controller.studyResponse[1].cateList?[0].icon ?? '',
                        width: 35,
                        height: 35,
                      ),
                      DSText(
                          data: controller.studyResponse[1].cateList?[0].name ??
                              ''),
                    ],
                  ),
                ),
              ),
              DSTouchable(
                onPress: () {},
                child: Obx(
                  () => Column(
                    children: [
                      Image.network(
                        controller.studyResponse[1].cateList?[1].icon ?? '',
                        width: 35,
                        height: 35,
                      ),
                      DSText(
                          data: controller.studyResponse[1].cateList?[1].name ??
                              ''),
                    ],
                  ),
                ),
              ),
              DSTouchable(
                onPress: () {},
                child: Obx(
                  () => Column(
                    children: [
                      Image.network(
                        controller.studyResponse[1].cateList?[2].icon ?? '',
                        width: 35,
                        height: 35,
                      ),
                      DSText(
                          data: controller.studyResponse[1].cateList?[2].name ??
                              ''),
                    ],
                  ),
                ),
              ),
              DSTouchable(
                onPress: () {},
                child: Obx(
                  () => Column(
                    children: [
                      Image.network(
                        controller.studyResponse[1].cateList?[3].icon ?? '',
                        width: 35,
                        height: 35,
                      ),
                      DSText(
                          data: controller.studyResponse[1].cateList?[3].name ??
                              ''),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],
          )
        ],
      ),
    );
  }

  //精选举荐
  Widget get _getSelect {
    return Container(
      height: 50,
      color: DSColors.color_F8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const SizedBox(width: 12),
              Obx(() {
                if (controller.studyResponse.isNotEmpty) {
                  return DSText(
                    data: controller.studyResponse[2].name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  );
                } else {
                  return Container();
                }
              })
            ],
          ),
          // Obx(
          //   () => getDropDownMenu(),
          // ),
          DSTouchable(
              onPress: () {
                scrollController.animateTo(280,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.ease);
              },
              child: Row(
                children: [
                  SizedBox(
                    width: 15,
                    height: 15,
                    child: Image.asset('assets/images/filtrate.png'),
                  ),
                  const SizedBox(width: 5),
                  DSText(
                    data: '筛选标签',
                    style: TextStyle(color: DSColors.black),
                  ),
                  const SizedBox(width: 12),
                ],
              ))
        ],
      ),
    );
  }

  /// 下拉菜单
  Widget getDropDownMenu() {
    return DSDropdownMenuTheme.merge(
      data: DSDropdownMenuThemeData(
          dropdownMenuBackgroundColor: Colors.transparent),
      child: DSDropdownMenuButton(
        dropdownMenuBuilder:
            (BuildContext context, Future<void> Function() action) {
          return Container(
            height: 170,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(12),
                  bottomLeft: Radius.circular(12)),
              color: DSColors.white,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DSText(
                  data: "选择交易类型",
                  style: TextStyle(fontSize: 14, color: DSColors.black3),
                ),
                const SizedBox(
                  height: 20,
                ),
                Obx(() {
                  return Wrap(
                    spacing: 20,
                    runSpacing: 25,
                    children: typeList.asMap().keys.map((index) {
                      return DSTagTheme(
                        data: DSTagThemeData(
                            minWidth: 80,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            color: true
                                // typeIndex.value == index
                                ? DSColors.primaryColor.withOpacity(0.2)
                                : DSColors.color_EE,
                            titleStyle: TextStyle(
                                fontSize: 12,
                                color: true
                                    // typeIndex.value == index
                                    ? DSColors.primaryColor
                                    : DSColors.black9)),
                        child: DSTag(
                          title: typeList[index]["title"]!.toString(),
                          click: () {
                            // typeIndex(index);
                            // secondTypeIndex(0);
                            action();
                            getData(isRefresh: true);
                          },
                        ),
                      );
                    }).toList(),
                  );
                })
              ],
            ),
          );
        },
        activeBuilder: (BuildContext context, DSOverlayFutureFunc action) {
          return DSTouchable(
            onPress: action,
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_EE)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Obx(() {
                    return Container(
                      constraints: const BoxConstraints(
                        minWidth: 65,
                      ),
                      child: DSText(
                        data: typeList[typeIndex.value]["title"].toString(),
                        style: TextStyle(
                            color: DSColors.primaryColor, fontSize: 14),
                      ),
                    );
                  }),
                  Icon(
                    Icons.keyboard_arrow_up,
                    size: 20,
                    color: DSColors.primaryColor,
                  ),
                ],
              ),
            ),
          );
        },
        builder: (BuildContext context, Future<void> Function() action) {
          return DSTouchable(
            onPress: action,
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_EE)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Obx(() {
                    return Container(
                      constraints: const BoxConstraints(
                        minWidth: 65,
                      ),
                      child: DSText(
                        data: typeList[typeIndex.value]["title"].toString(),
                        style: TextStyle(
                            color: DSColors.primaryColor, fontSize: 14),
                      ),
                    );
                  }),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: DSColors.primaryColor,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
