import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/upgrade_request.dart';

upgradeRequestFromJson(UpgradeRequest data, Map<String, dynamic> json) {
  if (json['stepType'] != null) {
    data.stepType = json['stepType'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['online'] != null) {
    data.online = json['online'] is String
        ? int.tryParse(json['online'])
        : json['online'].toInt();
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
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['docs'] != null) {
    data.docs = json['docs'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  if (json['services'] != null) {
    data.services = json['services'].toString();
  }
  if (json['upgradeType'] != null) {
    data.upgradeType = json['upgradeType'].toString();
  }
  return data;
}

Map<String, dynamic> upgradeRequestToJson(UpgradeRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['stepType'] = entity.stepType;
  data['merchantType'] = entity.merchantType;
  data['type'] = entity.type;
  data['online'] = entity.online;
  data['frpCode'] = entity.frpCode;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['ticketCode'] = entity.ticketCode;
  data['promoterCode'] = entity.promoterCode;
  data['docs'] = entity.docs;
  data['channel'] = entity.channel;
  data['bankCard'] = entity.bankCard;
  data['services'] = entity.services;
  data['upgradeType'] = entity.upgradeType;
  return data;
}
