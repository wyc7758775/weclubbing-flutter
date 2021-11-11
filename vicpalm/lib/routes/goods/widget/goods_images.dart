import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:flutter/material.dart';

/// 商品详情的图片
class GoodsImages extends StatelessWidget {
  ///
  const GoodsImages({Key? key, required this.goods}) : super(key: key);

  ///
  final GetGoodsInfoResponseData goods;

  @override
  Widget build(BuildContext context) {
    List images =
        Commons.checkGoodsImages(Commons.getGoodsImg(goods.fileJson ?? ""));

    return Container(
      decoration: BoxDecoration(
        color: DSColors.white,
        border: Border(bottom: BorderSide(width: 12, color: DSColors.color_E5)),
      ),
      child: Column(
        children: images.asMap().keys.map((index) {
          return Image.network(
            images[index].toString(),
            width: MediaQuery.of(context).size.width,
          );
        }).toList(),
      ),
    );
  }
}
