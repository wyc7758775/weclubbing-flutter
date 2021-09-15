import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 视频商品
class HomeTagProductList extends StatefulWidget {
  /// 构造
  const HomeTagProductList({Key? key}) : super(key: key);

  @override
  _HomeTagProductListState createState() => _HomeTagProductListState();
}

class _HomeTagProductListState extends State<HomeTagProductList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final _controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: DSList<HomeProductModel>.waterfallFlow(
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
        ),
      ),
    );
  }

  Widget _placeholderBuilder(HomeProductModel item, int index) {
    return const SizedBox.shrink();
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
        // id: item.id!,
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
