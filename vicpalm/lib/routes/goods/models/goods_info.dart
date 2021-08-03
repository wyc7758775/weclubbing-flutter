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
  factory GoodsInfo.fromJson(Map<String, dynamic>? json) {
    final _result = GoodsInfo();
    if (json != null) {
      if (json['goodsInfo'] != null) {
        _result.goodsInfo = GetGoodsInfoResponseData()
            .fromJson(json['goodsInfo'] as Map<String, dynamic>);
      }
      if (json['goodsSpecList'] != null) {
        _result.goodsSpecList =
            (json['goodsSpecList'] as List<Map<String, dynamic>>)
                .map((v) => GetGoodsSpecListResponseData().fromJson(v))
                .toList();
      }
      if (json['userStatusOfMerchant'] != null) {
        _result.userStatusOfMerchant = json['userStatusOfMerchant'] as int?;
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
    return _result;
  }
}
