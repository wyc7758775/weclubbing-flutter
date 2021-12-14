import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/wechat_appId_entity.dart';

wechatAppIdEntityFromJson(WechatAppIdEntity data, Map<String, dynamic> json) {
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['mchId'] != null) {
    data.mchId = json['mchId'];
  }
  if (json['payServiceAmount'] != null) {
    data.payServiceAmount = json['payServiceAmount'];
  }
  if (json['apikey'] != null) {
    data.apikey = json['apikey'].toString();
  }
  if (json['ticket'] != null) {
    data.ticket = json['ticket'];
  }
  if (json['wechatAppId'] != null) {
    data.wechatAppId = json['wechatAppId'].toString();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'];
  }
  if (json['cert'] != null) {
    data.cert = json['cert'];
  }
  if (json['sameSubject'] != null) {
    data.sameSubject = json['sameSubject'] is String
        ? int.tryParse(json['sameSubject'])
        : json['sameSubject'].toInt();
  }
  if (json['secret'] != null) {
    data.secret = json['secret'].toString();
  }
  if (json['accessToken'] != null) {
    data.accessToken = json['accessToken'];
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['mpId'] != null) {
    data.mpId = json['mpId'].toString();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['expiresIn'] != null) {
    data.expiresIn = json['expiresIn'] is String
        ? int.tryParse(json['expiresIn'])
        : json['expiresIn'].toInt();
  }
  if (json['vrLink'] != null) {
    data.vrLink = json['vrLink'];
  }
  if (json['appId'] != null) {
    data.appId = json['appId'].toString();
  }
  if (json['publish'] != null) {
    data.publish = json['publish'] is String
        ? int.tryParse(json['publish'])
        : json['publish'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['json'] != null) {
    data.json = json['json'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> wechatAppIdEntityToJson(WechatAppIdEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['merchantCode'] = entity.merchantCode;
  data['mchId'] = entity.mchId;
  data['payServiceAmount'] = entity.payServiceAmount;
  data['apikey'] = entity.apikey;
  data['ticket'] = entity.ticket;
  data['wechatAppId'] = entity.wechatAppId;
  data['icon'] = entity.icon;
  data['cert'] = entity.cert;
  data['sameSubject'] = entity.sameSubject;
  data['secret'] = entity.secret;
  data['accessToken'] = entity.accessToken;
  data['type'] = entity.type;
  data['mpId'] = entity.mpId;
  data['merchantName'] = entity.merchantName;
  data['expiresIn'] = entity.expiresIn;
  data['vrLink'] = entity.vrLink;
  data['appId'] = entity.appId;
  data['publish'] = entity.publish;
  data['name'] = entity.name;
  data['json'] = entity.json;
  data['id'] = entity.id;
  data['status'] = entity.status;
  return data;
}
