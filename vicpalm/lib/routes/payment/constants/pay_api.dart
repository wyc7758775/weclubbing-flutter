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
  static final productPayUrl = <String, String>{
    "pay": "/order/customerorder/unipay_thirdpay",
    "noPay": "/order/atest/customerorder/unipay_thirdpay_test",
  };

  /// 购物车支付url
  static final shoppingPayUrl = <String, String>{
    "pay": "/order/cart/submitCartsPay",
    "noPay": "/order/atest/cart/submitCartsPay_test",
  };

  /// 购物车支付url
  static final checkInPayUrl = <String, String>{
    "pay": "/remote/biz/user/merchant/pay/batch/checkin/unipay_thirdpay",
    "noPay":
        "/remote/atest/biz/user/merchant/pay/batch/checkin/unipay_thirdpay",
  };

  /// 365名片企业入驻
  static final checkInClerk365PayUrl = <String, String>{
    "pay":
        "/remote/biz/user/merchant/pay/batch/personal/checkin/unipay_thirdpay",
    "noPay":
        "/remote/atest/biz/user/merchant/pay/batch/personal/checkin/unipay_thirdpay",
  };

  /// 续费支付url
  static final renewPayUrl = <String, String>{
    "pay": "/remote/biz/user/merchant/pay/batch/renew/unipay_thirdpay",
    "noPay": "/remote/atest/biz/user/merchant/pay/batch/renew/unipay_thirdpay",
  };

  /// 升级支付url
  static final upgradePayUrl = <String, String>{
    "pay": "/remote/biz/user/merchant/pay/batch/upgrade/unipay_thirdpay",
    "noPay":
        "/remote/atest/biz/user/merchant/pay/batch/upgrade/unipay_thirdpay",
  };

  /// 增值服务url
  static final servicePayUrl = <String, String>{
    "pay": "/remote/biz/user/merchant/pay/batch/service/unipay_thirdpay",
    "noPay":
        "/remote/atest/biz/user/merchant/pay/batch/service/unipay_thirdpay",
  };

  /// 入驻分步支付url
  static final merchantStepPayUrl = <String, String>{
    "pay": "/remote/biz/user/merchant/pay/batch/step/unipay_thirdpay",
    "noPay": "/remote/atest/biz/user/merchant/pay/batch/step/unipay_thirdpay",
  };

  /// 电子签章支付url
  static final userPayUrl = <String, String>{
    "pay": "/remote/pay/user/unipay_thirdpay",
    "noPay": "/remote/atest/pay/user/unipay_thirdpay",
  };

  /// 企业购买服务url
  static final merchantTypeBuyPayUrl = <String, String>{
    "pay": "/remote/biz/user/merchant/pay/batch/buy/unipay_thirdpay",
    "noPay": "/remote/atest/biz/user/merchant/pay/batch/buy/unipay_thirdpay",
  };

  /// 直播礼物Url
  static final giftPayUrl = <String, String>{
    "pay": "/remote/gift/liveGift",
    "noPay": "/remote/atest/gift/liveGift",
  };

  /// 推广升级url
  static final agentLevelPayUrl = <String, String>{
    "pay": "/order/agentlevel/unipay_thirdpay",
    "noPay": "",
  };

  /// 会员充值支付url
  static final memberRechargePayUrl = <String, String>{
    "pay": "/order/merchantMemberBalance/recharge",
    "noPay": "/order/atest/merchantMemberBalance/recharge",
  };

  /// 红包支付url
  static final redEnvelopePayUrl = <String, String>{
    "pay": "/remote/group/pay/callPay",
    "noPay": "/remote/atest/callPay",
  };

  /// ******************
  /// 银行卡
  /// ******************

  /// 快捷协议支付: 获取短信验证码
  static String bankSmsUrl = "/remote/joinpay/unipayBankSms";

  /// 快捷协议支付：签约并支付
  /// 验证银行卡短信
  static String verifyBankSmsUrl = "/remote/joinpay/unipayBankSignPay";

  /// ******************
  /// 查询当前订单状态
  /// ******************

  /// pay_package
  static String payPackageUrl = "/remote/biz/userpaypackage/info";

  /// user_settlement
  static String settlementInfoUrl = "/remote/biz/usersettlement/info";

  /// order_batch
  static String orderBatchPay = '/order/batchOrder/unipay_thirdpay';
}
