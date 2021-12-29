import 'dart:convert';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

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

    params['endTimeText'] = getEndTimeSrt(goodsItemInfo.endTime ?? 0);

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

    params['endTimeText'] = getEndTimeSrt(productItemInfo.endTime ?? 0);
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

  ///结束时间距离现在还有 XXX 结束 单位时间戳，毫秒
  static String getEndTimeSrt(int endTime) {
    int nowTime = DateTime.now().millisecondsSinceEpoch;
    String strEndTime = "";

    int days = 0;
    int hours = 0;
    int minutes = 0;
    int seconds = 0;

    if (nowTime < endTime) {
      days = ((endTime - nowTime) / (24 * 3600 * 1000)).floor();

      //计算出小时数
      int leave1 = (endTime - nowTime) % (24 * 3600 * 1000);//计算天数后剩余的毫秒数
      hours = (leave1 / (3600 * 1000)).floor();
      //计算相差分钟数
      int leave2 = leave1 % (3600 * 1000);        //计算小时数后剩余的毫秒数
      minutes = (leave2 / (60 * 1000)).floor();
      //计算相差秒数
      int leave3 = leave2 % (60 * 1000);      //计算分钟数后剩余的毫秒数
      seconds = (leave3 / 1000).floor();
      String dayStr = days > 0 ? days.toString() + '天 ' : '';
      String hourStr = hours < 10 ? '0' + hours.toString() : hours.toString();
      String minStr = minutes < 10 ? '0' + minutes.toString() : minutes.toString();
      String secStr = seconds < 10 ? '0' + seconds.toString() : seconds.toString();
      if (seconds == 60) {
        minutes += 1;
        seconds = 0;
      }
      if (minutes == 60) {
        hours += 1;
        minutes = 0;
      }
      if (hours == 24) {
        days += 1;
        hours = 0;
      }

      if (days > 365) {
        strEndTime = '长期有效';
      } else {
        strEndTime = dayStr + hourStr + " : " + minStr + " : " + secStr;
      }
    }
    return strEndTime;
  }


  /// 检查金额是否填写正确，单位元
  static bool checkAmount(String amount, {bool checkZero = false}) {
    double? dAmount = double.tryParse(amount);
    if (dAmount == null) {
      DSToast.show(text: '金额格式不对');
      return false;
    }else if (dAmount < 0) {
      DSToast.show(text: '金额不能负数');
      return false;
    }else if (dAmount.abs() < 0.000001 && checkZero) {
      DSToast.show(text: '金额不能为0');
      return false;
    }else if (dAmount > 990000) {
      DSToast.show(text: '输入金额不能大于99万');
      return false;
    }

    // RegExp exp = RegExp(r"/(^[1-9]([0-9]+)?(\.[0-9]{1,2})?$)|(^(0){1}$)|(^[0-9]\.[0-9]([0-9])?$)/");
    // RegExp exp = RegExp(r"/(^(0){1}$)/");
    // if(!exp.hasMatch(amount)){
    //   DSToast.show(text: '金额格式不对');
    //   return false;
    // }

    return true;
  }

  /// 检查库存是否填写正确
  static bool checkStock(String stock) {
    double? dStock = double.tryParse(stock);
    if (dStock == null) {
      DSToast.show(text: '库存格式不对');
      return false;
    }else if (dStock < 0) {
      DSToast.show(text: '库存不能负数');
      return false;
    }else if (dStock > 100000) {
      DSToast.show(text: '输入库存不能大于10万');
      return false;
    }
    List<String> stockList = stock.split(".");
    if (stockList.length > 1) {
      DSToast.show(text: "库存格式不对");
      return false;
    }
    return true;
  }

  /// 检查重量是否填写正确，单位千克
  static bool checkWeight(String weight) {
    double? dWeight = double.tryParse(weight);
    if (dWeight == null) {
      DSToast.show(text: '重量格式不对');
      return false;
    }else if (dWeight < 0) {
      DSToast.show(text: '重量不能负数');
      return false;
    }else if (dWeight.abs() < 0.000001) {
      DSToast.show(text: '重量不能为0');
      return false;
    }else if (dWeight > 100000) {
      DSToast.show(text: '输入重量不能大于10万');
      return false;
    }
    List<String> weightList = weight.split(".");
    if (weightList.length > 1 && weightList[1].length > 3) {
      DSToast.show(text: "重量单位不能小于1克！");
      return false;
    }
    return true;
  }
}
