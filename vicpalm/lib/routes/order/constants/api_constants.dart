///订单接口
class OrderApi {
  ///  购物车会员优惠券计算
  static const String couponCalculation =
      '/cloud/vip/system/vip/coupon/calculationCartCoupon';

  ///  获取多物流地址
  static const String logisticsTemples =
      '/remote/logisticstemple/getProLogisticsInfos';

  ///  购物车提交订单
  static const String submitCartPay = '/order/cart/submitCartsPay';
}
