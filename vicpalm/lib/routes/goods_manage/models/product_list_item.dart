import 'dart:ui';

import 'package:com_weclubbing_vicpalm/routes/goods_manage/helpers/goods_manage_util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:flutter/material.dart';

import 'goods_manage_reponse_entity.dart';

///
class ProductListItem {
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

  /// 状态字符串
  String _strStatus = '';

  ///
  String get strStatus => _strStatus;

  ///
  ProductListItem();

  ///
  void initData(ProductManageReponseList? goodsItemInfo) {
    if (goodsItemInfo != null) {
      final Map<String, dynamic> params = GoodsManageUtil.getProductItemInfo(goodsItemInfo);
      if (params['suggestedPrice'] != null) _suggestedPrice = params['suggestedPrice'] as String;
      if (params['totalNum'] != null) _totalNum = params['totalNum'] as String;
      if (params['goodsPrice'] != null) _goodsPrice = params['goodsPrice'] as String;
      if (params['endTimeText'] != null) _endTimeText = params['endTimeText'] as String;
      if (params['returnAbleStr'] != null) _returnAbleStr = params['returnAbleStr'] as String;
      if (params['autoAgentValue'] != null) _autoAgentValue = params['autoAgentValue'] as String;
      if (params['goodsTypeText'] != null) _goodsTypeText = params['goodsTypeText'] as String;
      if (params['goodsTypeFontColor'] != null) _goodsTypeFontColor = params['goodsTypeFontColor'] as Color;
      if (params['productImages'] != null) _productImages = params['productImages'] as List<dynamic>;
      if (params['strStatus'] != null) _strStatus = params['strStatus'] as String;
    }
  }
}
