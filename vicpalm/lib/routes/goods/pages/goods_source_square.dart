import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_source_square_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_source_square_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_square_repository_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

///
@GetXRouteGetPage(
    name: GoodsPageKeys.goodsSourceSquare, binding: GoodsSourceSquareBinding)
class GoodsSourceSquare extends StatefulWidget {
  ///
  const GoodsSourceSquare({Key? key}) : super(key: key);

  @override
  _GoodsSourceSquareState createState() => _GoodsSourceSquareState();
}

class _GoodsSourceSquareState extends State<GoodsSourceSquare>
    with SingleTickerProviderStateMixin {
  final _controller = Get.find<GoodsSourceSquareController>();

  TabController? _tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration.zero, () {
      _controller.getTabData().then((value) {
        _tabController =
            TabController(length: _controller.tabList.length, vsync: this);
        setState(() {});
      });
      _controller.getData();
    });
  }

  Future<bool> _refresh() async {
    await _loadData();

    return true;
  }

  Future<void> _loadData({bool isRefresh = false}) async {
    if (isRefresh) {
      _controller.pageIndex = 1;
    }
    await _controller.getData();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      appBarColor: DSColors.white,
      leadingColor: DSColors.black,
      titleStyle: TextStyle(color: DSColors.black),
      titleLabel: "企业货源广场",
      action: [
        DSTouchable(
          onPress: () {},
          child: Icon(
            Icons.more_horiz,
            color: DSColors.black,
            size: 20,
          ),
        )
      ],
      body: EasyRefresh(
        controller: _controller.easyRefreshController,
        onRefresh: _refresh,
        onLoad: _loadData,
        child: CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: CustomSliverDelegate(
                  minHeight: 50, maxHeight: 200, child: getHeader()),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: CustomSliverDelegate(
                child: getTab(),
                minHeight: 50,
                maxHeight: 50,
              ),
            ),
            SliverToBoxAdapter(
              child: getSort(),
            ),
            SliverToBoxAdapter(
              child: getGoods(),
            ),
          ],
        ),
      ),
    );
  }

  Widget getHeader() {
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: getSearch(),
        ),
        Positioned(top: 50, left: 0, right: 0, child: getAd()),
      ],
    );
  }

  /// 搜索
  Widget getSearch() {
    return SizedBox(
      height: 50,
      child: DSSearchTheme(
        data: DSSearchThemeData(iconColor: DSColors.black9),
        child: DSSearch(
          showIcon: true,
          placeholder: "搜索想找货源...",
          onChange: (value) {
            _controller.keyword = value;
            final String temp = value;
            Future.delayed(const Duration(seconds: 1), () {
              if (temp == _controller.keyword) {
                _controller.pageIndex = 1;
                _controller.getData();
              }
            });
          },
        ),
      ),
    );
  }

  /// 广告
  Widget getAd() {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsSourceGuide);
      },
      child: Container(
        color: DSColors.white,
        padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              child: Row(
                children: [
                  Expanded(
                    child: Image.network(
                      CardCommon.longImage,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 35,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.all_inbox_outlined,
                        size: 15,
                        color: DSColors.black9,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      DSText(
                        data: "发现好货/精准推荐",
                        style: TextStyle(fontSize: 8, color: DSColors.black9),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        size: 15,
                        color: DSColors.black9,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      DSText(
                        data: "品质精选/优质保证",
                        style: TextStyle(fontSize: 8, color: DSColors.black9),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.show_chart,
                        size: 15,
                        color: DSColors.black9,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      DSText(
                        data: "收益满满/代理赚钱",
                        style: TextStyle(fontSize: 8, color: DSColors.black9),
                      ),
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

  /// tabBar
  Widget getTab() {
    if (_tabController == null) {
      return Container();
    }
    return Container(
      height: 50,
      color: DSColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: TabBar(
              isScrollable: true,
              unselectedLabelColor: DSColors.black9,
              labelColor: DSColors.primaryColor,
              indicatorSize: TabBarIndicatorSize.label,
              controller: _tabController,
              onTap: (value) {
                _controller.tabIndex = value;
              },
              tabs: _controller.tabList.map((item) {
                return Tab(
                  text: item.name,
                );
              }).toList(),
            ),
          ),
          const SizedBox(width: 10),
          DSTouchable(
            onPress: toAllType,
            child: Icon(
              Icons.clear_all,
              size: 20,
              color: DSColors.black9,
            ),
          ),
        ],
      ),
    );
  }

  /// 排序
  Widget getSort() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      height: 40,
      child: Obx(() {
        return Row(
          children: [
            DSTouchable(
                onPress: () {
                  _controller.sortIndex = 0;
                },
                child: DSText(
                  data: "时间最新",
                  style: TextStyle(
                      color: _controller.sortIndex == 0
                          ? DSColors.black
                          : DSColors.black9,
                      fontSize: 10),
                )),
            const SizedBox(
              width: 20,
            ),
            DSTouchable(
                onPress: () {
                  _controller.sortIndex = 1;
                },
                child: DSText(
                  data: "热度排序",
                  style: TextStyle(
                      color: _controller.sortIndex == 1
                          ? DSColors.black
                          : DSColors.black9,
                      fontSize: 10),
                )),
          ],
        );
      }),
    );
  }

  /// 商品列表
  Widget getGoods() {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
      child: Obx(() {
        return RefreshIndicator(
          onRefresh: _refresh,
          child: DSWaterfallFlow.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _controller.dataList.length,
            gridDelegate:
                const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
            ),
            itemBuilder: (BuildContext context, int index) {
              final goods = _controller.dataList[index];

              return DSTouchable(
                  onPress: () {
                    final List temp = Commons.getGoodsImg(goods.fileJson);
                    Get.toNamed<dynamic>(GoodsPageKeys.goodsSourceDetails,
                        parameters: {
                          "code": goods.code,
                          "goodsSourceImage":
                              temp.isNotEmpty ? temp[0].toString() : ""
                        });
                  },
                  child: GoodsSourceItem(goods: goods));
            },
          ),
        );
      }),
    );
  }

  /// 跳转所有分类
  Future<void> toAllType() async {
    Get.toNamed<dynamic>(GoodsPageKeys.goodsSourceTagTree)
        ?.then((dynamic index) {
      if (index != null) {
        _tabController!.index = index as int;
      }
    });
  }
}

