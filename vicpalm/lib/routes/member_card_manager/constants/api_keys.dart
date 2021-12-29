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

  ///  获取用户可用的预充值优惠券列表
  static const String getMyCoupon =
      "/cloud/vip/system/vip/coupon/issue/checkPreChangeReturnCouponList";
}
