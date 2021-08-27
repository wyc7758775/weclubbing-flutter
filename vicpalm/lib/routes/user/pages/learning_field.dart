import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/user_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/study_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/study_center_item.dart';
import 'package:flutter/material.dart';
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
  final scrollController = ScrollController();
  final controller = Get.find<StudyController>();
  @override
  Widget build(BuildContext context) {
    controller.onInit();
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
        body: Container(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  height: 150,
                  margin: const EdgeInsets.all(12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      child: DSSwipe(
                        styles: DSSwipeStyles(
                          containerStyles: DSSwipeContainerStyles(),
                          indicatorStyles: DSSwipeIndicatorStyles(),
                        ),
                        children: [
                          Image.network(
                            "https://images.tmtpost.com/uploads/images/2019/05/20190515105802283.jpg",
                            fit: BoxFit.cover,
                          ),
                          Image.network(
                              "https://inews.gtimg.com/newsapp_match/0/8386734743/0.jpg",
                              fit: BoxFit.cover),
                          Image.network(
                              "https://s.glen.cn/Upload/r1/054101015C8C827D8B6C068C230A8725.jpg",
                              fit: BoxFit.cover),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 100,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          SizedBox(
                            width: 12,
                          ),
                          DSText(
                            data: '日常运营',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(width: 12),
                          DSTouchable(
                            onPress: () {},
                            child: Column(
                              children: const [
                                DSIcon(icon: DSIcons.phone),
                                DSText(data: '新手指南'),
                              ],
                            ),
                          ),
                          DSTouchable(
                            onPress: () {},
                            child: Column(
                              children: const [
                                DSIcon(icon: DSIcons.phone),
                                DSText(data: '新手指南'),
                              ],
                            ),
                          ),
                          DSTouchable(
                            onPress: () {},
                            child: Column(
                              children: const [
                                DSIcon(icon: DSIcons.phone),
                                DSText(data: '新手指南'),
                              ],
                            ),
                          ),
                          DSTouchable(
                            onPress: () {},
                            child: Column(
                              children: const [
                                DSIcon(icon: DSIcons.phone),
                                DSText(data: '新手指南'),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: CustomSliverDelegate(
                    maxHeight: 50,
                    minHeight: 50,
                    child: Container(
                      height: 50,
                      color: DSColors.color_F8,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: const [
                              SizedBox(width: 12),
                              DSText(
                                data: '精选举荐',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          DSTouchable(
                              child: Row(
                            children: [
                              SizedBox(
                                width: 15,
                                height: 15,
                                child:
                                    Image.asset('assets/images/filtrate.png'),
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
                    )),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 1000,
                  child: Obx(() => ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.studyResponse[1].dataList?.length,
                      itemBuilder: (BuildContext context, int index) {
                        return StudyCenterItem(
                          dataList:
                              controller.studyResponse[1].dataList![index],
                        );
                      })),
                ),
              )
            ],
          ),
        ));
  }
}
