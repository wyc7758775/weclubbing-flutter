import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/collection_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

@GetXRouteGetPage(name: UserPageKeys.collectionPage, binding: CollectionBinding)

/// 我的收藏
class Collection extends StatefulWidget {
  ///
  const Collection({Key? key}) : super(key: key);

  @override
  _CollectionState createState() => _CollectionState();
}

class _CollectionState extends State<Collection>
    with SingleTickerProviderStateMixin {
  /// 控制器
  TabController? tabController;

  final _collectionController = Get.find<UserCollectionController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    tabController = TabController(length: 4, vsync: this);

    tabController!.addListener(() {
      _collectionController.typeIndex = tabController!.index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        body: Column(
      children: [
        getTab(),
        Expanded(
          child: MediaQuery.removePadding(
            removeTop: true,
            removeBottom: true,
            context: context,
            child: ListView.builder(
              itemBuilder: (BuildContext context, int index) {
                return const CollectionItem();
              },
            ),
          ),
        )
      ],
    ));
  }

  Widget getTab() {
    return SizedBox(
      height: 80,
      child: Center(
        child: TabBar(
          controller: tabController,
          tabs: ["全部", "企业", "商品", "咨询"].map((item) {
            return Tab(
              text: item,
            );
          }).toList(),
          indicatorSize: TabBarIndicatorSize.label,
        ),
      ),
    );
  }
}

/// 收藏夹Item
class CollectionItem extends StatefulWidget {
  ///
  const CollectionItem({Key? key}) : super(key: key);

  @override
  _CollectionItemState createState() => _CollectionItemState();
}

class _CollectionItemState extends State<CollectionItem> {
  bool showMask = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10, left: 12, right: 12),
          padding: const EdgeInsets.only(left: 10, right: 10, top: 12),
          decoration: BoxDecoration(
            color: DSColors.white,
            borderRadius: const BorderRadius.all(
              Radius.circular(12),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(6),
                    ),
                    child: Image.network(
                      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: DSText(
                              data: "我是商品名称",
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.black),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          DSText(
                            data: "￥",
                            style: TextStyle(
                                fontSize: 8, color: DSColors.color_FF6300),
                          ),
                          DSText(
                            data: "1280.00",
                            style: TextStyle(
                                fontSize: 14, color: DSColors.color_FF6300),
                          ),
                        ],
                      ),
                    ],
                  ))
                ],
              ),
              Container(
                margin: const EdgeInsets.only(top: 15),
                height: 35,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "四海乾隆酒业港口总店   2021-07-30",
                      style: TextStyle(color: DSColors.black6, fontSize: 10),
                    ),
                    DSTouchable(
                      onPress: () {
                        showMask = !showMask;
                        setState(() {});
                      },
                      child: Icon(
                        Icons.more_horiz,
                        size: 20,
                        color: DSColors.black6,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        if (showMask)
          Container(
            margin: const EdgeInsets.only(top: 10, left: 12, right: 12),
            decoration: BoxDecoration(
              color: DSColors.white,
              borderRadius: const BorderRadius.all(
                Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Expanded(child: Container()),
                Expanded(
                  flex: 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle, color: DSColors.white),
                            child: Center(
                              child: DSIcon(
                                icon: Iconfont.iconShareBack,
                                size: 15,
                                color: DSColors.black3,
                              ),
                            ),
                          ),
                          DSText(
                            data: "分享",
                            style:
                                TextStyle(color: DSColors.white, fontSize: 8),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle, color: DSColors.white),
                            child: Center(
                              child: DSIcon(
                                icon: Icons.delete_outline,
                                size: 15,
                                color: DSColors.black3,
                              ),
                            ),
                          ),
                          DSText(
                            data: "删除收藏",
                            style:
                                TextStyle(color: DSColors.white, fontSize: 8),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle, color: DSColors.white),
                            child: Center(
                              child: DSIcon(
                                icon: Icons.layers,
                                size: 15,
                                color: DSColors.black3,
                              ),
                            ),
                          ),
                          DSText(
                            data: "批量管理",
                            style:
                                TextStyle(color: DSColors.white, fontSize: 8),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(child: Container()),
              ],
            ),
          )
      ],
    );
  }
}
