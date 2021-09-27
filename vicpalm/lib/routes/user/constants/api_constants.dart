///
class ApiProfit {
  /// 获取用户结算金额
  static const String settlementSum = '/remote/settlement/sum';

  /// 获取用户认证状态
  static const String userCert = '/remote/personal/cert/find';

  /// 获取银行卡列表
  static const String bankCardList = '/remote/bankcard/list';

  /// 解绑银行卡
  static const String bankCardDel = '/remote/bankcard/del';

  /// 是否已设置支付密码
  static const String havePin = "/remote/personal/havePin";

  /// 验证有支付密码
  static const String checkPin = "/remote/personal/checkPin";

  /// 绑定银行卡
  static const String bankCardAdd = "/remote/bankcard/save";

  /// 获取未审核金额列表 收支记录列表
  static const String userSettlements =
      "/remote/fastSettlement/userSettlements";
}
