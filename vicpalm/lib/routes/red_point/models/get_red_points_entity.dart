import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 红点模型
class GetRedPointsEntity with JsonConvert<GetRedPointsEntity> {
  /// 审核通知-申请人数量
  int? groupApplyCount;

  /// 交换名片申请数量
  int? exchangeClerkApplyCount;

  /// 企业状态
  int? merchantTypeStatus;

  /// 名片申请数量
  int? clerkApplyCount;

  /// 推广员收益未读
  int? promotionRevenueBillCount;

  /// 企业资质状态
  int? dataStatus;

  /// 权限消息未读
  int? msgPermissonUnread;

  /// 企业类型
  String? merchantType;

  /// 合伙人招聘广告数量
  int? jobAdCount;

  /// 雷达消息未读
  int? collectMsgCount;

  /// 我的收益未读
  int? orderRevenueBillCount;

  /// 系统消息未读
  int? msgSystemUnread;

  /// 代理商品-----start

  /// 代理商品-待审核
  int? waitingEventCount;

  /// 代理商品-已下架
  int? offShelfByAgentEventCount;

  /// 代理商品-待发布
  int? waitingReleaseEventCount;

  /// 代理商品-售卖中
  int? onShelfEventCount;

  /// 代理商品-----end

  /// 自卖商品------start

  /// 自卖商品-已下架
  int? offShelfEventCount;

  /// 自卖商品-未发布
  int? unpublishedEventCount;

  /// 自卖商品-待审核
  int? selfSellingWaitingEventCount;

  /// 自卖商品-已发布
  int? publishedEventCount;

  /// 自卖商品------end

  /// 货源管理------start

  /// 货源管理-已发布
  int? publishedProductCount;

  /// 货源管理-已下架
  int? offShelfProductCount;

  /// 货源管理-未发布
  int? unpublishedProductCount;

  /// 货源管理-代理申请数量
  int? agentCount;

  /// 货源管理------end

  /// 商家订单------start

  /// 商家订单-待收货
  int? orderBusinessReceiveCount;

  /// 商家订单-待支付
  int? orderBusinessPayCount;

  /// 商家订单-售后
  int? orderBusinessAfterSaleCount;

  /// 商家订单-待发货
  int? orderBusinessDeliverCount;

  /// 商家订单-待核销
  int? orderBusinessCancelCount;

  /// 商家订单------end

  /// 用户订单------start

  /// 用户订单-待收货
  int? orderUserUnTakeCount;

  /// 用户订单-待支付
  int? orderUserUnPayCount;

  /// 用户订单-待核销
  int? orderUserUnUsedCount;

  ///
  int? orderUserExpressCount;

  /// 用户订单-待发货
  int? orderUserUnExpressCount;

  /// 用户订单-售后
  int? orderUserAfterSaleCount;

  /// 用户订单------end

  /// 未知参数------start

  ///
  int? orderMerchantUnExpressCount;

  ///
  int? orderMerchantUnUsedCount;

  ///
  int? orderMerchantAfterSaleCount;

  ///
  int? minePromoterTeamSumIncome;

  ///
  int? orderAllCount;

  ///
  int? draftEventCount;

  ///
  int? sellEndCount;

  ///
  int? productSourceEndCount;

  ///
  int? teamNewSalesmanCount;

  ///
  int? timestamp;

  ///
  int? draftProductCount;

  ///
  int? msgUnread;

  ///
  int? clerkCount;

  ///
  int? merchant;

  ///
  int? agentSellPriceChangeCount;

  ///
  int? docsStatus;

  ///
  int? agentProductCount;

  ///
  int? minePromoterTeamCount;

  ///
  int? channel;

  /// 未知参数------end
}
