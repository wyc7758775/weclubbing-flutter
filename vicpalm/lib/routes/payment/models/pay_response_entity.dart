import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class PayResponseData with JsonConvert<PayResponseData> {
  String? orderNo;
  String? orderType;
  PayResponseDataParams? params;
  bool? needPay;
  String? data;
  String? amount;
  dynamic? step;
  String? orderTypeEnum;
}

class PayResponseDataParams with JsonConvert<PayResponseDataParams> {
  @JSONField(name: "app_id")
  String? appId;
  @JSONField(name: "original_id")
  String? originalId;
  @JSONField(name: "prepay_id")
  dynamic? prepayId;
  @JSONField(name: "rc_Result")
  String? rcResult;
}
