import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_cert_list_response_entity.dart';

getCertListResponseDataFromJson(
    GetCertListResponseData data, Map<String, dynamic> json) {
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
    data.memo = json['memo'];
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
    data.validET = json['validET'];
  }
  if (json['batchCode'] != null) {
    data.batchCode = json['batchCode'];
  }
  if (json['bankCardData'] != null) {
    data.bankCardData =
        GetCertListResponseDataBankCardData().fromJson(json['bankCardData']);
  }
  if (json['corpName'] != null) {
    data.corpName = json['corpName'].toString();
  }
  if (json['corpIdCard'] != null) {
    data.corpIdCard = json['corpIdCard'].toString();
  }
  if (json['corpIdCardPic'] != null) {
    data.corpIdCardPic = json['corpIdCardPic'].toString();
  }
  if (json['corpValidST'] != null) {
    data.corpValidST = json['corpValidST'] is String
        ? int.tryParse(json['corpValidST'])
        : json['corpValidST'].toInt();
  }
  if (json['corpValidET'] != null) {
    data.corpValidET = json['corpValidET'] is String
        ? int.tryParse(json['corpValidET'])
        : json['corpValidET'].toInt();
  }
  if (json['authorizationDate'] != null) {
    data.authorizationDate = json['authorizationDate'] is String
        ? int.tryParse(json['authorizationDate'])
        : json['authorizationDate'].toInt();
  }
  return data;
}

Map<String, dynamic> getCertListResponseDataToJson(
    GetCertListResponseData entity) {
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
  data['batchCode'] = entity.batchCode;
  data['bankCardData'] = entity.bankCardData?.toJson();
  data['corpName'] = entity.corpName;
  data['corpIdCard'] = entity.corpIdCard;
  data['corpIdCardPic'] = entity.corpIdCardPic;
  data['corpValidST'] = entity.corpValidST;
  data['corpValidET'] = entity.corpValidET;
  data['authorizationDate'] = entity.authorizationDate;
  return data;
}

getCertListResponseDataBankCardDataFromJson(
    GetCertListResponseDataBankCardData data, Map<String, dynamic> json) {
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['idCard'] != null) {
    data.idCard = json['idCard'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  return data;
}

Map<String, dynamic> getCertListResponseDataBankCardDataToJson(
    GetCertListResponseDataBankCardData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['bankCard'] = entity.bankCard;
  data['phone'] = entity.phone;
  data['idCard'] = entity.idCard;
  data['name'] = entity.name;
  return data;
}
