import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/material.dart';

/// 商品管理商品item控制器
class GoodsManageItemController extends GetxController {
  /// 初始化控制器
  GoodsManageItemController();
  /// 商家code
  late String _merchantCode = '';

  ///
  String get merchantCode => _merchantCode;

  /// 商家头像
  late String _merchantHeadImg = '';

  ///
  String get merchantHeadImg => _merchantHeadImg;

  /// 企业名称
  late String _merchantName = '';

  ///
  String get merchantName => _merchantName;

  /// 商品名称
  late var _goodsTitle = '商品名称';

  ///
  String get goodsTitle => _goodsTitle;

  /// 商品头像
  late var _goodsHeadImg = '';

  ///
  String get goodsHeadImg => _goodsHeadImg;

  /// 建议零售价
  late String _suggestedPrice = '0.0';

  ///
  String get suggestedPrice => _suggestedPrice;

  /// 自买商品销量
  late String _totalNum;

  ///
  String get totalNum => _totalNum;

  /// sku商品价格
  late String _goodsPrice = '0.0';

  ///
  String get goodsPrice => _goodsPrice;

  /// 截止时间 默认长期有效
  late String _endTimeText = '未设置截止时间';

  ///
  String get endTimeText => _endTimeText;

  /// 是否支持退货
  late String _returnAbleStr = '支持退货';

  ///
  String get returnAbleStr => _returnAbleStr;

  ///
  late String _autoAgentValue = '一键代理';

  ///
  String get autoAgentValue => _autoAgentValue;

  /// 商品类别 - 实体/虚拟/定金
  String _goodsTypeText = '实体商品';

  ///
  String get goodsTypeText => _goodsTypeText;

  /// 商品类别字体颜色
  Color _goodsTypeFontColor = Colors.black;

  ///
  Color get goodsTypeFontColor => _goodsTypeFontColor;

  /// 货源item 图片列表
  late List<dynamic> _productImages;

  ///
  List<dynamic> get productImages => _productImages;

  /// 过滤自卖商品详情的信息
  void getGoodsItemInfo(GoodsManageReponseList? goodsItemInfo) {
    _merchantHeadImg = goodsItemInfo!.merchant!.bgUrls![0];

    _goodsTitle = goodsItemInfo.title ?? '';

    final Map _goodHeadImg = json.decode(
      goodsItemInfo.fileJson.toString(),
    ) as Map;
    final List images = _goodHeadImg["illustration"] as List;
    _goodsHeadImg = images.isNotEmpty ? images[0].toString() : "";

    _totalNum = goodsItemInfo.totalNum.toString();
    _goodsPrice = getGoodsPrice(
        goodsItemInfo.minPrice.toString(), goodsItemInfo.maxPrice.toString());

    _endTimeText = Util.getEndTimeText(goodsItemInfo.endTime ?? 0);

    final Map<String, Object> goodsTypeMap =
        getGoodsTypeText(goodsItemInfo.product!.typeCode.toString());

    _goodsTypeText = goodsTypeMap['goodsTypeText'].toString();
    // ignore: cast_nullable_to_non_nullable
    _goodsTypeFontColor = goodsTypeMap['goodsTypeTextFontColor'] as Color;
  }

  /// 过滤代理商品的信息
  void getGoodsAgentItemInfo(AgentManageReponseEntityList? goodsItemInfo) {
    if (goodsItemInfo != null && goodsItemInfo.product != null && goodsItemInfo.product!.store != null) {
      if (goodsItemInfo.product!.store!.headimg != null) {
        _merchantHeadImg = goodsItemInfo.product!.store!.headimg!;
      }else if (goodsItemInfo.product!.store!.bgUrls != null && goodsItemInfo.product!.store!.bgUrls!.isNotEmpty) {
        _merchantHeadImg = goodsItemInfo.product!.store!.bgUrls![0];
      }

      if (goodsItemInfo.product!.store!.code != null) {
        _merchantCode = goodsItemInfo.product!.store!.code!;
      }

      _merchantName = goodsItemInfo.product!.store!.name ?? '';
      _goodsTitle = goodsItemInfo.product!.name!;

      final Map _goodHeadImg = json.decode(
        goodsItemInfo.product!.fileJson.toString(),
      ) as Map;
      final List images = _goodHeadImg["illustration"] as List;
      _goodsHeadImg = images.isNotEmpty ? images[0].toString() : "";
      _totalNum = '';
      _goodsPrice = '200';

      final Map<String, Object> goodsTypeMap =
      getGoodsTypeText(goodsItemInfo.product!.typeCode.toString());

      _goodsTypeText = goodsTypeMap['goodsTypeText'].toString();
      _goodsTypeText = goodsTypeMap['goodsTypeText'].toString();
      // ignore: cast_nullable_to_non_nullable
      _goodsTypeFontColor = goodsTypeMap['goodsTypeTextFontColor'] as Color;
    }
  }

  /// 获取商品价格区间
  String getGoodsPrice(String minPrice, String maxPrice) {
    String tempPrice = minPrice;
    if (minPrice != maxPrice) {
      tempPrice += maxPrice;
    }

    return Util.getPriceInFen2yuan(tempPrice);
  }

  /// 过滤货源商品的信息
  void getProductItemInfo(ProductManageReponseList? productItemInfo) {
    final Map<String, Object> goodsTypeMap =
        getGoodsTypeText(productItemInfo!.typeCode.toString());
    _goodsTypeText = goodsTypeMap['goodsTypeText'].toString();
    // ignore: cast_nullable_to_non_nullable
    _goodsTypeFontColor = goodsTypeMap['goodsTypeTextFontColor'] as Color;
    _goodsTitle = productItemInfo.name!;
    _totalNum = '';
    _goodsPrice = getProductPrice(productItemInfo)['price'].toString();
    _suggestedPrice =
        getProductPrice(productItemInfo)['suggestedPrice'].toString();
    _endTimeText = Util.getEndTimeText(productItemInfo.endTime ?? 0);
    _returnAbleStr = productItemInfo.returnAble == 1 ? '支持退货' : '不可退货';
    _autoAgentValue = productItemInfo.autoAgent == 1 ? '一键代理' : '';

    _productImages = Commons.getGoodsImg(productItemInfo.fileJson.toString());
  }

  /// 获取货源价格区间 和建议零售价区间
  Map<String, String> getProductPrice(ProductManageReponseList product) {
    int minPrice = 0;
    int maxPrice = 0;
    int minSuggestedPrice = 0;
    int maxSuggestedPrice = 0;

    /// 还会有sku为空或者为null的情况；这个时候直接返回外外层价格就好
    if (product.skus == null || product.skus!.isEmpty) {
      minPrice = product.price!;
      maxPrice = product.price!;
    }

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

  /// 判断是否是实体商品还是虚拟商品，定金等
  Map<String, Object> getGoodsTypeText(String typeCode) {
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

  /// 跳转企业详情
  void routerMerchantDetail() {
    if (merchantCode.isNotEmpty) {
      Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage, arguments:merchantCode);
    }
  }

  /// 跳转商品详情
  void routerGoodsDetail(String code, String goodsImg) {
    Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
        parameters: {"code": code, "image": goodsImg});
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }
}
