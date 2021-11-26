import 'dart:ui';

import 'package:com_weclubbing_vicpalm/routes/goods_manage/helpers/goods_manage_util.dart';
import 'package:flutter/material.dart';

import 'agent_manage_reponse_entity_entity.dart';
import 'goods_manage_reponse_entity.dart';

///
class AgentGoodsItem {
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

  /// 商品类别 - 实体/虚拟/定金
  String _goodsTypeText = '实体商品';

  ///
  String get goodsTypeText => _goodsTypeText;

  /// 商品类别字体颜色
  Color _goodsTypeFontColor = Colors.black;

  ///
  Color get goodsTypeFontColor => _goodsTypeFontColor;

  /// 状态字符串
  String _strStatus = '';

  ///
  String get strStatus => _strStatus;

  ///
  AgentGoodsItem();

  ///
  void initData(AgentManageReponseEntityList? goodsItemInfo) {
    if (goodsItemInfo != null) {
      final Map<String, dynamic> params = GoodsManageUtil.getGoodsAgentItemInfo(goodsItemInfo);
      if (params['merchantCode'] != null) _merchantCode = params['merchantCode'] as String;
      if (params['merchantHeadImg'] != null) _merchantHeadImg = params['merchantHeadImg'] as String;
      if (params['merchantName'] != null) _merchantName = params['merchantName'] as String;
      if (params['goodsTitle'] != null) _goodsTitle = params['goodsTitle'] as String;
      if (params['goodsHeadImg'] != null) _goodsHeadImg = params['goodsHeadImg'] as String;
      if (params['suggestedPrice'] != null) _suggestedPrice = params['suggestedPrice'] as String;
      if (params['totalNum'] != null) _totalNum = params['totalNum'] as String;
      if (params['goodsPrice'] != null) _goodsPrice = params['goodsPrice'] as String;
      if (params['goodsTypeText'] != null) _goodsTypeText = params['goodsTypeText'] as String;
      if (params['goodsTypeFontColor'] != null) _goodsTypeFontColor = params['goodsTypeFontColor'] as Color;
      if (params['strStatus'] != null) _strStatus = params['strStatus'] as String;
    }
  }
}
