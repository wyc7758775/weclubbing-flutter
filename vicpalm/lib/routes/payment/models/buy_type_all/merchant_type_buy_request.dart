import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/22 17:25
/// 说明: 企业购买请求类
///
/// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
/// * [frpCode] 类型: String, 必填, 支付方式编码
/// * [openId] 类型: String, 必填, 用户openid
/// * [appId] 类型: String, 必填, 小程序appId
/// * [buyType] 类型: String, 必填, 购买服务类型(365)
///
/// * [ticketCode] 类型: String, 选填, 优惠券编码
/// * [promoterCode] 类型: String, 选填, 邀请码
class MerchantTypeBuyRequest with JsonConvert<MerchantTypeBuyRequest> {
  /// 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  String? stepType;

  /// 支付方式编码
  String? frpCode;

  /// 小程序appId
  String? openId;

  /// 小程序appId
  String? appId;

  /// 购买服务类型(365)
  String? buyType;

  /// 优惠券编码
  String? ticketCode;

  /// 邀请码
  String? promoterCode;

  /// 构造函数
  MerchantTypeBuyRequest({
    this.stepType,
    this.frpCode,
    this.openId,
    this.appId,
    this.buyType,
    this.ticketCode,
    this.promoterCode,
  })  : assert(stepType != null && stepType.isNotEmpty),
        assert(buyType != null && buyType.isNotEmpty);
}
