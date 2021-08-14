import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:flutter/material.dart';

/// 商品管理商品item控制器
class GoodsManageItemController extends GetxController {
  /// 初始化控制器
  GoodsManageItemController();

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

  /// 商品类别 - 实体/虚拟/定金
  String _goodsTypeText = '实体商品';

  ///
  String get goodsTypeText => _goodsTypeText;

  /// 商品类别字体颜色
  Color _goodsTypeFontColor = Colors.black;

  ///
  Color get goodsTypeFontColor => _goodsTypeFontColor;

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
    _merchantHeadImg = goodsItemInfo!.product!.store!.bgUrls![0];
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

  /// 获取商品价格区间
  String getGoodsPrice(String minPrice, String maxPrice) {
    String tempPrice = minPrice;
    if (minPrice != maxPrice) {
      tempPrice += maxPrice;
    }

    return Util.getPriceInFen2yuan(tempPrice);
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
