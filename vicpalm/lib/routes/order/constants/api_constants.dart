///订单接口
class OrderApi {
  ///  购物车会员优惠券计算
  static const String couponCalculation =
      '/cloud/vip/system/vip/coupon/calculationCartCoupon';

  ///  获取多物流地址
  static const String logisticsTemples =
      '/order/logisticstemple/getProLogisticsInfos';

  ///  购物车提交订单
  static const String submitCartPay = '/order/cart/submitCartsPay';

  /// 商家订单
  static const String orderListByMerchant = '/order//batchOrder/storeOrders';

  /// 订单详情
  static const String orderDetailsForProfit = "/order/fastorder/info";

  /// 订单详情……在收益的未审核未到账详情中使用
  static const String customerOrderInfo = "/order/customerorder/info";

  /// 查询当前输入的物流单号是否正常
  static const String hasTrack = '/order/tracking/search';

  /// 绑定订单号和物流单号
  static const String submitTrackNumber =
      '/order/batchOrder/submitTrackingNumber';

  /// 签收
  static const String signOrder = '/order/customerorder/signOrder';

  /// 核销券码
  static const String finishService = '/order/batchOrder/finish';

  /// 用户发起售后
  static const String complainOrder = '/order/customerorder/complain';

  /// 用户取消售后
  static const String cancelComplainOrder =
      '/order/customerorder/cancelComplain';

  /// 回复售后
  static const String afterSaleReply = '/order/aftersalereply/reply';

  /// 输入串码
  static const String submitTrackingNumber =
      '/order/customerorder/submitTrackingNumber';
}
