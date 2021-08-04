import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///购物车提交返回实体
class ShoppingCartSubmitResponseEntity
    with JsonConvert<ShoppingCartSubmitResponseEntity> {
  ///当前使用 Vip 优惠券计数
  late int? currentUseVipCouponCount;

  ///购物车 提交响应 更改前信息
  late ShoppingCartSubmitResponsePreChangeInfo preChangeInfo;

  ///优惠券列表
  late List<ShoppingCartSubmitResponseCouponList> couponList;

  ///当前使用 Vip 优惠券代码  服务器计算的最优
  late List<String>? currentUseVipCouponCodes;

  ///是VIP店？
  late bool? isVipStore;

  ///优惠券价格
  late int? couponPrice;

  ///优惠券价格  单位元
  late String? couponPriceYuan;

  ///商家code
  late String? storeCode;

  ///用户是当前商店vip
  late bool? userIsCurrentStoreVip;
}

///变更前信息
class ShoppingCartSubmitResponsePreChangeInfo
    with JsonConvert<ShoppingCartSubmitResponsePreChangeInfo> {
  ///总变更前余额
  late String? totalPreChangeBalanceYuan;

  ///允许扣除余额
  late String? allowDeductionBalanceYuan;

  ///总变更前余额
  late int? totalPreChangeBalance;

  ///允许扣除余额
  late int? allowDeductionBalance;

  ///商家头像
  late String? merchantHeadImg;

  ///商家名
  late String? merchantName;
}

///优惠券列表
class ShoppingCartSubmitResponseCouponList
    with JsonConvert<ShoppingCartSubmitResponseCouponList> {
  ///id
  late String? id;

  ///创建时间
  late String? createdTime;

  ///修改时间
  late String? modifiedTime;

  ///code
  late String? code;

  ///优惠券模板代码
  late String? couponTemplateCode;

  ///
  // late dynamic storeCode;

  ///vip 商店代码
  late String? vipStoreCode;

  ///vip用户code
  late String? vipUserCode;

  ///是否能叠加
  late String? isOverlay;

  ///回收编号
  late int? recycleNum;

  ///类型code
  late String? typeCode;

  ///类型名
  late String? typeCodeName;

  ///满足价格
  late int? meetPrice;

  ///回扣价格
  late int? rebatePrice;

  ///折扣
  late int? discount;

  ///现金金额
  late int? cashAmount;

  ///开始时间
  late String? sTime;

  ///结束时间
  late String? eTime;

  ///状态
  late String? status;

  ///状态名
  late String? statusName;

  ///优惠券名
  late String? couponName;

  ///满足价格 单位元
  late int? meetPriceYuan;

  ///现金金额 单位元
  late int? cashAmountYuan;

  ///回扣价格 单位元
  late int? rebatePriceYuan;

  ///折扣 单位元
  late int? discountYuan;

  ///使用规则
  late List<String>? useRules;

  ///检查？
  late bool? checked;

  ///举荐使用
  late String? recommendUse;

  ///开始时间
  late String? stime;

  ///结束时间
  late String? etime;

  ///大优惠券
  late bool? bigCoupon;

  ///类型代码枚举
  late String? typeCodeEnum;

  ///状态枚举?
  late String? statusEnum;
}
