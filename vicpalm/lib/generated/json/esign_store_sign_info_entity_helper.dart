import 'package:com_weclubbing_vicpalm/routes/esign/models/esign_store_sign_info_entity.dart';

esignStoreSignInfoEntityFromJson(
    EsignStoreSignInfoEntity data, Map<String, dynamic> json) {
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['thirdPartyUserId'] != null) {
    data.thirdPartyUserId = json['thirdPartyUserId'].toString();
  }
  if (json['orgId'] != null) {
    data.orgId = json['orgId'].toString();
  }
  if (json['creator'] != null) {
    data.creator = json['creator'].toString();
  }
  if (json['idType'] != null) {
    data.idType = json['idType'].toString();
  }
  if (json['idNumber'] != null) {
    data.idNumber = json['idNumber'].toString();
  }
  if (json['orgLegalName'] != null) {
    data.orgLegalName = json['orgLegalName'].toString();
  }
  if (json['orgLegalIdNumber'] != null) {
    data.orgLegalIdNumber = json['orgLegalIdNumber'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['license'] != null) {
    data.license = json['license'].toString();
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
  if (json['templateName'] != null) {
    data.templateName = json['templateName'].toString();
  }
  if (json['inviteCode'] != null) {
    data.inviteCode = json['inviteCode'].toString();
  }
  return data;
}

Map<String, dynamic> esignStoreSignInfoEntityToJson(
    EsignStoreSignInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['name'] = entity.name;
  data['thirdPartyUserId'] = entity.thirdPartyUserId;
  data['orgId'] = entity.orgId;
  data['creator'] = entity.creator;
  data['idType'] = entity.idType;
  data['idNumber'] = entity.idNumber;
  data['orgLegalName'] = entity.orgLegalName;
  data['orgLegalIdNumber'] = entity.orgLegalIdNumber;
  data['merchantCode'] = entity.merchantCode;
  data['userId'] = entity.userId;
  data['phone'] = entity.phone;
  data['addr'] = entity.addr;
  data['license'] = entity.license;
  data['ideFront'] = entity.ideFront;
  data['ideBack'] = entity.ideBack;
  data['url'] = entity.url;
  data['templateName'] = entity.templateName;
  data['inviteCode'] = entity.inviteCode;
  return data;
}
