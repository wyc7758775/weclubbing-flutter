import 'package:com_weclubbing_vicpalm/routes/payment/models/merchant_memberBalance_recharge_entity.dart';

merchantMemberBalanceRechargeEntityFromJson(
    MerchantMemberBalanceRechargeEntity data, Map<String, dynamic> json) {
  if (json['result'] != null) {
    data.result = json['result'];
  }
  if (json['resultCode'] != null) {
    data.resultCode = json['resultCode'].toString();
  }
  if (json['message'] != null) {
    data.message = json['message'].toString();
  }
  if (json['data'] != null) {
    data.data = MerchantMemberBalanceRechargeData().fromJson(json['data']);
  }
  return data;
}

Map<String, dynamic> merchantMemberBalanceRechargeEntityToJson(
    MerchantMemberBalanceRechargeEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data?.toJson();
  return data;
}

merchantMemberBalanceRechargeDataFromJson(
    MerchantMemberBalanceRechargeData data, Map<String, dynamic> json) {
  if (json['orderNo'] != null) {
    data.orderNo = json['orderNo'];
  }
  if (json['orderType'] != null) {
    data.orderType = json['orderType'].toString();
  }
  if (json['params'] != null) {
    data.params = json['params'];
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

Map<String, dynamic> merchantMemberBalanceRechargeDataToJson(
    MerchantMemberBalanceRechargeData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderNo'] = entity.orderNo;
  data['orderType'] = entity.orderType;
  data['params'] = entity.params;
  data['needPay'] = entity.needPay;
  data['data'] = entity.data;
  data['amount'] = entity.amount;
  data['step'] = entity.step;
  data['orderTypeEnum'] = entity.orderTypeEnum;
  return data;
}
