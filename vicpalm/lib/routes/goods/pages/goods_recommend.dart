import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_recommend_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_recommend_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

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

    controller.getGoodsClassList().then((value) {
      tabController =
          TabController(length: controller.tabList.length, vsync: this);
    });
  }

  /// 刷新
  Future<bool> refresh() async {
    controller.pageIndex = 1;
    await getData();
    return true;
  }

  /// 读取数据
  Future<void> getData() async {
    await controller.getGoodsList();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        title: getTitle(),
        body: Column(
          children: [
            getTab(),
            getSort(),
            getGoods(),
          ],
        ));
  }

  Widget getTitle() {
    return DSSearchTheme(
      data: DSSearchThemeData(
          backgroundColor: Colors.transparent,
          color: DSColors.white.withOpacity(0.2),
          iconColor: DSColors.white,
          hintColor: DSColors.white,
          hintSize: 10),
      child: DSSearch(
        placeholder: "搜索商品...",
        showIcon: true,
      ),
    );
  }

  Widget getTab() {
    return Obx(() {
      return Container(
        height: 50,
        color: DSColors.white,
        child: Row(
          children: [
            Expanded(
              child: TabBar(
                tabs: controller.tabList.map((item) {
                  return Tab(
                    text: item.name,
                  );
                }).toList(),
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
        child: Wrap(
          children: titles.asMap().keys.map((index) {
            return DSTouchable(
                onPress: () {
                  controller.sortIndex = index;
                },
                child: DSText(
                  data: titles[index],
                  style: TextStyle(
                      color: controller.pageIndex == index
                          ? DSColors.black
                          : DSColors.black9),
                ));
          }).toList(),
        ),
      );
    });
  }

  Widget getGoods() {
    return Container(
      padding: EdgeInsets.only(left: 12, right: 12, bottom: 10),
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
            return Container();

            // final _goods = _controller.dataList[index].orderEvent;
            // final _company = _goods.merchant;
            //
            // final image = Commons.getGoodsPoster(
            //     _goods.fileJson.toString());
            //
            // int? _price = _goods.priceYuan;
            // for (final GetGoodsInfoResponseDataOnshelfOnshelfSkus sku
            // in _goods.onshelf?.onshelfSkus ?? []) {
            //   _price ??= sku.price!;
            //   if (sku.price != null && sku.price! <= _price) {
            //     _price = sku.price;
            //   }
            // }
            // return DSTouchable(
            //   onPress: () {
            //     Get.toNamed<dynamic>(
            //         GoodsPageKeys.goodsDetailsPage,
            //         parameters: {
            //           "code": _goods.code!,
            //           "image": image
            //         });
            //   },
            //   child: VideoGoodsView(
            //     companyName: _company?.name,
            //     goodsName: _goods.title,
            //     companyImage: _company?.bgUrls?[0] ?? "",
            //     price: (_price ?? 0 / 100).toDouble().toString(),
            //     goodsImage: image,
            //     logistics: _goods.product?.typeCode,
            //     typeCode: _goods.typeCode,
            //     typeCodeName: _goods.typeCodeName,
            //   ),
            // );
          },
        ),
      ),
    );
  }
}
