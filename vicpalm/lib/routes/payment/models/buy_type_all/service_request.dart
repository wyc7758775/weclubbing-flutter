import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/22 16:59
/// 说明: 增值服务
///
/// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
/// * [services] 类型: String, 必填, 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
/// * [frpCode] 类型: String, 必填, 支付方式编码
/// * [openId] 类型: String, 必填, 用户openid
/// * [appId] 类型: String, 必填, 小程序appId
///
/// * [promoterCode] 类型: String, 选填, 邀请码
/// * [channel] 类型: String, 选填, 支付渠道
/// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
class ServiceRequest with JsonConvert<ServiceRequest> {
  /// 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  String? stepType;

  /// 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
  String? services;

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

  /// 银行卡号（通联快捷支付必传）
  String? bankCard;

  /// 构造函数
  ServiceRequest({
    this.stepType,
    this.services,
    this.frpCode,
    this.openId,
    this.appId,
    this.promoterCode,
    this.channel,
    this.bankCard,
  })  : assert(stepType != null && stepType.isNotEmpty),
        assert(services != null && services.isNotEmpty);
}
