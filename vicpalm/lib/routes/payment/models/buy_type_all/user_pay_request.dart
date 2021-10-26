import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/22 17:15
/// 说明: 电子签章请求类
///
/// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付)
/// * [type] 类型: String, 必填, 支付类型(agent)
/// * [frpCode] 类型: String, 必填, 支付方式编码
/// * [openId] 类型: String, 必填, 用户openid
/// * [appId] 类型: String, 必填, 小程序appId
///
/// * [promoterCode] 类型: String, 选填, 邀请码
/// * [channel] 类型: String, 选填, 支付渠道
/// * [auditMemo] 类型: String, 选填, 用户提交的审核备注
/// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
class UserPayRequest with JsonConvert<UserPayRequest> {
  /// 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付)
  String? stepType;

  /// 支付类型(agent)
  String? type;

  /// 支付方式编码
  String? frpCode;

  /// 用户openid
  String? openId;

  /// 小程序appId
  String? appId;

  /// 邀请码
  String? promoterCode;

  /// 支付渠道
  String? channel;

  /// 用户提交的审核备注
  String? auditMemo;

  /// 银行卡号（通联快捷支付必传）
  String? bankCard;

  /// 构造函数
  UserPayRequest({
    this.stepType,
    this.type,
    this.frpCode,
    this.openId,
    this.appId,
    this.promoterCode,
    this.channel,
    this.auditMemo,
    this.bankCard,
  })  : assert(stepType != null && stepType.isNotEmpty),
        assert(type != null && type.isNotEmpty);
}
