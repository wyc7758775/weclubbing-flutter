/// create by 韦斌 on 2021/10/21 17:02
/// 说明: 短信弹窗数据model类
class SmsPopupModel {
  /// 订单号
  String orderCode;

  /// 订单类型
  String orderType;

  /// 用户姓名
  String payerName;

  /// 用户身份证号
  String payerCardNo;

  /// 用户银行卡号
  String payerBankCardNo;

  /// 银行卡绑定手机号
  String payerMobile;

  /// 金额
  String amount;

  /// 图标
  String? icon;

  /// 银行卡名字
  String bankName;

  /// 构造函数
  SmsPopupModel({
    required this.orderCode,
    required this.orderType,
    required this.payerName,
    required this.payerCardNo,
    required this.payerBankCardNo,
    required this.payerMobile,
    required this.amount,
    this.icon,
    required this.bankName,
  });
}