/// 货源商品
class GoodsSourceItem extends StatelessWidget {
  ///
  const GoodsSourceItem({Key? key, required this.goods}) : super(key: key);

  ///
  final GoodsSourceSquareRepositoryDataList goods;

  @override
  Widget build(BuildContext context) {
    /// 图片
    final images = Commons.getGoodsImg(goods.fileJson.toString());

    /// 标题
    final title = goods.name;

    /// 活动标签
    final activityStr = "";

    /// 企业图片
    final companyImage = goods.store?.userHeadimg ?? "";

    /// 企业名称
    final companyName = goods.store?.name ?? "";

    String logistics = "物流商品";

    /// 预计收入
    String profitStr = "";

    int profit = 0;

    /// 价格
    int? price;

    for (final GoodsSourceSquareRepositoryDataListSkus skus in goods.skus) {
      price ??= skus.price;
      if (price < skus.price) {
        price = skus.price;
      }
      final double earnings =
          (skus.suggestedPrice - skus.price) / skus.price * 100;
      if (profit < earnings) {
        profit = earnings.toInt();
        profitStr = "预计收益+$earnings%";
      }
    }

    if (goods.typeCode == "virtual") {
      logistics = "虚拟商品";
    } else if (goods.typeCode == "deposit") {
      logistics = "定金商品";
    } else if (goods.typeCode == "logistics") {
      logistics = "物流商品";
    } else if (goods.typeCode == "service") {
      logistics = "到店自提";
    }

    return Container(
      padding: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                  child: AspectRatio(
                aspectRatio: 1,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12)),
                  child: Hero(
                    tag:
                        "goodsSource_${images.isNotEmpty ? images[0].toString() : ""}",
                    child: Image.network(
                      images.isNotEmpty ? images[0].toString() : "",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ))
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                        child: DSText(
                      data: title,
                      style:
                          TextStyle(fontSize: 14, color: DSColors.color_27292B),
                      maxLines: 1,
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
                          TextStyle(color: DSColors.color_FF6300, fontSize: 12),
                    ),
                    DSText(
                      data: (price ?? 0 / 100).toDouble().toString(),
                      style:
                          TextStyle(color: DSColors.color_FF6300, fontSize: 20),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: DSText(
                    data: profitStr,
                    style: TextStyle(color: DSColors.color_FF6300, fontSize: 8),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 4, bottom: 9),
                  child: Row(
                    children: [
                      // DSTagTheme(
                      //     data: DSTagThemeData(
                      //       borderRadius: 3,
                      //       padding: const EdgeInsets.symmetric(
                      //           horizontal: 4, vertical: 1),
                      //       color: DSColors.color_F8,
                      //       titleStyle: TextStyle(
                      //           fontSize: 10, color: DSColors.color_FF6300),
                      //     ),
                      //     child: DSTag(
                      //       title: "物流商品",
                      //     )),
                      TagTypeGoods(
                        typeCode: goods.typeCode,
                      ),
                      const SizedBox(
                        width: 3,
                      ),
                      TagTypeGoods(
                        typeCode: goods.typeCode,
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 6),
                      child: ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(9)),
                        child: Image.network(
                          companyImage,
                          width: 18,
                          height: 18,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Expanded(
                      child: DSText(
                        data: companyName,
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
