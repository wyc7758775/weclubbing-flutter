import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_recommend_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_recommend_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_recommend_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';

@GetXRouteGetPage(
    name: GoodsPageKeys.goodsRecommend, binding: GoodsRecommendBinding)

/// 掌创推荐
class GoodsRecommend extends StatefulWidget {
  ///
  const GoodsRecommend({Key? key}) : super(key: key);

  @override
  _GoodsRecommendState createState() => _GoodsRecommendState();
}

class _GoodsRecommendState extends State<GoodsRecommend>
    with SingleTickerProviderStateMixin {
  TabController? tabController;

  final controller = Get.find<GoodsRecommendController>();

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      controller.getGoodsClassList();
      getData();
    });
  }

  /// 刷新
  Future<bool> refresh() async {
    controller.pageIndex = 1;
    await controller.getGoodsList();
    return true;
  }

  /// 读取数据
  Future<void> getData() async {
    controller.pageIndex++;
    await controller.getGoodsList();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            getTitle(),
            getTab(),
            getSort(),
            Expanded(child: getGoods()),
          ],
        ));
  }

  Widget getTitle() {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Container(
        height: 45 + MediaQuery.of(context).padding.top,
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top,
        ),
        color: DSColors.primaryColor,
        child: Row(
          children: [
            DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: Container(
                width: 30,
                height: 50,
                margin: const EdgeInsets.only(right: 10),
                child: Center(
                  child: Icon(Icons.keyboard_arrow_left,
                      color: DSColors.white, size: 35),
                ),
              ),
            ),
            Expanded(
              child: DSSearchTheme(
                data: DSSearchThemeData(
                  color: Colors.transparent,
                  padding: 0,
                  backgroundColor: DSColors.white.withOpacity(0.4),
                  iconColor: DSColors.white,
                  hintColor: DSColors.white,
                ),
                child: DSSearch(
                  showIcon: true,
                  placeholder: "搜索商品...",
                  onChange: (String value) {
                    controller.keyWord(value);
                    refresh();
                  },
                ),
              ),
            ),
            DSTouchable(
                child: SizedBox(
              width: 60,
              height: 50,
              child: Center(
                child: DSText(
                  data: "搜索",
                  style: TextStyle(color: DSColors.white, fontSize: 12),
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget getTab() {
    return Obx(() {
      if (controller.tabList.isEmpty) {
        return Container();
      }
      tabController ??=
          TabController(length: controller.tabList.length, vsync: this);
      return Container(
        height: 50,
        color: DSColors.white,
        child: Row(
          children: [
            Expanded(
              child: TabBar(
                isScrollable: true,
                labelColor: DSColors.primaryColor,
                unselectedLabelColor: DSColors.black,
                indicatorSize: TabBarIndicatorSize.label,
                controller: tabController,
                tabs: controller.tabList.map((item) {
                  return Tab(
                    text: item.name,
                  );
                }).toList(),
                onTap: (i) {
                  controller.tabIndex = i;
                },
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(GoodsPageKeys.goodsClassList)
                    ?.then((dynamic value) {
                  controller.tabIndex = value as int;
                  tabController!.index = value;
                });
              },
              child: Icon(
                Icons.more_horiz,
                color: DSColors.black,
                size: 20,
              ),
            )
          ],
        ),
      );
    });
  }

  Widget getSort() {
    final List<String> titles = ["最新商品", "物流商品", "到店商品"];
    return Obx(() {
      return Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.centerLeft,
        child: Wrap(
          spacing: 10,
          children: titles.asMap().keys.map((index) {
            return DSTouchable(
                onPress: () {
                  controller.sortIndex = index;
                },
                child: DSText(
                  data: titles[index],
                  style: TextStyle(
                      color: controller.sortIndex == index
                          ? DSColors.black
                          : DSColors.black9),
                ));
          }).toList(),
        ),
      );
    });
  }

  Widget getGoods() {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
        child: EasyRefresh(
          onRefresh: refresh,
          onLoad: getData,
          controller: controller.easyRefreshController,
          child: DSWaterfallFlow.builder(
            itemCount: controller.dataList.length,
            gridDelegate:
                const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemBuilder: (BuildContext context, int index) {
              final _goods = controller.dataList[index];
              final _company = _goods.merchant;

              final image = Commons.getGoodsPoster(_goods.fileJson.toString());

              final int _price = _goods.minPrice;
              return DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                      parameters: {"code": _goods.code, "image": image});
                },
                child: VideoGoodsView(
                  companyName: _company.name,
                  goodsName: _goods.title,
                  companyImage: _company.bgUrls[0],
                  price: (_price / 100).toDouble().toString(),
                  goodsImage: image,
                  logistics: _goods.addressType,
                  goodsProductType: _goods.product.typeCode,
                  typeCode: _goods.typeCode,
                  typeCodeName: _goods.typeCodeName,
                ),
              );
            },
          ),
        ),
      );
    });
  }
}
