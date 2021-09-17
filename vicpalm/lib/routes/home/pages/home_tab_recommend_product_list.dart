import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 视频商品
class HomeTabRecommendProductList extends StatefulWidget {
  /// 构造
  const HomeTabRecommendProductList({Key? key}) : super(key: key);

  @override
  _HomeTabRecommendProductListState createState() =>
      _HomeTabRecommendProductListState();
}

class _HomeTabRecommendProductListState
    extends State<HomeTabRecommendProductList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final _controller = Get.find<HomeController>();

  final _listController = DSListController<HomeProductModel>();

  late Worker _refreshWorker;

  @override
  void initState() {
    super.initState();
    _refreshWorker = ever(_controller.refreshHomeTabPageCount, (_) {
      if (mounted) {
        _listController.silentRefresh();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _refreshWorker.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final _safe = MediaQuery.of(context).padding.bottom;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DSList<HomeProductModel>.waterfallFlow(
        listController: _listController,
        primary: true,
        refreshable: false,
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowMainAxisSpacing: 10,
        waterfallFlowCrossAxisSpacing: 10,
        firstRefreshWidget: const SizedBox.shrink(),
        dataToJson: (item) => item.toJson(),
        dataFromJson: (item) => HomeProductModel().fromJson(item),
        requestNetworkData: _controller.getProductListByPageIndex,
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        itemBuilder: _itemBuilder,
        footer: DSRefresherClassicalFooter(
          padding: EdgeInsets.only(bottom: _safe + 88),
        ),
      ),
    );
  }

  Widget _placeholderBuilder(HomeProductModel item, int index) {
    final _company = item.merchant;
    return VideoGoodsView(
      companyName: _company?.name,
      goodsName: item.title,
      price: item.minPriceYuan,
      logistics: item.product?.typeCode,
      typeCode: item.typeCode,
      typeCodeName: item.typeCodeName,
    );
  }

  Widget _itemBuilder(HomeProductModel item, int index) {
    final _company = item.merchant;
    final Map _goodsImages = json.decode(
      item.fileJson.toString(),
    ) as Map;
    final List images = _goodsImages["illustration"] as List;
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
            parameters: {"code": item.code!, "image": images[0].toString()});
      },
      child: VideoGoodsView(
        companyName: _company?.name,
        goodsName: item.title,
        companyImage: _company?.bgUrls?[0] ?? "",
        price: item.minPriceYuan,
        goodsImage: images.isNotEmpty ? images[0].toString() : "",
        logistics: item.product?.typeCode,
        typeCode: item.typeCode,
        typeCodeName: item.typeCodeName,
      ),
    );
  }
}
