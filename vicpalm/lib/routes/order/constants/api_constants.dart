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
}
