import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/20 23:05
/// 说明: 商品支付请求类
///
/// * 参数
///
/// * [orderCode] 类型: String, 必填, 订单编号
/// * [openId] 类型: String, 必填, openId
/// * [appId] 类型: String, 必填, appId
/// * [frpCode] 类型: String, 必填, 支付类型编号
///
/// * [channel] 类型: String, 选填, 支付渠道
/// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
/// * [deductBalance] 类型: int, 选填, 是否使用余额。1、是；0、否∆
/// * [password] 类型: int, 选填, 支付密码（使用余额必传）
/// * [cleartext] 类型: int, 选填, 支付密码（明文）
///
class ProductRequest with JsonConvert<ProductRequest> {
// class ProductRequest {
  /// 订单编号
  String? orderCode;

  /// openId
  String? openId;

  /// appId
  String? appId;

  /// 支付类型编号
  String? frpCode;

  /// 支付渠道
  String? channel;

  /// 银行卡号（通联快捷支付必传）
  String? bankCard;

  /// 是否使用余额。1、是；0、否
  int? deductBalance;

  /// 支付密码（使用余额必传）
  String? password;

  /// 支付密码（明文）
  int? cleartext;

  /// 构造函数
  ProductRequest({
    this.orderCode,
    this.openId,
    this.appId,
    this.frpCode,
    this.channel,
    this.bankCard,
    this.deductBalance,
    this.password,
    this.cleartext,
  }) : assert(orderCode != null && orderCode.isNotEmpty);
}
