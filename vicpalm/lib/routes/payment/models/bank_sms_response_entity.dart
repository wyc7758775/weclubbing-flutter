import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class BankSmsResponseData with JsonConvert<BankSmsResponseData> {
  String? orderNo;
  String? orderType;
  BankSmsResponseDataParams? params;
  bool? needPay;
  dynamic? data;
  dynamic? amount;
  dynamic? step;
  String? orderTypeEnum;
}

class BankSmsResponseDataParams with JsonConvert<BankSmsResponseDataParams> {
  @JSONField(name: "ra_Status")
  String? raStatus;
  @JSONField(name: "rb_Msg")
  String? rbMsg;
}
