import 'dart:convert';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';

/// util
class GoodsManageUtil {
  /// 单例
  factory GoodsManageUtil() {
    _singleton ??= GoodsManageUtil._();
    return _singleton!;
  }

  /// 单例
  static GoodsManageUtil? _singleton;

  /// 构造
  GoodsManageUtil._();

  /// 过滤自卖商品的信息
  static Map<String, dynamic> getGoodsItemInfo(GoodsManageReponseList goodsItemInfo) {
    final Map<String, dynamic> params = <String, dynamic>{};
    if (goodsItemInfo.merchant != null &&
        goodsItemInfo.merchant!.bgUrls != null &&
        goodsItemInfo.merchant!.bgUrls!.isNotEmpty) {
      params['merchantHeadImg'] = goodsItemInfo.merchant!.bgUrls![0];
    }
    if (goodsItemInfo.title != null) {
      params['goodsTitle'] = goodsItemInfo.title!;
    }
    if (goodsItemInfo.fileJson != null && goodsItemInfo.fileJson!.isNotEmpty) {
      final Map _goodHeadImg = json.decode(
        goodsItemInfo.fileJson.toString(),
      ) as Map;
      final List images = _goodHeadImg["illustration"] as List;
      params['goodsHeadImg'] = images.isNotEmpty ? images[0].toString() : "";
    }
    if (goodsItemInfo.totalNum != null) {
      params['totalNum'] = goodsItemInfo.totalNum.toString();
    }

    if (goodsItemInfo.totalNum != null) {
      params['goodsPrice'] = getGoodsPrice(
          goodsItemInfo.minPrice.toString(), goodsItemInfo.maxPrice.toString());
    }

    params['endTimeText'] = Util.getEndTimeText(goodsItemInfo.endTime ?? 0);

    if (goodsItemInfo.product != null &&
        goodsItemInfo.product!.typeCode != null) {
      final Map<String, Object> goodsTypeMap =
          getGoodsTypeText(goodsItemInfo.product!.typeCode.toString());
      params['goodsTypeText'] = goodsTypeMap['goodsTypeText'].toString();
      params['goodsTypeFontColor'] =
          goodsTypeMap['goodsTypeTextFontColor'] as Color;
    }

    if (goodsItemInfo.status != null) {
      if (goodsItemInfo.status == 2) {
        params['strStatus'] = "已下架";
      } else if (goodsItemInfo.status == 3) {
        params['strStatus'] = "已过期";
      } else if (goodsItemInfo.status == 4) {
        params['strStatus'] = "商品被下架";
      }
    }
    if (goodsItemInfo.product != null && goodsItemInfo.product!.status != null) {
      if (goodsItemInfo.product!.status == 2) {
        params['strStatus'] = "货源已下架";
      } else if (goodsItemInfo.product!.status == 3) {
        params['strStatus'] = "货源已过期";
      } else if (goodsItemInfo.product!.status == 4) {
        params['strStatus'] = "货源被下架";
      }
    }

    return params;
  }

  /// 过滤货源商品的信息
  static Map<String, dynamic> getProductItemInfo(ProductManageReponseList productItemInfo) {
    final Map<String, dynamic> params = <String, dynamic>{};
    if (productItemInfo.typeCode != null) {
      final Map<String, Object> goodsTypeMap =
      getGoodsTypeText(productItemInfo.typeCode.toString());
      params['goodsTypeText'] = goodsTypeMap['goodsTypeText'].toString();
      params['goodsTypeFontColor'] =
      goodsTypeMap['goodsTypeTextFontColor'] as Color;
    }
    params['totalNum'] = '';
    params['goodsPrice'] = getProductPrice(productItemInfo)['price'].toString();
    params['suggestedPrice'] = getProductPrice(productItemInfo)['suggestedPrice'].toString();

    params['endTimeText'] = Util.getEndTimeText(productItemInfo.endTime ?? 0);
    params['returnAbleStr'] = productItemInfo.returnAble == 1 ? '支持退货' : '不可退货';
    params['autoAgentValue'] = productItemInfo.autoAgent == 1 ? '一键代理' : '';
    if (productItemInfo.fileJson != null && productItemInfo.fileJson!.isNotEmpty) {
      params['productImages'] = Commons.getGoodsImg(productItemInfo.fileJson.toString());
    }
    if (productItemInfo.status != null) {
      if (productItemInfo.status == 2) {
        params['strStatus'] = "已下架";
      } else if (productItemInfo.status == 3) {
        params['strStatus'] = "已过期";
      } else if (productItemInfo.status == 4) {
        params['strStatus'] = "被下架";
      }
    }
    return params;
  }

