/// create by 韦斌 on 2021/10/18 17:43
/// 说明: 支付api
class PayApi {
  /// 开放交易通道
  static String tradingChannel = "/remote/settlement/frpCodes";

  /// 获取个人银行卡列表
  static String bankcardList = "/remote/bankcard/list";

  /// ************
  /// 支付提交
  /// ************

  /// 商品支付url
  static String productPayUrl = "/order/customerorder/unipay_thirdpay";

  /// 购物车支付url
  static String shoppingPayUrl = "/order/cart/submitCartsPay";

  /// 入驻支付url
  static String checkInPayUrl =
      "/remote/biz/user/merchant/pay/batch/checkin/unipay_thirdpay";

  /// 365名片企业入驻
  static String checkInClerk365PayUrl =
      "/remote/biz/user/merchant/pay/batch/personal/checkin/unipay_thirdpay";

  /// 续费支付url
  static String renewPayUrl =
      "/remote/biz/user/merchant/pay/batch/renew/unipay_thirdpay";

  /// 升级支付url
  static String upgradePayUrl =
      "/remote/biz/user/merchant/pay/batch/upgrade/unipay_thirdpay";

  /// 增值服务url
  static String servicePayUrl =
      "/remote/biz/user/merchant/pay/batch/service/unipay_thirdpay";

  /// 入驻分步支付url
  static String merchantStepPayUrl =
      "/remote/biz/user/merchant/pay/batch/step/unipay_thirdpay";

  /// 电子签章支付url
  static String userPayUrl = "/remote/pay/user/unipay_thirdpay";

  /// 企业购买服务url
  static String merchantTypeBuyPayUrl =
      "/remote/biz/user/merchant/pay/batch/buy/unipay_thirdpay";

  /// 直播礼物Url
  static String giftPayUrl = "/remote/gift/liveGift";

  /// 推广升级url
  static String agentLevelPayUrl = "/order/agentlevel/unipay_thirdpay";

  /// 会员充值支付url
  static String memberRechargePayUrl = "/order/merchantMemberBalance/recharge";

  /// 红包支付url
  static String redEnvelopePayUrl = "/remote/group/pay/callPay";

  /// ******************
  /// 银行卡获取验证短信
  /// ******************

  /// 快捷协议支付: 获取短信验证码
  static String bankSmsUrl = "/remote/joinpay/unipayBankSms";
}
