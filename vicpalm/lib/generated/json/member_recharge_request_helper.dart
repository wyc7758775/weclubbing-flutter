import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/member_recharge_request.dart';

memberRechargeRequestFromJson(
    MemberRechargeRequest data, Map<String, dynamic> json) {
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
  }
  if (json['openId'] != null) {
    data.openId = json['openId'].toString();
  }
  if (json['appId'] != null) {
    data.appId = json['appId'].toString();
  }
  if (json['frpCode'] != null) {
    data.frpCode = json['frpCode'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  if (json['couponCode'] != null) {
    data.couponCode = json['couponCode'].toString();
  }
  return data;
}

Map<String, dynamic> memberRechargeRequestToJson(MemberRechargeRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['merchantCode'] = entity.merchantCode;
  data['channel'] = entity.channel;
  data['amount'] = entity.amount;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['frpCode'] = entity.frpCode;
  data['bankCard'] = entity.bankCard;
  data['couponCode'] = entity.couponCode;
  return data;
}
