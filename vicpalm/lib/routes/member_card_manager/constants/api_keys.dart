/// 接口字段集
class MemberCardManagerApiKeys {
  /// 获取会员商家卡片列表
  static const String getMemberCardList =
      "/cloud/vip/system/vip/store/card/pageListForUser";

  /// 获取会员商家卡片详情
  static const String getMemberCardDetails =
      "/cloud/vip/system/vip/store/card/cardInfoForUser";

  ///  会员卡积分、成长值列表
  static const String getIntegralGrowth =
      "/cloud/vip/system/vip/system/getOneVipUserHistory";

  ///  会员卡预充值列表
  static const String getPreCharge =
      "/order/merchantMemberBalance/listBalanceRecordByMonth";

  ///  获取会员余额变动类型
  static const String getBalanceType =
      "/order/merchantMemberBalance/getOperationType";

  ///  商家/用户获取已下发的优惠券列表
  static const String getMyCoupon =
      "/cloud/vip/system/vip/coupon/issue/couponPageList";

  ///  删除已失效优惠券
  static const String deleteTicket =
      "/cloud/vip/system/vip/coupon/template/delInvalidationCoupon";

  ///  获取会员余额
  static const String getByMerchantCode =
      "/order/merchantMemberBalance/getByMerchantCode";

  ///  获取用户可用的预充值优惠券列表
  static const String checkPreChangeReturnCouponList =
      "/cloud/vip/system/vip/coupon/issue/checkPreChangeReturnCouponList";

  ///  根据预充值金额推荐得到优惠金额
  static const String checkPreChangeReturnCouponPrice =
      "/cloud/vip/system/vip/coupon/issue/checkPreChangeReturnCouponPrice";

  ///  根据SKU和优惠券code检查返回可优惠卷列表
  static const String checkSkuReturnCouponList =
      "/cloud/vip/system/vip/coupon/issue/checkSkuReturnCouponList";

  ///  根据SKU和优惠券code检查返回可优惠金额
  static const String checkSkuReturnCouponPrice =
      "/cloud/vip/system/vip/coupon/issue/checkSkuReturnCouponPrice";
}
