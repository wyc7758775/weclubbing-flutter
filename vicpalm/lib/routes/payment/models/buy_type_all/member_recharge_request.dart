import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/23 15:35
/// 说明: 会员充值请求类
///
/// * [merchantCode] 类型: [String], 必填, 商户Code
/// * [channel] 类型: [String], 必填, 支付渠道（汇聚：channel_joinpay;微信：channel_wechat）
/// * [amount] 类型: [int], 必填, 充值金额
///
/// * [openId] 类型: [String], 选填, openId
/// * [appId] 类型: [String], 选填, appId
/// * [frpCode] 类型: [String], 选填, 支付类型编号
/// * [bankCard] 类型: [String], 选填, 银行卡号（通联快捷支付必传）
/// * [couponCode] 类型: [String], 选填, 优惠券编号
///
class MemberRechargeRequest with JsonConvert<MemberRechargeRequest> {
  /// 商户Code
  String? merchantCode;

  /// 支付渠道（汇聚：channel_joinpay;微信：channel_wechat）
  String? channel;

  /// 充值金额
  int? amount;

  /// openId
  String? openId;

  /// appId
  String? appId;

  /// 支付类型编号
  String? frpCode;

  /// 银行卡号（通联快捷支付必传）
  String? bankCard;

  /// 优惠券编号
  String? couponCode;

  /// 构造函数
  MemberRechargeRequest({
    this.merchantCode,
    this.channel,
    this.amount,
    this.openId,
    this.appId,
    this.frpCode,
    this.bankCard,
    this.couponCode,
  })  : assert(merchantCode != null && merchantCode.isNotEmpty),
        assert(channel != null && channel.isNotEmpty),
        assert(amount != null);
}
