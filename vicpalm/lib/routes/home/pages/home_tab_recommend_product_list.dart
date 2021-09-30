import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/simple_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_product_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart' show OssHelper;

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

  final _listController = DSListController<GetRecommendProductListItem>();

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
      child: DSList<GetRecommendProductListItem>.waterfallFlow(
        listController: _listController,
        primary: true,
        refreshable: false,
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowMainAxisSpacing: 10,
        waterfallFlowCrossAxisSpacing: 10,
        firstRefreshWidget: const SizedBox.shrink(),
        dataToJson: (item) => item.toJson(),
        dataFromJson: (item) => GetRecommendProductListItem().fromJson(item),
        requestNetworkData: _controller.getRecommendProductListByPageIndex,
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        itemBuilder: _itemBuilder,
        refresherFooter: DSRefresherClassicalFooter(
          padding: EdgeInsets.only(bottom: _safe + 88),
        ),
      ),
    );
  }

  Widget _placeholderBuilder(GetRecommendProductListItem item, int index) {
    return SimpleGoodsView(
      goodsName: item.title,
      price: item.minPriceYuan,
    );
  }

  Widget _itemBuilder(GetRecommendProductListItem item, int index) {
    final _image =
        OssHelper.resizeImage(_getGoodsImage(item), width: 500, height: 500);
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
            parameters: {"code": item.code!, "image": _image});
      },
      child: SimpleGoodsView(
        goodsName: item.title,
        price: item.minPriceYuan,
        goodsImage: _image,
      ),
    );
  }

  String _getGoodsImage(GetRecommendProductListItem item) {
    String _image = '';
    try {
      final Map _goodsImages = json.decode(
        item.fileJson.toString(),
      ) as Map;
      final images = (_goodsImages["illustration"] ??
          _goodsImages["longPicture"]) as List?;
      _image = images != null && images.isNotEmpty ? images[0].toString() : "";
    } catch (_) {}
    return _image;
  }
}
