import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/recharge_cpopon_list_entity.dart';

rechargeCpoponListEntityFromJson(
    RechargeCpoponListEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['couponTemplateCode'] != null) {
    data.couponTemplateCode = json['couponTemplateCode'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'];
  }
  if (json['vipStoreCode'] != null) {
    data.vipStoreCode = json['vipStoreCode'].toString();
  }
  if (json['vipUserCode'] != null) {
    data.vipUserCode = json['vipUserCode'].toString();
  }
  if (json['isOverlay'] != null) {
    data.isOverlay = json['isOverlay'].toString();
  }
  if (json['recycleNum'] != null) {
    data.recycleNum = json['recycleNum'] is String
        ? double.tryParse(json['recycleNum'])
        : json['recycleNum'].toDouble();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['meetPrice'] != null) {
    data.meetPrice = json['meetPrice'] is String
        ? double.tryParse(json['meetPrice'])
        : json['meetPrice'].toDouble();
  }
  if (json['rebatePrice'] != null) {
    data.rebatePrice = json['rebatePrice'] is String
        ? double.tryParse(json['rebatePrice'])
        : json['rebatePrice'].toDouble();
  }
  if (json['discount'] != null) {
    data.discount = json['discount'] is String
        ? double.tryParse(json['discount'])
        : json['discount'].toDouble();
  }
  if (json['cashAmount'] != null) {
    data.cashAmount = json['cashAmount'] is String
        ? double.tryParse(json['cashAmount'])
        : json['cashAmount'].toDouble();
  }
  if (json['sTime'] != null) {
    data.sTime = json['sTime'].toString();
  }
  if (json['eTime'] != null) {
    data.eTime = json['eTime'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['couponName'] != null) {
    data.couponName = json['couponName'].toString();
  }
  if (json['meetPriceYuan'] != null) {
    data.meetPriceYuan = json['meetPriceYuan'] is String
        ? double.tryParse(json['meetPriceYuan'])
        : json['meetPriceYuan'].toDouble();
  }
  if (json['cashAmountYuan'] != null) {
    data.cashAmountYuan = json['cashAmountYuan'] is String
        ? double.tryParse(json['cashAmountYuan'])
        : json['cashAmountYuan'].toDouble();
  }
  if (json['rebatePriceYuan'] != null) {
    data.rebatePriceYuan = json['rebatePriceYuan'] is String
        ? double.tryParse(json['rebatePriceYuan'])
        : json['rebatePriceYuan'].toDouble();
  }
  if (json['discountYuan'] != null) {
    data.discountYuan = json['discountYuan'] is String
        ? double.tryParse(json['discountYuan'])
        : json['discountYuan'].toDouble();
  }
  if (json['useRules'] != null) {
    data.useRules = (json['useRules'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['checked'] != null) {
    data.checked = json['checked'];
  }
  if (json['recommendUse'] != null) {
    data.recommendUse = json['recommendUse'].toString();
  }
  if (json['stime'] != null) {
    data.stime = json['stime'].toString();
  }
  if (json['etime'] != null) {
    data.etime = json['etime'].toString();
  }
  if (json['bigCoupon'] != null) {
    data.bigCoupon = json['bigCoupon'];
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['statusEnum'] != null) {
    data.statusEnum = json['statusEnum'].toString();
  }
  return data;
}

Map<String, dynamic> rechargeCpoponListEntityToJson(
    RechargeCpoponListEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['couponTemplateCode'] = entity.couponTemplateCode;
  data['storeCode'] = entity.storeCode;
  data['vipStoreCode'] = entity.vipStoreCode;
  data['vipUserCode'] = entity.vipUserCode;
  data['isOverlay'] = entity.isOverlay;
  data['recycleNum'] = entity.recycleNum;
  data['typeCode'] = entity.typeCode;
  data['typeCodeName'] = entity.typeCodeName;
  data['meetPrice'] = entity.meetPrice;
  data['rebatePrice'] = entity.rebatePrice;
  data['discount'] = entity.discount;
  data['cashAmount'] = entity.cashAmount;
  data['sTime'] = entity.sTime;
  data['eTime'] = entity.eTime;
  data['status'] = entity.status;
  data['statusName'] = entity.statusName;
  data['couponName'] = entity.couponName;
  data['meetPriceYuan'] = entity.meetPriceYuan;
  data['cashAmountYuan'] = entity.cashAmountYuan;
  data['rebatePriceYuan'] = entity.rebatePriceYuan;
  data['discountYuan'] = entity.discountYuan;
  data['useRules'] = entity.useRules;
  data['checked'] = entity.checked;
  data['recommendUse'] = entity.recommendUse;
  data['stime'] = entity.stime;
  data['etime'] = entity.etime;
  data['bigCoupon'] = entity.bigCoupon;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['statusEnum'] = entity.statusEnum;
  return data;
}
