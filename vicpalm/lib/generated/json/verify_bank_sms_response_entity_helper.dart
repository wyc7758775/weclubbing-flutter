import 'package:com_weclubbing_vicpalm/routes/payment/models/verify_bank_sms_response_entity.dart';

verifyBankSmsResponseDataFromJson(
    VerifyBankSmsResponseData data, Map<String, dynamic> json) {
  if (json['orderNo'] != null) {
    data.orderNo = json['orderNo'].toString();
  }
  if (json['orderType'] != null) {
    data.orderType = json['orderType'].toString();
  }
  if (json['params'] != null) {
    data.params = VerifyBankSmsResponseDataParams().fromJson(json['params']);
  }
  if (json['needPay'] != null) {
    data.needPay = json['needPay'];
  }
  if (json['data'] != null) {
    data.data = json['data'];
  }
  if (json['amount'] != null) {
    data.amount = json['amount'];
  }
  if (json['step'] != null) {
    data.step = json['step'];
  }
  if (json['orderTypeEnum'] != null) {
    data.orderTypeEnum = json['orderTypeEnum'].toString();
  }
  return data;
}

Map<String, dynamic> verifyBankSmsResponseDataToJson(
    VerifyBankSmsResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderNo'] = entity.orderNo;
  data['orderType'] = entity.orderType;
  data['params'] = entity.params?.toJson();
  data['needPay'] = entity.needPay;
  data['data'] = entity.data;
  data['amount'] = entity.amount;
  data['step'] = entity.step;
  data['orderTypeEnum'] = entity.orderTypeEnum;
  return data;
}

verifyBankSmsResponseDataParamsFromJson(
    VerifyBankSmsResponseDataParams data, Map<String, dynamic> json) {
  if (json['ra_Status'] != null) {
    data.raStatus = json['ra_Status'].toString();
  }
  if (json['rb_Msg'] != null) {
    data.rbMsg = json['rb_Msg'].toString();
  }
  return data;
}

Map<String, dynamic> verifyBankSmsResponseDataParamsToJson(
    VerifyBankSmsResponseDataParams entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['ra_Status'] = entity.raStatus;
  data['rb_Msg'] = entity.rbMsg;
  return data;
}
