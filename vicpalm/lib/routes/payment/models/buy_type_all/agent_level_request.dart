import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/20 23:14
/// 说明: 推广升级支付请求类
///
/// * [storeCode] 类型: [String], 必填, 商家code
///
/// * [openId] 类型: [String], 选填, openId(仅为微信小程序需要填写)
/// * [appId] 类型: [String], 选填, appId(仅为微信小程序需要填写)
/// * [frpCode] 类型: [String], 必填, 支付平台编号(ALIPAY_H5:支付宝; WEIXIN_APP:微信APP;WEIXIN_APP2:微信APP+; WEIXIN_XCX:微信小程序; )
/// * [channel] 类型: [String], 选填, 支付渠道
/// * [bankCard] 类型: [String], 选填, 银行卡号(通联快捷支付必传)
///
class AgentLevelRequest with JsonConvert<AgentLevelRequest> {
  /// 商家code
  String? storeCode;

  /// openId(仅为微信小程序需要填写)
  String? openId;

  /// appId(仅为微信小程序需要填写)
  String? appId;

  /// 支付平台编号(ALIPAY_H5:支付宝; WEIXIN_APP:微信APP;WEIXIN_APP2:微信APP+; WEIXIN_XCX:微信小程序; )
  String? frpCode;

  /// 支付渠道
  String? channel;

  /// 银行卡号(通联快捷支付必传)
  String? bankCard;

  /// 构造函数
  AgentLevelRequest({
    this.storeCode,
    this.openId,
    this.appId,
    this.frpCode,
    this.channel,
    this.bankCard,
  }) : assert(storeCode != null && storeCode.isNotEmpty);
}
