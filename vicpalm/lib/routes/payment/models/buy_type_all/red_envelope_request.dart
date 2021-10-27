import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/23 15:44
/// 说明: 红包支付请求类
///
/// * [amount] 类型: [int], 必填, 金额（分）
/// * [num] 类型: [int], 必填, 数量
/// * [title] 类型: [String], 必填, 标语
/// * [relationType] 类型: [String], 必填, 关联类型
/// * [relationCode] 类型: [String], 必填, 关联编号（群ID）
///
/// * [frpCode] 类型: [String], 必填, 支付平台编号(ALIPAY_H5:支付宝; WEIXIN_APP:微信APP;WEIXIN_APP2:微信APP+; WEIXIN_XCX:微信小程序; )
/// * [cover] 类型: [String], 必填, 封面
/// * [attachedCode] 类型: [String], 必填, 附件code
/// * [attachedType] 类型: [String], 必填, 附件类型
/// * [openId] 类型: [String], 必填, openId(仅为微信小程序需要填写)
/// * [appId] 类型: [String], 必填, appId(仅为微信小程序需要填写)
/// * [channel] 类型: [String], 必填, 支付渠道
/// * [bankCard] 类型: [String], 必填, 银行卡号(通联快捷支付必传)
/// * [fromUserName] 类型: [String], 必填, 发送人昵称
/// * [fromUserImg] 类型: [String], 必填, 发送人头像
class RedEnvelopeRequest with JsonConvert<RedEnvelopeRequest> {
  /// 金额（分）
  int? amount;

  /// 数量
  int? num;

  /// 标语
  String? title;

  /// 关联类型
  String? relationType;

  /// 关联编号（群ID）
  String? relationCode;

  /// 支付平台编号(ALIPAY_H5:支付宝; WEIXIN_APP:微信APP;WEIXIN_APP2:微信APP+; WEIXIN_XCX:微信小程序; )
  String? frpCode;

  /// 封面
  String? cover;

  /// 附件code
  String? attachedCode;

  /// 附件类型
  String? attachedType;

  /// openId(仅为微信小程序需要填写)
  String? openId;

  /// appId(仅为微信小程序需要填写)
  String? appId;

  /// 支付渠道
  String? channel;

  /// 银行卡号(通联快捷支付必传)
  String? bankCard;

  /// 发送人昵称
  String? fromUserName;

  /// 发送人头像
  String? fromUserImg;

  /// 构造函数
  RedEnvelopeRequest({
    this.amount,
    this.num,
    this.title,
    this.relationType,
    this.relationCode,
    this.frpCode,
    this.cover,
    this.attachedCode,
    this.attachedType,
    this.openId,
    this.appId,
    this.channel,
    this.bankCard,
    this.fromUserName,
    this.fromUserImg,
  })  : assert(amount != null),
        assert(num != null),
        assert(title != null && title.isNotEmpty),
        assert(relationType != null && relationType.isNotEmpty),
        assert(relationCode != null && relationCode.isNotEmpty);
}