  /// 过滤代理商品的信息
  static Map<String, dynamic> getGoodsAgentItemInfo(AgentManageReponseEntityList? goodsItemInfo) {
    final Map<String, dynamic> params = <String, dynamic>{};
    if (goodsItemInfo != null && goodsItemInfo.product != null && goodsItemInfo.product!.store != null) {
      if (goodsItemInfo.product!.store!.headimg != null) {
        params['merchantHeadImg'] = goodsItemInfo.product!.store!.headimg;
      }else if (goodsItemInfo.product!.store!.bgUrls != null && goodsItemInfo.product!.store!.bgUrls!.isNotEmpty) {
        params['merchantHeadImg'] = goodsItemInfo.product!.store!.bgUrls![0];
      }

      if (goodsItemInfo.product!.store!.code != null) {
        params['merchantCode'] = goodsItemInfo.product!.store!.code;
      }
      params['merchantName'] = goodsItemInfo.product!.store!.name ?? '';
      params['goodsTitle'] = goodsItemInfo.product!.name ?? '';

      if (goodsItemInfo.product!.fileJson != null && goodsItemInfo.product!.fileJson!.isNotEmpty) {
        final Map goodHeadImg = json.decode(
          goodsItemInfo.product!.fileJson.toString(),
        ) as Map;
        final List images = goodHeadImg["illustration"] as List;
        params['goodsHeadImg'] = images.isNotEmpty ? images[0].toString() : "";
      }

      params['totalNum'] = '';
      params['goodsPrice'] = '200';

      if (goodsItemInfo.product!.typeCode != null) {
        final Map<String, Object> goodsTypeMap =
        getGoodsTypeText(goodsItemInfo.product!.typeCode.toString());

        params['goodsTypeText'] = goodsTypeMap['goodsTypeText'].toString();
        params['goodsTypeFontColor'] = goodsTypeMap['goodsTypeTextFontColor'] as Color;
      }

      if (goodsItemInfo.status != null) {
        if (goodsItemInfo.status == 2) {
          params['strStatus'] = "已下架";
        } else if (goodsItemInfo.status == 3) {
          params['strStatus'] = "已过期";
        } else if (goodsItemInfo.status == 4) {
          params['strStatus'] = "商品被下架";
        }
      }
      if (goodsItemInfo.product != null && goodsItemInfo.product!.status != null) {
        if (goodsItemInfo.product!.status == 2) {
          params['strStatus'] = "货源已下架";
        } else if (goodsItemInfo.product!.status == 3) {
          params['strStatus'] = "货源已过期";
        } else if (goodsItemInfo.product!.status == 4) {
          params['strStatus'] = "货源被下架";
        }
      }
    }
    return params;
  }


  /// 判断是否是实体商品还是虚拟商品，定金等
  static Map<String, Object> getGoodsTypeText(String typeCode) {
    String tempGoodsTypeText = '实体商品';
    Color tmepGoodsTypeTextFontColor = DSColors.black;

    final bool isEntityProduct = Util.entityProduct.contains(typeCode);
    final bool isVirtualProduct = Util.virtualProduct.contains(typeCode);
    final bool isDepositProduct = Util.depositProduct.contains(typeCode);

    if (isEntityProduct) {
      tempGoodsTypeText = '实体商品';
      tmepGoodsTypeTextFontColor = DSColors.primaryColor;
    } else if (isVirtualProduct) {
      tempGoodsTypeText = '虚拟商品';
      tmepGoodsTypeTextFontColor = DSColors.color_FFB74D;
    } else if (isDepositProduct) {
      tempGoodsTypeText = '定金商品';
      tmepGoodsTypeTextFontColor = DSColors.color_FFB74D;
    }

    return {
      'goodsTypeText': tempGoodsTypeText,
      'goodsTypeTextFontColor': tmepGoodsTypeTextFontColor
    };
  }

