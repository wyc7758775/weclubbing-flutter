import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/user_pay_request.dart';

userPayRequestFromJson(UserPayRequest data, Map<String, dynamic> json) {
  if (json['stepType'] != null) {
    data.stepType = json['stepType'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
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
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['auditMemo'] != null) {
    data.auditMemo = json['auditMemo'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  return data;
}

Map<String, dynamic> userPayRequestToJson(UserPayRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['stepType'] = entity.stepType;
  data['type'] = entity.type;
  data['frpCode'] = entity.frpCode;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['promoterCode'] = entity.promoterCode;
  data['channel'] = entity.channel;
  data['auditMemo'] = entity.auditMemo;
  data['bankCard'] = entity.bankCard;
  return data;
}
