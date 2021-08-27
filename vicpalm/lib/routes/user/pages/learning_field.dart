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

/// 学习园地
@GetXRouteGetPage(name: UserPageKeys.learningFieldPage, binding: UserBinding)
class LearningField extends StatefulWidget {
  ///
  const LearningField({Key? key}) : super(key: key);

  @override
  _LearningFieldState createState() => _LearningFieldState();
}

class _LearningFieldState extends State<LearningField> {
  final controller = Get.find<StudyController>();
  final scrollController = ScrollController();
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
      body: Obx(
        () => getContent(),
      ),
    );
  }

  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      controller.pageIndex = 1;
    } else {
      controller.pageIndex++;
    }
    controller.initData();
  }

  Widget getContent() {
    if (controller.studyResponse.isNotEmpty) {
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
              child: Obx(() => ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.studyResponse[2].dataList?.length,
                  itemBuilder: (BuildContext context, int index) {
                    return StudyCenterItem(
                      dataList: controller.studyResponse[2].dataList![index],
                      isPlay: index == 0,
                    );
                  })),
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  // 轮播图
  Widget get _getBanner {
    return Container(
      height: 150,
      margin: const EdgeInsets.all(12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(child: Obx(() {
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
              DSText(
                data: controller.studyResponse[1].name ?? '',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 6),
              DSTouchable(
                onPress: () {},
                child: Column(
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
              DSTouchable(
                onPress: () {},
                child: Column(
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
              DSTouchable(
                onPress: () {},
                child: Column(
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
              DSTouchable(
                onPress: () {},
                child: Column(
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
              DSText(
                data: controller.studyResponse[2].name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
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
}
