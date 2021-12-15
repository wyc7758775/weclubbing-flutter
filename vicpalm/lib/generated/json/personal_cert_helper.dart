import 'package:com_weclubbing_vicpalm/routes/user/models/profit/personal_cert.dart';

personalCertFromJson(PersonalCert data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['urls'] != null) {
    data.urls = json['urls'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['operatorId'] != null) {
    data.operatorId = json['operatorId'].toString();
  }
  if (json['operatorTime'] != null) {
    data.operatorTime = json['operatorTime'] is String
        ? int.tryParse(json['operatorTime'])
        : json['operatorTime'].toInt();
  }
  if (json['audit'] != null) {
    data.audit = json['audit'] is String
        ? int.tryParse(json['audit'])
        : json['audit'].toInt();
  }
  if (json['validST'] != null) {
    data.validST = json['validST'] is String
        ? int.tryParse(json['validST'])
        : json['validST'].toInt();
  }
  if (json['validET'] != null) {
    data.validET = json['validET'] is String
        ? int.tryParse(json['validET'])
        : json['validET'].toInt();
  }
  return data;
}

Map<String, dynamic> personalCertToJson(PersonalCert entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['userId'] = entity.userId;
  data['type'] = entity.type;
  data['name'] = entity.name;
  data['urls'] = entity.urls;
  data['url'] = entity.url;
  data['memo'] = entity.memo;
  data['operatorId'] = entity.operatorId;
  data['operatorTime'] = entity.operatorTime;
  data['audit'] = entity.audit;
  data['validST'] = entity.validST;
  data['validET'] = entity.validET;
  return data;
}
