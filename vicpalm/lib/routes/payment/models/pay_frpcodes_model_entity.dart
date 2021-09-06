import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 获取可用支付model
class PayFrpcodesModelEntity with JsonConvert<PayFrpcodesModelEntity> {
  @JSONField(name: "BANK")
  bool bANK = false;
  @JSONField(name: "ALIPAY_H5")
  bool alipayH5 = false;
  @JSONField(name: "UNIONPAY_H5")
  bool unionpayH5 = false;
  @JSONField(name: "ALIPAY_NATIVE")
  bool alipayNative = false;
  @JSONField(name: "WEIXIN_APP3")
  bool weixinApp3 = true;
  @JSONField(name: "WEIXIN_APP2")
  bool weixinApp2 = false;
  @JSONField(name: "WEIXIN_APP")
  bool weixinApp = false;
  @JSONField(name: "UNIONPAY_APP")
  bool unionpayApp = false;
}
