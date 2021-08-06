import 'dart:convert';

import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';

///
class GoodsInfo {
  ///
  GoodsInfo();

  ///
  GetGoodsInfoResponseData? goodsInfo;

  ///
  List<GetGoodsSpecListResponseData>? goodsSpecList;

  ///
  int? userStatusOfMerchant;

  /// 商品规格组合
  Map<String, Map<String, dynamic>>? goodsSpecMap;

  /// 序列化
  factory GoodsInfo.fromJson(Map<String, dynamic>? jsonStr) {
    final _result = GoodsInfo();
    if (jsonStr != null) {
      if (jsonStr['goodsInfo'] != null) {
        _result.goodsInfo = GetGoodsInfoResponseData()
            .fromJson(jsonStr['goodsInfo'] as Map<String, dynamic>);
      }
      if (jsonStr['goodsSpecList'] != null) {
        final List temp = jsonStr["goodsSpecList"] as List;
        _result.goodsSpecList = temp
            .map((dynamic v) => GetGoodsSpecListResponseData()
                .fromJson(Map<String, dynamic>.from(v as Map)))
            .toList();
      }
      if (jsonStr['userStatusOfMerchant'] != null) {
        _result.userStatusOfMerchant = jsonStr['userStatusOfMerchant'] as int?;
      }
      if (jsonStr["goodsSpecMap"] != null) {
        final Map<String, dynamic> temp = json
            .decode(jsonStr["goodsSpecMap"].toString()) as Map<String, dynamic>;
        for (final String key in temp.keys) {
          final Map<String, dynamic> item =
              Map<String, dynamic>.from(temp[key] as Map);
          temp[key] = item;
        }

        _result.goodsSpecMap = Map<String, Map<String, dynamic>>.from(temp);
      }
    }
    return _result;
  }

  /// 序列化
  Map<String, dynamic> toJson() {
    final _result = <String, dynamic>{};
    _result['goodsInfo'] = goodsInfo?.toJson();
    _result['resultCode'] = goodsSpecList?.map((v) => v.toJson()).toList();
    _result['userStatusOfMerchant'] = userStatusOfMerchant;
    _result["goodsSpecList"] = goodsSpecList;
    _result["goodsSpecMap"] = json.encode(goodsSpecMap);
    return _result;
  }
}
