import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_plaza_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/pages/video_plaza_list.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart' show OssHelper;

/// 首页视频广场列表
class HomeTabVideoPlazaList extends StatefulWidget {
  /// 构造
  const HomeTabVideoPlazaList({Key? key}) : super(key: key);

  @override
  _HomeTagRecommendProductListState createState() =>
      _HomeTagRecommendProductListState();
}

class _HomeTagRecommendProductListState extends State<HomeTabVideoPlazaList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final _homeController = Get.find<HomeController>();

  final _controller = Get.find<VideoPlazaController>();

  /// 列表控制器
  final _listController = DSListController<GetVideoPlazaListItem>();

  late Worker _refreshWorker;

  @override
  void initState() {
    super.initState();
    _refreshWorker = ever(_homeController.refreshHomeTabPageCount, (_) {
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
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DSList<GetVideoPlazaListItem>.list(
        listController: _listController,
        primary: true,
        refreshable: false,
        frameRendering: true,
        dataToJson: (item) => item.toJson(),
        dataFromJson: (item) => GetVideoPlazaListItem().fromJson(item),
        requestNetworkData: _controller.getVideoPlazaListByPageIndex,
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        itemBuilder: _itemBuilder,
        refresherFooter: DSRefresherClassicalFooter(
          padding: EdgeInsets.only(bottom: _safe + 88),
        ),
      ),
    );
  }

  Widget _placeholderBuilder(GetVideoPlazaListItem item, int index) {
    final order = item.orderEvent;
    return VideoPlazaGoodsView(
      goodsName: item.title,
      price: order?.minPrice.toString(),
      logistics: order?.typeCode,
      typeCode: order?.typeCode,
      typeCodeName: order?.eventTypeName,
    );
  }

  Widget _itemBuilder(GetVideoPlazaListItem item, int index) {
    final _order = item.orderEvent;
    final _jsonUrl = _getJsonUrl(item);
    final _video = _jsonUrl.firstWhereOrNull((e) => e.type == 'video');
    final _text = _jsonUrl.firstWhereOrNull((e) => e.type == 'text');
    final image = _video?.image ?? _video?.value ?? item.url ?? "";
    final title = _text?.value ?? "";

    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(
          VideoPlazaPageKeys.videoPlazaList,
          arguments: VideoPlazaListPageProps(
              list: _listController.list,
              pageCount: _listController.pageCount,
              data: item,
              index: index,
              onLike: _handleLike),
        );
      },
      child: VideoPlazaGoodsView(
        title: title,
        videoUrl: OssHelper.snapshotVideo(image, w: 200, h: 0, force: true),
        goodsName: item.title,
        goodsImage: OssHelper.resizeImage(_getGoodsImage(item)),
        price: _order?.minPrice.toString(),
        logistics: _order?.typeCode,
        typeCode: _order?.typeCode,
        typeCodeName: _order?.eventTypeName,
      ),
    );
  }

  List<GetVideoPlazaListItemJsonUrlItem> _getJsonUrl(
      GetVideoPlazaListItem item) {
    List<dynamic> _urls = <dynamic>[];
    try {
      _urls =
          (json.decode(item.jsonUrl ?? '') as List<dynamic>?) ?? <dynamic>[];
    } catch (_) {}
    final _arr = <GetVideoPlazaListItemJsonUrlItem>[];
    if (_urls.isNotEmpty) {
      for (final _map in _urls) {
        if (_map != null && _map is Map) {
          _arr.add(GetVideoPlazaListItemJsonUrlItem()
              .fromJson(_map as Map<String, dynamic>));
        }
      }
    }
    return _arr;
  }

  String _getGoodsImage(GetVideoPlazaListItem item) {
    final _order = item.orderEvent;
    String _image = '';
    if (_order == null) {
      return _image;
    }
    try {
      final Map _goodsImages = json.decode(
        _order.image.toString(),
      ) as Map;
      final images = (_goodsImages["illustration"] ??
          _goodsImages["longPicture"]) as List?;
      _image = images != null && images.isNotEmpty ? images[0].toString() : "";
    } catch (_) {}
    return _image;
  }

  void _handleLike(GetVideoPlazaListItem item, int index, bool isLike) {
    bool _shouldUpdate = false;
    for (final _item in _listController.list) {
      if (item.merchantCode != null &&
          _item.merchantCode! != null &&
          _item.merchantCode == item.merchantCode) {
        _item.collect = isLike ? 1 : 0;
        _listController.upadteAt(index, _item);
        _shouldUpdate = true;
      }
    }
    if (_shouldUpdate) {
      setState(() {});
    }
  }
}
