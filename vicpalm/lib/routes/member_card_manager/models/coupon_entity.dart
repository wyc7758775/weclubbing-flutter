import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class CouponEntity with JsonConvert<CouponEntity> {
  dynamic orderKey;
  dynamic orderSort;
  String? condition;
  dynamic filter;
  dynamic extend;
  int? count;
  @JSONField(name: "list")
  List<CouponList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  dynamic searchValue;
}

class CouponList with JsonConvert<CouponList> {
  String? id;
  String? createdTime;
  String? modifiedTime;
  String? code;
  String? couponTemplateCode;
  String? storeCode;
  String? vipStoreCode;
  String? vipUserCode;
  String? isOverlay;
  int? recycleNum;
  String? typeCode;
  String? typeCodeName;
  int? meetPrice;
  int? rebatePrice;
  int? discount;
  int? cashAmount;
  String? sTime;
  String? eTime;
  String? status;
  String? statusName;
  String? couponName;
  int? meetPriceYuan;
  int? cashAmountYuan;
  int? rebatePriceYuan;
  int? discountYuan;
  List<String>? useRules;
  bool? checked;
  String? recommendUse;
  String? stime;
  String? etime;
  bool? bigCoupon;
  String? typeCodeEnum;
  String? statusEnum;
}
