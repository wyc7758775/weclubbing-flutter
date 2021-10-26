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

export 'package:com_weclubbing_vicpalm/routes/user/bindings/user_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 学习园地
@GetXRouteGetPage(name: UserPageKeys.learningFieldPage, binding: UserBinding)
class LearningField extends GetView<StudyController> {
  ///
  LearningField({Key? key}) : super(key: key);

  ///滑动控制器
  final scrollController = ScrollController();

  /// 类型索引
  final typeIndex = 0.obs;

  ///
  BuildContext? mContext;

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
      controller.pageIndex = controller.pageIndex + 1;
    }
    await controller.upData(typeIndex.value);
  }

  @override
  Widget build(BuildContext context) {
    mContext ??= context;
    return PageWidget(
      titleLabel: '学习园地',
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
              // if (controller.studyResponse.isNotEmpty) {
              return Container(
                constraints: BoxConstraints(
                    minHeight: MediaQuery.of(mContext!).size.height),
                child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.recommendList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return StudyCenterItem(
                        dataList: controller.recommendList[index],
                        isPlay: index == 0,
                      );
                    }),
              );
              // } else {
              //   return Container();
              // }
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
                      if (controller.studyResponse.isNotEmpty)
                        Image.network(
                          controller.studyResponse[1].cateList?[0].icon ?? '',
                          width: 35,
                          height: 35,
                        ),
                      if (controller.studyResponse.isNotEmpty)
                        DSText(
                            data:
                                controller.studyResponse[1].cateList?[0].name ??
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
                      if (controller.studyResponse.isNotEmpty)
                        Image.network(
                          controller.studyResponse[1].cateList?[1].icon ?? '',
                          width: 35,
                          height: 35,
                        ),
                      if (controller.studyResponse.isNotEmpty)
                        DSText(
                            data:
                                controller.studyResponse[1].cateList?[1].name ??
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
                      if (controller.studyResponse.isNotEmpty)
                        Image.network(
                          controller.studyResponse[1].cateList?[2].icon ?? '',
                          width: 35,
                          height: 35,
                        ),
                      if (controller.studyResponse.isNotEmpty)
                        DSText(
                            data:
                                controller.studyResponse[1].cateList?[2].name ??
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
                      if (controller.studyResponse.isNotEmpty)
                        Image.network(
                          controller.studyResponse[1].cateList?[3].icon ?? '',
                          width: 35,
                          height: 35,
                        ),
                      if (controller.studyResponse.isNotEmpty)
                        DSText(
                            data:
                                controller.studyResponse[1].cateList?[3].name ??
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
          getDropDownMenu(),
        ],
      ),
    );
  }

  /// 筛选标签
  Widget getDropDownMenu() {
    return DSDropdownMenuTheme.merge(
      data: DSDropdownMenuThemeData(
          dropdownMenuBackgroundColor: Colors.transparent),
      child: DSDropdownMenuButton(
        dropdownMenuBuilder:
            (BuildContext context, Future<void> Function() action) {
          return Container(
            height: 220,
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
                  data: "选择标签",
                  style: TextStyle(fontSize: 14, color: DSColors.black3),
                ),
                const SizedBox(
                  height: 20,
                ),
                Obx(() {
                  if (controller.studyResponse.isNotEmpty) {
                    return Wrap(
                      spacing: 20,
                      runSpacing: 25,
                      children: controller.tagList.asMap().keys.map((index) {
                        return DSTagTheme(
                          data: DSTagThemeData(
                              minWidth: 60,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              color: typeIndex.value == index
                                  ? DSColors.primaryColor.withOpacity(0.2)
                                  : DSColors.color_EE,
                              titleStyle: TextStyle(
                                  fontSize: 12,
                                  color: typeIndex.value == index
                                      ? DSColors.primaryColor
                                      : DSColors.black9)),
                          child: DSTag(
                            title: controller.tagList[index],
                            click: () {
                              typeIndex(index);
                              action();
                              getData(isRefresh: true);
                            },
                          ),
                        );
                      }).toList(),
                    );
                  } else {
                    return Container();
                  }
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
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  if (controller.studyResponse.isNotEmpty)
                    SizedBox(
                      width: 15,
                      height: 15,
                      child: Image.asset('assets/images/filtrate.png'),
                    ),
                  const SizedBox(width: 5),
                  if (controller.studyResponse.isNotEmpty)
                    Container(
                        constraints: const BoxConstraints(
                          minWidth: 45,
                        ),
                        child: DSText(
                          data: '筛选标签',
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 14),
                        )),
                ],
              ),
            ),
          );
        },
        builder: (BuildContext context, Future<void> Function() action) {
          return DSTouchable(
            onPress: () async {
              await scrollController.animateTo(280,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.ease);
              action();
            },
            child: Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Obx(
                () => Row(
                  children: [
                    if (controller.studyResponse.isNotEmpty)
                      SizedBox(
                        width: 15,
                        height: 15,
                        child: Image.asset('assets/images/filtrate.png'),
                      ),
                    const SizedBox(width: 5),
                    if (controller.studyResponse.isNotEmpty)
                      Container(
                          constraints: const BoxConstraints(
                            minWidth: 45,
                          ),
                          child: DSText(
                            data: '筛选标签',
                            style:
                                TextStyle(color: DSColors.black9, fontSize: 14),
                          )),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
