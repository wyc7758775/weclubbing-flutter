import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/merchant_type_buy_request.dart';

merchantTypeBuyRequestFromJson(
    MerchantTypeBuyRequest data, Map<String, dynamic> json) {
  if (json['stepType'] != null) {
    data.stepType = json['stepType'].toString();
  }
  if (json['frpCode'] != null) {
    data.frpCode = json['frpCode'].toString();
  }
  if (json['openId'] != null) {
    data.openId = json['openId'].toString();
  }
  if (json['appId'] != null) {
    data.appId = json['appId'].toString();
  }
  if (json['buyType'] != null) {
    data.buyType = json['buyType'].toString();
  }
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  return data;
}

Map<String, dynamic> merchantTypeBuyRequestToJson(
    MerchantTypeBuyRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['stepType'] = entity.stepType;
  data['frpCode'] = entity.frpCode;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['buyType'] = entity.buyType;
  data['ticketCode'] = entity.ticketCode;
  data['promoterCode'] = entity.promoterCode;
  return data;
}
