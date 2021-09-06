import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 支付返回model
class PaySubmitCommitEntity with JsonConvert<PaySubmitCommitEntity> {
  String? orderNo;
  String? orderType;
  PaySubmitCommitParams? params;
  bool? needPay;
  String? data;
  String? amount;
  dynamic step;
  String? orderTypeEnum;
}

/// 支付小程序相关参数
class PaySubmitCommitParams with JsonConvert<PaySubmitCommitParams> {
  @JSONField(name: "app_id")
  String? appId;
  @JSONField(name: "original_id")
  String? originalId;
  @JSONField(name: "prepay_id")
  dynamic prepayId;
  @JSONField(name: "rc_Result")
  String? rcResult;
}
