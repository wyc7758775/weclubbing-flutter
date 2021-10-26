import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class VerifyBankSmsResponseData with JsonConvert<VerifyBankSmsResponseData> {
  String? orderNo;
  String? orderType;
  VerifyBankSmsResponseDataParams? params;
  bool? needPay;
  dynamic? data;
  dynamic? amount;
  dynamic? step;
  String? orderTypeEnum;
}

class VerifyBankSmsResponseDataParams
    with JsonConvert<VerifyBankSmsResponseDataParams> {
  @JSONField(name: "ra_Status")
  String? raStatus;
  @JSONField(name: "rb_Msg")
  String? rbMsg;
}