  /// 获取商品价格区间
  static String getGoodsPrice(String minPrice, String maxPrice) {
    String tempPrice = minPrice;
    if (minPrice != maxPrice) {
      tempPrice += maxPrice;
    }

    return Util.getPriceInFen2yuan(tempPrice);
  }

  /// 获取货源价格区间 和建议零售价区间
  static Map<String, String> getProductPrice(ProductManageReponseList product) {
    int minPrice = 0;
    int maxPrice = 0;
    int minSuggestedPrice = 0;
    int maxSuggestedPrice = 0;

    /// 还会有sku为空或者为null的情况；这个时候直接返回外外层价格就好
    if (product.skus == null || product.skus!.isEmpty) {
      minPrice = product.price!;
      maxPrice = product.price!;
    }else {
      minPrice = product.skus![0].price!;
      maxPrice = product.skus![0].price!;
      minSuggestedPrice = product.skus![0].suggestedPrice!;
      maxSuggestedPrice = product.skus![0].suggestedPrice!;

      for (int i = 0; i < product.skus!.length; i++) {
        if (product.skus![i].price! < minPrice) {
          minPrice = product.skus![i].price!;
        }
        if (product.skus![i].price! > maxPrice) {
          maxPrice = product.skus![i].price!;
        }

        if (product.skus![i].suggestedPrice! < minSuggestedPrice) {
          minSuggestedPrice = product.skus![i].suggestedPrice!;
        }
        if (product.skus![i].suggestedPrice! > minSuggestedPrice) {
          maxSuggestedPrice = product.skus![i].suggestedPrice!;
        }
      }
    }

    final String minPriceText =
    Util.getPriceInFen2yuan(minPrice.toString(), sample: true);
    final String maxPriceText =
    Util.getPriceInFen2yuan(maxPrice.toString(), sample: true);

    final String minSuggestedPriceText =
    Util.getPriceInFen2yuan(minSuggestedPrice.toString(), sample: true);
    final String maxSuggestedPriceText =
    Util.getPriceInFen2yuan(maxSuggestedPrice.toString(), sample: true);

    String finalPriceText = '0';
    String finalSuggestedPriceText = '0';
    // 最大最小值如果相等的话 就只返回一个就行了
    if (minPriceText == maxPriceText) {
      finalPriceText = minPriceText;
    } else {
      finalPriceText = '$minPriceText - $maxPriceText';
    }

    if (minSuggestedPriceText == maxSuggestedPriceText) {
      finalSuggestedPriceText = minSuggestedPriceText;
    } else {
      finalSuggestedPriceText =
      '$minSuggestedPriceText - $maxSuggestedPriceText';
    }

    return {'price': finalPriceText, 'suggestedPrice': finalSuggestedPriceText};
  }

  ///判断是否是视频
  static bool isVideo(String url) {
    if (url.toString().endsWith(".mp4") ||
        url.toString().endsWith(".3gp") ||
        url.toString().endsWith(".avi") ||
        url.toString().endsWith(".mpeg") ||
        url.toString().endsWith(".mov") ||
        url.toString().endsWith(".m4v") ||
        url.toString().endsWith(".flv") ||
        url.toString().endsWith(".MP4") ||
        url.toString().endsWith(".3GP") ||
        url.toString().endsWith(".AVI") ||
        url.toString().endsWith(".MPEG") ||
        url.toString().endsWith(".MOV") ||
        url.toString().endsWith(".M4V") ||
        url.toString().endsWith(".FLV")) {
      return true;
    }
    return false;
  }

  ///取图片第 x 帧
  static String videoShotImg(String uri, {int x = 1}) {
    int videoImageFrame = x * 1000;
    return '$uri?x-oss-process=video/snapshot,t_$videoImageFrame,f_jpg,ar_auto';
  }
}
