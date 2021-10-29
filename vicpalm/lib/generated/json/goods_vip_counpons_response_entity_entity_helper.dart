import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_vip_counpons_response_entity_entity.dart';

goodsVipCounponsResponseEntityEntityFromJson(
    GoodsVipCounponsResponseEntityEntity data, Map<String, dynamic> json) {
  if (json['couponCodes'] != null) {
    data.couponCodes = (json['couponCodes'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['allCouponCount'] != null) {
    data.allCouponCount = json['allCouponCount'] is String
        ? int.tryParse(json['allCouponCount'])
        : json['allCouponCount'].toInt();
  }
  if (json['totalPrice'] != null) {
    data.totalPrice = json['totalPrice'] is String
        ? int.tryParse(json['totalPrice'])
        : json['totalPrice'].toInt();
  }
  if (json['totalPreChangeBalanceYuan'] != null) {
    data.totalPreChangeBalanceYuan =
        json['totalPreChangeBalanceYuan'].toString();
  }
  if (json['allowDeductionBalanceYuan'] != null) {
    data.allowDeductionBalanceYuan =
        json['allowDeductionBalanceYuan'].toString();
  }
  if (json['couponCodesCount'] != null) {
    data.couponCodesCount = json['couponCodesCount'] is String
        ? int.tryParse(json['couponCodesCount'])
        : json['couponCodesCount'].toInt();
  }
  if (json['couponPrice'] != null) {
    data.couponPrice = json['couponPrice'] is String
        ? int.tryParse(json['couponPrice'])
        : json['couponPrice'].toInt();
  }
  if (json['totalPreChangeBalance'] != null) {
    data.totalPreChangeBalance = json['totalPreChangeBalance'] is String
        ? int.tryParse(json['totalPreChangeBalance'])
        : json['totalPreChangeBalance'].toInt();
  }
  if (json['allowDeductionBalance'] != null) {
    data.allowDeductionBalance = json['allowDeductionBalance'] is String
        ? int.tryParse(json['allowDeductionBalance'])
        : json['allowDeductionBalance'].toInt();
  }
  if (json['couponPriceYuan'] != null) {
    data.couponPriceYuan = json['couponPriceYuan'].toString();
  }
  return data;
}

Map<String, dynamic> goodsVipCounponsResponseEntityEntityToJson(
    GoodsVipCounponsResponseEntityEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['couponCodes'] = entity.couponCodes;
  data['allCouponCount'] = entity.allCouponCount;
  data['totalPrice'] = entity.totalPrice;
  data['totalPreChangeBalanceYuan'] = entity.totalPreChangeBalanceYuan;
  data['allowDeductionBalanceYuan'] = entity.allowDeductionBalanceYuan;
  data['couponCodesCount'] = entity.couponCodesCount;
  data['couponPrice'] = entity.couponPrice;
  data['totalPreChangeBalance'] = entity.totalPreChangeBalance;
  data['allowDeductionBalance'] = entity.allowDeductionBalance;
  data['couponPriceYuan'] = entity.couponPriceYuan;
  return data;
}
