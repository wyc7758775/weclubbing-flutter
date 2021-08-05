import 'package:com_weclubbing_vicpalm/routes/order/models/shopping_cart_submit_response_entity.dart';

shoppingCartSubmitResponseEntityFromJson(
    ShoppingCartSubmitResponseEntity data, Map<String, dynamic> json) {
  if (json['currentUseVipCouponCount'] != null) {
    data.currentUseVipCouponCount = json['currentUseVipCouponCount'] is String
        ? int.tryParse(json['currentUseVipCouponCount'])
        : json['currentUseVipCouponCount'].toInt();
  }
  if (json['preChangeInfo'] != null) {
    data.preChangeInfo = ShoppingCartSubmitResponsePreChangeInfo()
        .fromJson(json['preChangeInfo']);
  }
  if (json['couponList'] != null) {
    data.couponList = (json['couponList'] as List)
        .map((v) => ShoppingCartSubmitResponseCouponList().fromJson(v))
        .toList();
  }
  if (json['currentUseVipCouponCodes'] != null) {
    data.currentUseVipCouponCodes = (json['currentUseVipCouponCodes'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['isVipStore'] != null) {
    data.isVipStore = json['isVipStore'];
  }
  if (json['couponPrice'] != null) {
    data.couponPrice = json['couponPrice'] is String
        ? int.tryParse(json['couponPrice'])
        : json['couponPrice'].toInt();
  }
  if (json['couponPriceYuan'] != null) {
    data.couponPriceYuan = json['couponPriceYuan'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['userIsCurrentStoreVip'] != null) {
    data.userIsCurrentStoreVip = json['userIsCurrentStoreVip'];
  }
  return data;
}

Map<String, dynamic> shoppingCartSubmitResponseEntityToJson(
    ShoppingCartSubmitResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['currentUseVipCouponCount'] = entity.currentUseVipCouponCount;
  data['preChangeInfo'] = entity.preChangeInfo.toJson();
  data['couponList'] = entity.couponList.map((v) => v.toJson()).toList();
  data['currentUseVipCouponCodes'] = entity.currentUseVipCouponCodes;
  data['isVipStore'] = entity.isVipStore;
  data['couponPrice'] = entity.couponPrice;
  data['couponPriceYuan'] = entity.couponPriceYuan;
  data['storeCode'] = entity.storeCode;
  data['userIsCurrentStoreVip'] = entity.userIsCurrentStoreVip;
  return data;
}

shoppingCartSubmitResponsePreChangeInfoFromJson(
    ShoppingCartSubmitResponsePreChangeInfo data, Map<String, dynamic> json) {
  if (json['totalPreChangeBalanceYuan'] != null) {
    data.totalPreChangeBalanceYuan =
        json['totalPreChangeBalanceYuan'].toString();
  }
  if (json['allowDeductionBalanceYuan'] != null) {
    data.allowDeductionBalanceYuan =
        json['allowDeductionBalanceYuan'].toString();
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
  if (json['merchantHeadImg'] != null) {
    data.merchantHeadImg = json['merchantHeadImg'].toString();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  return data;
}

Map<String, dynamic> shoppingCartSubmitResponsePreChangeInfoToJson(
    ShoppingCartSubmitResponsePreChangeInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['totalPreChangeBalanceYuan'] = entity.totalPreChangeBalanceYuan;
  data['allowDeductionBalanceYuan'] = entity.allowDeductionBalanceYuan;
  data['totalPreChangeBalance'] = entity.totalPreChangeBalance;
  data['allowDeductionBalance'] = entity.allowDeductionBalance;
  data['merchantHeadImg'] = entity.merchantHeadImg;
  data['merchantName'] = entity.merchantName;
  return data;
}

shoppingCartSubmitResponseCouponListFromJson(
    ShoppingCartSubmitResponseCouponList data, Map<String, dynamic> json) {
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

Map<String, dynamic> shoppingCartSubmitResponseCouponListToJson(
    ShoppingCartSubmitResponseCouponList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['couponTemplateCode'] = entity.couponTemplateCode;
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
