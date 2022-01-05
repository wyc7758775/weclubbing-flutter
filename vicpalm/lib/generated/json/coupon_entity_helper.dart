import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';

couponEntityFromJson(CouponEntity data, Map<String, dynamic> json) {
  if (json['orderKey'] != null) {
    data.orderKey = json['orderKey'];
  }
  if (json['orderSort'] != null) {
    data.orderSort = json['orderSort'];
  }
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['filter'] != null) {
    data.filter = json['filter'];
  }
  if (json['extend'] != null) {
    data.extend = json['extend'];
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList =
        (json['list'] as List).map((v) => CouponList().fromJson(v)).toList();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> couponEntityToJson(CouponEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['orderSort'] = entity.orderSort;
  data['condition'] = entity.condition;
  data['filter'] = entity.filter;
  data['extend'] = entity.extend;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['searchValue'] = entity.searchValue;
  return data;
}

couponListFromJson(CouponList data, Map<String, dynamic> json) {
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
    data.storeCode = json['storeCode'].toString();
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
        ? int.tryParse(json['recycleNum'])
        : json['recycleNum'].toInt();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['meetPrice'] != null) {
    data.meetPrice = json['meetPrice'] is String
        ? int.tryParse(json['meetPrice'])
        : json['meetPrice'].toInt();
  }
  if (json['rebatePrice'] != null) {
    data.rebatePrice = json['rebatePrice'] is String
        ? int.tryParse(json['rebatePrice'])
        : json['rebatePrice'].toInt();
  }
  if (json['discount'] != null) {
    data.discount = json['discount'] is String
        ? int.tryParse(json['discount'])
        : json['discount'].toInt();
  }
  if (json['cashAmount'] != null) {
    data.cashAmount = json['cashAmount'] is String
        ? int.tryParse(json['cashAmount'])
        : json['cashAmount'].toInt();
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
        ? int.tryParse(json['meetPriceYuan'])
        : json['meetPriceYuan'].toInt();
  }
  if (json['cashAmountYuan'] != null) {
    data.cashAmountYuan = json['cashAmountYuan'] is String
        ? int.tryParse(json['cashAmountYuan'])
        : json['cashAmountYuan'].toInt();
  }
  if (json['rebatePriceYuan'] != null) {
    data.rebatePriceYuan = json['rebatePriceYuan'] is String
        ? int.tryParse(json['rebatePriceYuan'])
        : json['rebatePriceYuan'].toInt();
  }
  if (json['discountYuan'] != null) {
    data.discountYuan = json['discountYuan'] is String
        ? int.tryParse(json['discountYuan'])
        : json['discountYuan'].toInt();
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

Map<String, dynamic> couponListToJson(CouponList entity) {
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
