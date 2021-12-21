import 'dart:convert';

import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_goods_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 短视频-列表项
class LiveShortVideoGoodsListItemWidget extends StatelessWidget {
  /// 构造
  const LiveShortVideoGoodsListItemWidget({
    Key? key,
    this.selectable = false,
    this.selected = false,
    required this.item,
    required this.index,
  }) : super(key: key);

  ///
  final bool selectable;

  ///
  final bool selected;

  ///
  final LiveGetShortVideoGoodsListItem item;

  ///
  final int index;

  @override
  Widget build(BuildContext context) {
    final _company = item.merchant;
    final _image = OssHelper.resizeImage(_getGoodsImage());
    final _itemWidget = VideoGoodsView(
      companyName: _company?.name,
      goodsName: item.title,
      companyImage: OssHelper.resizeImage(_company?.bgUrls?[0] ?? ""),
      price: item.minPriceYuan,
      goodsImage: _image,
      logistics: item.addressType,
      typeCode: item.typeCode,
      goodsProductType: item.product?.typeCode,
      typeCodeName: item.typeCodeName,
    );
    if (!selectable) {
      return _itemWidget;
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          _itemWidget,
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: context.color_black_50,
                borderRadius:
                    const BorderRadius.only(bottomLeft: Radius.circular(12)),
              ),
              child: Icon(
                selected ? Icons.check_circle_outline : Icons.circle_outlined,
                size: 20,
                color: context.color_white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getGoodsImage() {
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
