import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class TradingChannelResponseData with JsonConvert<TradingChannelResponseData> {
  @JSONField(name: "BANK")
  bool? bANK;
  @JSONField(name: "ALIPAY_H5")
  bool? alipayH5;
  @JSONField(name: "UNIONPAY_H5")
  bool? unionpayH5;
  @JSONField(name: "ALIPAY_NATIVE")
  bool? alipayNative;
  @JSONField(name: "WEIXIN_APP3")
  bool? weixinApp3;
  @JSONField(name: "WEIXIN_APP2")
  bool? weixinApp2;
  @JSONField(name: "WEIXIN_APP")
  bool? weixinApp;
  @JSONField(name: "UNIONPAY_APP")
  bool? unionpayApp;
}
