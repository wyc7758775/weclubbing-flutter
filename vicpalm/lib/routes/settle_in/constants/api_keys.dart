/// 接口字段集
class SettleInApi {
  /// 服务产品列表
  static const String productList =
      '/remote/biz/user/merchant/pay/service/list/product';

  /// 服务产品信息
  static const String serviceInfo =
      '/remote/biz/user/merchant/pay/service/info';

  /// 获取企业购买的服务列表
  static const String listMerchant =
      '/remote/biz/user/merchant/pay/service/list/merchant';

  /// 获取服务列表
  static const String serviceList =
      '/remote/biz/user/merchant/pay/service/list';

  /// 协议列表接口
  static const String feeList =
      '/remote/biz/user/merchant/pay/checkin/fee/list';

  /// 获取资费信息
  static const String feeInfo =
      '/remote/biz/user/merchant/pay/batch/checkin/fee/info';

  /// 获取升级资费列表
  static const String upgradeFeeList =
      '/remote/biz/user/merchant/pay/batch/upgrade/fee/list';

  /// 获取升级资费信息
  static const String upgradeFeeInfo =
      '/remote/biz/user/merchant/pay/batch/upgrade/fee/info';

  /// 获取升级资费列表
  static const String renewFeeList =
      '/remote/biz/user/merchant/pay/renew/fee/list';

  /// 获取升级资费信息
  static const String renewFeeInfo =
      '/remote/biz/user/merchant/pay/batch/renew/fee/info';

  /// 取消线下支付
  static const String offlineCancel =
      '/remote/biz/user/merchant/pay/offline/cancel';

  /// 取消入驻支付
  static const String batchCancel =
      '/remote/biz/user/merchant/pay/batch/cancel';

  /// 获取线下支付信息
  static const String offlineInfo =
      '/remote/biz/user/merchant/pay/batch/offline/info';

  /// 增值服务资费信息
  static const String serviceFeeInfo =
      '/remote/biz/user/merchant/pay/batch/service/fee/info';

  /// 支付信息
  static const String batchStepInfo =
      '/remote/biz/user/merchant/pay/batch/step/info';

  /// 类型功能列表
  static const String residentFilterInfo =
      '/remote/biz/resident/function/page/filter';

  /// 企业信息编辑事件
  static const String infoAudit = '/remote/merchant/info/audit';

  ///编辑企业信息
  static const String merchantEditData = '/remote/biz/user/merchant/edit/data';

  ///注销企业
  static const cancelMerchant =
      "/remote/biz/user/merchant/checkout/captcha/client";

  ///注销企业
  static const cancelConfirm = "/remote/biz/user/merchant/checkout";
}
