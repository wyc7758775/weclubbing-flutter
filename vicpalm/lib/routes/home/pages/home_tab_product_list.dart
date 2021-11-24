import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart' show OssHelper;

/// 视频商品
class HomeTabProductList extends StatefulWidget {
  /// 构造
  const HomeTabProductList({Key? key}) : super(key: key);

  @override
  _HomeTabProductListState createState() => _HomeTabProductListState();
}

class _HomeTabProductListState extends State<HomeTabProductList>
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
        cacheable: false,
        refreshable: false,
        frameRendering: true,
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowMainAxisSpacing: 10,
        waterfallFlowCrossAxisSpacing: 10,
        // dataToJson: (item) => item.toJson(),
        // dataFromJson: (item) => HomeProductModel().fromJson(item),
        requestNetworkData: _controller.getProductListByPageIndex,
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        itemBuilder: _itemBuilder,
        refresherFooter: DSRefresherClassicalFooter(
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
      logistics: item.addressType,
      typeCode: item.typeCode,
      goodsProductType: item.product?.typeCode,
      typeCodeName: item.typeCodeName,
    );
  }

  Widget _itemBuilder(HomeProductModel item, int index) {
    final _company = item.merchant;
    final _image = OssHelper.resizeImage(_getGoodsImage(item));
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
            parameters: {"code": item.code!, "image": _image});
      },
      child: VideoGoodsView(
        companyName: _company?.name,
        goodsName: item.title,
        companyImage: OssHelper.resizeImage(_company?.bgUrls?[0] ?? ""),
        price: item.minPriceYuan,
        goodsImage: _image,
        logistics: item.addressType,
        typeCode: item.typeCode,
        goodsProductType: item.product?.typeCode,
        typeCodeName: item.typeCodeName,
      ),
    );
  }

  String _getGoodsImage(HomeProductModel item) {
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
