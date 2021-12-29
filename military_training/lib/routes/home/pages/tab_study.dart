import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/commons/styles/my_icon.dart';
import 'package:military_training/constants/app_config.dart';
import 'package:military_training/widgets/page_widget.dart';
import 'package:get/get.dart';

/// 消息
class TabStudy extends StatefulWidget {
  ///
  const TabStudy({Key? key}) : super(key: key);

  @override
  _TabStudyState createState() => _TabStudyState();
}

class _TabStudyState extends State<TabStudy>
    with KeepAliveParentDataMixin, SingleTickerProviderStateMixin {
  @override
  bool get keptAlive => true;

  final dataList = <String>[].obs;
  final videoList = <String>[].obs;

  final tabIndex = 0.obs;

  TabController? tabController;

  Future<void> _refresh() async {
    await _getData(isRefresh: true);
  }

  Future<void> _getData({bool isRefresh = false}) async {
    if (isRefresh) {
      dataList.clear();
    }

    await Future<dynamic>.delayed(const Duration(seconds: 2));

    for (int i = 0; i < 15; i++) {
      dataList.add(i.toString());
      videoList.add(i.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    tabController!.addListener(() {
      tabIndex(tabController!.index);
    });
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: "消息", showLeading: false, body: getContent());
  }

  Widget getContent() {
    return Column(
      children: [
        getTab(),
        const SizedBox(height: 8),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TabBarView(
              controller: tabController,
              children: [
                MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  removeBottom: true,
                  child: Obx(() {
                    return ListView.builder(
                      itemCount: dataList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return getItem();
                      },
                    );
                  }),
                ),
                MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  removeBottom: true,
                  child: Obx(() {
                    return StaggeredGridView.countBuilder(
                      shrinkWrap: true,
                      crossAxisCount: 4,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      itemCount: videoList.length,
                      itemBuilder: (context, index) {
                        return getVideo(index);
                      },
                      staggeredTileBuilder: (int index) =>
                          const StaggeredTile.fit(2),
                    );
                  }),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget getTab() {
    final titles = ["理论学习", "实操视频"];
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Obx(() {
            return Wrap(
              spacing: 32,
              children: titles.asMap().keys.map((index) {
                return InkWell(
                  onTap: () {
                    tabIndex(index);
                    tabController!.index = index;
                  },
                  child: Column(
                    children: [
                      Text(
                        titles[index],
                        style: TextStyle(
                            color: tabIndex.value == index
                                ? DSColors.title
                                : DSColors.subTitle,
                            fontSize: 17,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      if (tabIndex.value == index)
                        Container(
                          height: 4,
                          width: 20,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            color: DSColors.primaryColor,
                          ),
                        )
                    ],
                  ),
                );
              }).toList(),
            );
          }),
          Expanded(child: Container()),
          InkWell(
            child: Row(
              children: [
                Text(
                  "筛选",
                  style: TextStyle(color: DSColors.subTitle, fontSize: 15),
                ),
                Icon(
                  MyIcon.icon_sift_outline,
                  size: 20,
                  color: DSColors.subTitle,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget getItem() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage("assets/images/icon_study_item.png")),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              AppConfig.squareImage,
              width: 108,
              height: 78,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "认识地图，战术指导",
                  style: TextStyle(
                    fontSize: 17,
                    color: DSColors.title,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  margin: const EdgeInsets.only(top: 2, bottom: 6),
                  child: Text(
                    "试题",
                    style:
                        TextStyle(fontSize: 14, color: DSColors.color_906750),
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: DSColors.color_fff4ee,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "一代精兵",
                      style: TextStyle(color: DSColors.describe, fontSize: 14),
                    ),
                    Text(
                      "256浏览",
                      style: TextStyle(color: DSColors.describe, fontSize: 14),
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

  Widget getVideo(int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(
            children: [
              Image.network(
                AppConfig.squareImage,
                fit: BoxFit.cover,
                height: index % 4 == 0 ? 210 : 120,
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 4),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(
                      MyIcon.icon_play_outline,
                      size: 12,
                      color: DSColors.white,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "00:25",
                      style: TextStyle(color: DSColors.white, fontSize: 14),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(
                  child: Text(
                "中外联演联训从无到有逐步实现机制化常态化",
                maxLines: index % 2 == 0 ? 2 : 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: DSColors.title, fontSize: 14),
              ))
            ],
          ),
        ),
        Row(
          children: [
            Image.network(
              AppConfig.squareImage,
              width: 24,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                "一代精兵",
                style: TextStyle(color: DSColors.subTitle, fontSize: 13),
              ),
            ),
            index % 2 == 0
                ? Icon(
                    MyIcon.icon_like_outline,
                    size: 16,
                    color: DSColors.subTitle,
                  )
                : Icon(
                    MyIcon.icon_like,
                    size: 16,
                    color: DSColors.primaryColor,
                  )
          ],
        )
      ],
    );
  }

  @override
  void detach() {}
}
