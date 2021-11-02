import 'package:com_weclubbing_vicpalm/routes/esign/models/esign_person_sign_info_entity.dart';

esignPersonSignInfoEntityFromJson(
    EsignPersonSignInfoEntity data, Map<String, dynamic> json) {
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'].toString();
  }
  if (json['accountId'] != null) {
    data.accountId = json['accountId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['thirdPartyUserId'] != null) {
    data.thirdPartyUserId = json['thirdPartyUserId'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['creator'] != null) {
    data.creator = json['creator'].toString();
  }
  if (json['inviteCode'] != null) {
    data.inviteCode = json['inviteCode'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['sealId'] != null) {
    data.sealId = json['sealId'];
  }
  if (json['ideAddr'] != null) {
    data.ideAddr = json['ideAddr'].toString();
  }
  if (json['ideFront'] != null) {
    data.ideFront = json['ideFront'].toString();
  }
  if (json['ideBack'] != null) {
    data.ideBack = json['ideBack'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['idNumber'] != null) {
    data.idNumber = json['idNumber'].toString();
  }
  if (json['mobile'] != null) {
    data.mobile = json['mobile'].toString();
  }
  if (json['accountType'] != null) {
    data.accountType = json['accountType'] is String
        ? int.tryParse(json['accountType'])
        : json['accountType'].toInt();
  }
  if (json['bankName'] != null) {
    data.bankName = json['bankName'].toString();
  }
  if (json['bankCardNumber'] != null) {
    data.bankCardNumber = json['bankCardNumber'].toString();
  }
  if (json['bankOpenName'] != null) {
    data.bankOpenName = json['bankOpenName'].toString();
  }
  if (json['email'] != null) {
    data.email = json['email'].toString();
  }
  if (json['templateName'] != null) {
    data.templateName = json['templateName'].toString();
  }
  if (json['templateType'] != null) {
    data.templateType = json['templateType'].toString();
  }
  return data;
}

Map<String, dynamic> esignPersonSignInfoEntityToJson(
    EsignPersonSignInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['accountId'] = entity.accountId;
  data['name'] = entity.name;
  data['thirdPartyUserId'] = entity.thirdPartyUserId;
  data['userId'] = entity.userId;
  data['creator'] = entity.creator;
  data['inviteCode'] = entity.inviteCode;
  data['phone'] = entity.phone;
  data['sealId'] = entity.sealId;
  data['ideAddr'] = entity.ideAddr;
  data['ideFront'] = entity.ideFront;
  data['ideBack'] = entity.ideBack;
  data['url'] = entity.url;
  data['idNumber'] = entity.idNumber;
  data['mobile'] = entity.mobile;
  data['accountType'] = entity.accountType;
  data['bankName'] = entity.bankName;
  data['bankCardNumber'] = entity.bankCardNumber;
  data['bankOpenName'] = entity.bankOpenName;
  data['email'] = entity.email;
  data['templateName'] = entity.templateName;
  data['templateType'] = entity.templateType;
  return data;
}
