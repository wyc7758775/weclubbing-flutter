import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_result_wechat_entity.dart';

payResultWechatEntityFromJson(
    PayResultWechatEntity data, Map<String, dynamic> json) {
  if (json['orderNo'] != null) {
    data.orderNo = json['orderNo'].toString();
  }
  if (json['orderType'] != null) {
    data.orderType = json['orderType'].toString();
  }
  if (json['params'] != null) {
    data.params = PayResultWechatParams().fromJson(json['params']);
  }
  if (json['needPay'] != null) {
    data.needPay = json['needPay'];
  }
  if (json['data'] != null) {
    data.data = json['data'].toString();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'].toString();
  }
  if (json['step'] != null) {
    data.step = json['step'];
  }
  if (json['orderTypeEnum'] != null) {
    data.orderTypeEnum = json['orderTypeEnum'].toString();
  }
  return data;
}

Map<String, dynamic> payResultWechatEntityToJson(PayResultWechatEntity entity) {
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

payResultWechatParamsFromJson(
    PayResultWechatParams data, Map<String, dynamic> json) {
  if (json['app_id'] != null) {
    data.appId = json['app_id'].toString();
  }
  if (json['original_id'] != null) {
    data.originalId = json['original_id'].toString();
  }
  if (json['prepay_id'] != null) {
    data.prepayId = json['prepay_id'];
  }
  if (json['rc_Result'] != null) {
    data.rcResult = json['rc_Result'].toString();
  }
  return data;
}

Map<String, dynamic> payResultWechatParamsToJson(PayResultWechatParams entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['app_id'] = entity.appId;
  data['original_id'] = entity.originalId;
  data['prepay_id'] = entity.prepayId;
  data['rc_Result'] = entity.rcResult;
  return data;
}
