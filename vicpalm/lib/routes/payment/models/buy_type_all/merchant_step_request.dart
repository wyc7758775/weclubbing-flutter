import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/22 17:07
/// 说明: 入驻分步支付请求类
///
/// * [stepCode] 类型: String, 必填, 分步编码
/// * [frpCode] 类型: String, 必填, 支付方式编码
///
/// * [openId] 类型: String, 选填, 用户openid
/// * [appId] 类型: String, 选填, 小程序appId
/// * [channel] 类型: String, 选填, 支付渠道
/// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
class MerchantStepRequest with JsonConvert<MerchantStepRequest> {
  /// 分步编码
  String? stepCode;

  /// 支付方式编码
  String? frpCode;

  /// 用户openid
  String? openId;

  /// 小程序appId
  String? appId;

  /// 支付渠道
  String? channel;

  /// 银行卡号（通联快捷支付必传）
  String? bankCard;

  /// 构造函数
  MerchantStepRequest({
    this.stepCode,
    this.frpCode,
    this.openId,
    this.appId,
    this.channel,
    this.bankCard,
  }) : assert(stepCode != null && stepCode.isNotEmpty);
}
