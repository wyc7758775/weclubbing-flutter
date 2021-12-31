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
}
