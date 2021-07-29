import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';

/// 商品管理商品item控制器
class GoodsManageItemController extends GetxController {
  /// 初始化控制器
  GoodsManageItemController();

  /// 商品名称
  late var _goodsTitle = '商品名称';

  ///
  String get goodsTitle => _goodsTitle;

  /// 商品头像
  late var _goodsHeadImg = '';

  ///
  String get goodsHeadImg => _goodsHeadImg;

  /// 自买商品销量
  late String _totalNum = '0';

  ///
  String get totalNum => _totalNum;

  /// sku商品价格
  late String _goodsPrice = '0.0';

  ///
  String get goodsPrice => _goodsPrice;

  /// 获取商品详情的信息
  void getGoodsItemInfo(GoodsManageReponseList? goodsItemInfo) {
    _goodsTitle = goodsItemInfo?.title ?? '';

    final Map _goodHeadImg = json.decode(
      goodsItemInfo!.fileJson.toString(),
    ) as Map;
    final List images = _goodHeadImg["illustration"] as List;
    _goodsHeadImg = images.isNotEmpty ? images[0].toString() : "";

    _totalNum = goodsItemInfo.totalNum.toString();
    _goodsPrice = getGoodsPrice(
        goodsItemInfo.minPrice.toString(), goodsItemInfo.maxPrice.toString());
  }

  /// 获取商品
  String getGoodsPrice(String minPrice, String maxPrice) {
    String tempPrice = minPrice;
    if (minPrice != maxPrice) {
      tempPrice += maxPrice;
    }

    return getPriceInFen2yuan(tempPrice);
  }

  /// fen2yuan
  String getPriceInFen2yuan(String paramsPrice) {
    final double tempPrice = double.parse(paramsPrice);
    final double filtterYuan = tempPrice / 100;
    final String finalyPrice = filtterRadixPoint(filtterYuan).toString();

    return finalyPrice;
  }

  /// 删除掉转化后的小数点
  int filtterRadixPoint(double p) {
    return p.truncate();
  }

  /// 判断是否是实体商品还是虚拟商品，定金等

// const TNTITY_TYPE = ['logistics', 'service', 'baking']
// const VIRTUAL_TYPE = ['virtual', 'deposit', 'estate']

// exports.getTypeCodeType = function (typeCode) {
//     var type = "";
//     if (VIRTUAL_TYPE.includes(typeCode)) {
//         type = 'VirtualProduct';
//     } else if (TNTITY_TYPE.includes(typeCode)) {
//         type = 'EntityProduct';
//     } else if (typeCode == 'fresh') {
//         type = 'FreshProduct';
//     }
//     return type;
// };

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }
}
