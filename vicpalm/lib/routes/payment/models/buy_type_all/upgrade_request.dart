import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/22 16:52
/// 说明: 升级支付请求模型
///
/// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
/// * [merchantType] 类型: String, 必填, 企业类型(merchant/channel/ultimate)资费列表取
/// * [type] 类型: String, 必填, 续费类型(month/quarter/year)
/// * [online] 类型: int, 必填, 线上/线下(1/0)资费列表是否支持
/// * [frpCode] 类型: String, 必填, 支付方式编码
/// * [openId] 类型: String, 必填, 用户openid
/// * [appId] 类型: String, 必填, 小程序appId
///
/// * [ticketCode] 类型: String, 选填, 优惠券编码
/// * [promoterCode] 类型: String, 选填, 邀请码
/// * [docs] 类型: String, 选填, 申请文档
/// * [channel] 类型: String, 选填, 支付渠道
/// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
/// * [services] 类型: String, 选填, 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
/// * [upgradeType] 类型: String, 选填, 升级方式(默认全额：full全额/difference差价)
class UpgradeRequest with JsonConvert<UpgradeRequest> {
  /// 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  String? stepType;

  /// 企业类型(merchant/channel/ultimate)资费列表取
  String? merchantType;

  /// 续费类型(month/quarter/year)
  String? type;

  /// 线上/线下(1/0)资费列表是否支持
  int? online;

  /// 支付方式编码
  String? frpCode;

  /// 用户openid
  String? openId;

  /// 小程序appId
  String? appId;

  /// 优惠券编码
  String? ticketCode;

  /// 邀请码
  String? promoterCode;

  /// 申请文档
  String? docs;

  /// 支付渠道
  String? channel;

  /// 银行卡号（通联快捷支付必传）
  String? bankCard;

  /// 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
  String? services;

  /// 升级方式(默认全额：full全额/difference差价)
  String? upgradeType;

  /// 构造函数
  UpgradeRequest({
    this.stepType,
    this.merchantType,
    this.type,
    this.online,
    this.frpCode,
    this.openId,
    this.appId,
    this.ticketCode,
    this.promoterCode,
    this.docs,
    this.channel,
    this.bankCard,
    this.services,
    this.upgradeType,
  })  : assert(stepType != null && stepType.isNotEmpty),
        assert(merchantType != null && merchantType.isNotEmpty),
        assert(type != null && type.isNotEmpty),
        assert(online != null);
}
