import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/11/8 21:03
/// 说明: 商品item
class GoodsItem extends StatelessWidget {
  /// 构造函数
  GoodsItem({
    required this.item,
    this.onTap,
    this.goodsLine = 2,
    Key? key,
  }) : super(key: key);

  /// 数据项
  HomeProductModel item;

  /// 点击事件
  Function()? onTap;

  /// 商品名称显示行数
  int goodsLine;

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

  @override
  Widget build(BuildContext context) {
    final _company = item.merchant;
    final _image = OssHelper.resizeImage(_getGoodsImage(item));
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(
          GoodsPageKeys.goodsDetailsPage,
          parameters: {
            "code": item.code!,
            "image": _image,
          },
        );
      },
      child: VideoGoodsView(
        companyName: _company?.name,
        goodsName: item.title,
        companyImage: OssHelper.resizeImage(_company?.bgUrls?[0] ?? ""),
        price: item.minPriceYuan,
        goodsImage: _image,
        logistics: item.addressType ?? "",
        typeCode: item.typeCode,
        goodsProductType: item.product?.typeCode ?? "",
        typeCodeName: item.typeCodeName,
        goodsLine: goodsLine,
      ),
    );
  }
}
