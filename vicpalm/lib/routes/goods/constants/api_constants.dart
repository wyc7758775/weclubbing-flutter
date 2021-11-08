///  wzj 2021/9/27 11:11
///
class GoodsApi {
  ///==============分割线=======商品详情==============================
  ///  商品信息
  static const String goodsInfo = '/order/event/info';

  /// 商品 sku 列表
  static const String goodsSkuList = "/order/product/specList";

  /// 企业中的个人身份状态
  static const String userStatusOfMerchant =
      "/order/biz/user/merchant/clerk/status";

  /// 商品优惠券列表
  static const String couponList = "/order/coupon/myCouponList";

  ///  添加浏览记录
  static const String addStoreBrowRecord =
      "/order/browsrecord/addStoreBrowRecord";

  ///  会员系统优惠券
  static const String couponPrice =
      '/cloud/vip/system/vip/coupon/issue/checkSkuReturnCouponPrice';

  ///==============分割线=======掌创举荐==============================
  ///  获取掌创推荐商家code
  static const String recommendedBusinessCode =
      "/remote/biz/variableconfig/get";

  /// 获取掌创推荐商品分类列表
  static const String eventTypes = "/order/eventType/getEventTypes";

  /// 获取掌创推荐商品列表
  static const String recommendedEvent = "/order/fastevent/storeHomePage";

  ///==============分割线=======货源广场==============================
  ///  获取货源广场分页
  static const String goodsSpecList = '/order/product/page';

  /// 获取货源详情
  static const String productInfo = "/order/product/info";

  /// 获取商品销售情况
  static const String params = "/order/product/getParams";

  /// 单货源代理
  static const String agentSupply = "/order/product/agent/new";

  ///  整店货源代理
  static const String agentTheShop = "/order/product/agent/newAll";

  ///==============分割线=======购物车==============================
  ///  购物车列表
  static const String cartList = '/order/cart/listCart';

  /// 删除购物车
  static const String delCart = "/order/cart/delCarts";

  /// 新增购物车
  static const String addCart = "/order/cart/newCart";

  /// 更新购物车数量
  static const String updateNum = "/order/cart/updateNum";

  /// 获取购物车数量
  static const String shoppingCartCount = "/order/cart/count";

  /// 获取会员优惠券
  static const String vipCoupon =
      "/cloud/vip/system/vip/coupon/issue/checkSkuReturnCouponPrice";

  /// 提交全名赚佣
  static const String rebateEventSubmit = "/order/rebateevent/newSkuOrder";

  /// 提交原价商品
  static const String originalEventSubmit = "/order/originalevent/newSkuOrder";

  /// 提交名片商城商品
  static const String internalRewardEventSubmit =
      "/order/internalrewardevent/newSkuOrder";

  ///  ========================guess : 猜你喜欢======================
  /// 猜你喜欢直播
  static const String guessChatrooms = "/remote/guess/chatrooms";

  /// 猜你喜欢企业
  static const String guessMerchants = "/remote/guess/merchants";

  /// 提交已分享 internalrewardevent
  static const String submitSharedInternalRewardEvent =
      "/order/internalrewardevent/attend";

  /// 提交已分享 original
  static const String submitSharedOriginalEvent = "/order/originalevent/attend";

  /// 提交已分享 rewardevent
  static const String submitSharedRewardEvent = "/order/rewardevent/attend";
}
