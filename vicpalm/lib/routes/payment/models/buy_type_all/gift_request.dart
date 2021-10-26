import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/23 15:17
/// 说明: 直播礼物
///
/// * [frpCode] 类型: [String], 必填, 支付平台编号(ALIPAY_H5:支付宝; WEIXIN_APP:微信APP;WEIXIN_APP2:微信APP+; WEIXIN_XCX:微信小程序; )
/// * [giftCode] 类型: [String], 必填, 礼物编号
/// * [num] 类型: [int], 必填, 数量
/// * [relationCode] 类型: [String], 必填, 直播编号
///
/// * [openId] 类型: [String], 选填, openId(仅为微信小程序需要填写)
/// * [appId] 类型: [String], 选填, appId(仅为微信小程序需要填写)
/// * [channel] 类型: [String], 选填, 支付渠道
/// * [bankCard] 类型: [String], 选填, 银行卡号(通联快捷支付必传)
///
class GiftRequest with JsonConvert<GiftRequest> {
  /// 支付平台编号(ALIPAY_H5:支付宝; WEIXIN_APP:微信APP;WEIXIN_APP2:微信APP+; WEIXIN_XCX:微信小程序; )
  String? frpCode;

  /// 礼物编号
  String? giftCode;

  /// 数量
  int? num;

  /// 直播编号
  String? relationCode;

  /// openId(仅为微信小程序需要填写)
  String? openId;

  /// appId(仅为微信小程序需要填写)
  String? appId;

  /// 支付渠道
  String? channel;

  /// 银行卡号(通联快捷支付必传)
  String? bankCard;

  /// 构造函数
  GiftRequest({
    this.frpCode,
    this.giftCode,
    this.num,
    this.relationCode,
    this.openId,
    this.appId,
    this.channel,
    this.bankCard,
  })  : assert(giftCode != null && giftCode.isNotEmpty),
        assert(num != null),
        assert(relationCode != null && relationCode.isNotEmpty);
}
