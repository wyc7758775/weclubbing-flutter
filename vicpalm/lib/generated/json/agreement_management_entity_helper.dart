import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';

agreementManagementEntityFromJson(
    AgreementManagementEntity data, Map<String, dynamic> json) {
  if (json['signList'] != null) {
    data.signList = (json['signList'] as List)
        .map((v) => AgreementListItem().fromJson(v))
        .toList();
  }
  if (json['regionAgentList'] != null) {
    data.regionAgentList = (json['regionAgentList'] as List)
        .map((v) => AgreementListItem().fromJson(v))
        .toList();
  }
  if (json['promoteList'] != null) {
    data.promoteList = (json['promoteList'] as List)
        .map((v) => AgreementListItem().fromJson(v))
        .toList();
  }
  if (json['checkinList'] != null) {
    data.checkinList = (json['checkinList'] as List)
        .map((v) => AgreementListItem().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> agreementManagementEntityToJson(
    AgreementManagementEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['signList'] = entity.signList?.map((v) => v.toJson())?.toList();
  data['regionAgentList'] =
      entity.regionAgentList?.map((v) => v.toJson())?.toList();
  data['promoteList'] = entity.promoteList?.map((v) => v.toJson())?.toList();
  data['checkinList'] = entity.checkinList?.map((v) => v.toJson())?.toList();
  return data;
}

agreementListItemFromJson(AgreementListItem data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['fileName'] != null) {
    data.fileName = json['fileName'].toString();
  }
  if (json['fileId'] != null) {
    data.fileId = json['fileId'].toString();
  }
  if (json['signStatus'] != null) {
    data.signStatus = json['signStatus'] is String
        ? int.tryParse(json['signStatus'])
        : json['signStatus'].toInt();
  }
  if (json['signDate'] != null) {
    data.signDate = json['signDate'].toString();
  }
  if (json['dueDate'] != null) {
    data.dueDate = json['dueDate'].toString();
  }
  if (json['logoUrl'] != null) {
    data.logoUrl = json['logoUrl'].toString();
  }
  if (json['tip'] != null) {
    data.tip = json['tip'].toString();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
  }
  if (json['flowId'] != null) {
    data.flowId = json['flowId'].toString();
  }
  if (json['fileUrl'] != null) {
    data.fileUrl = json['fileUrl'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['templateId'] != null) {
    data.templateId = json['templateId'].toString();
  }
  if (json['contractUrl'] != null) {
    data.contractUrl = json['contractUrl'].toString();
  }
  if (json['signIde'] != null) {
    data.signIde = json['signIde'] is String
        ? int.tryParse(json['signIde'])
        : json['signIde'].toInt();
  }
  if (json['allowSignIde'] != null) {
    data.allowSignIde = json['allowSignIde'] is String
        ? int.tryParse(json['allowSignIde'])
        : json['allowSignIde'].toInt();
  }
  if (json['promoterStatus'] != null) {
    data.promoterStatus = json['promoterStatus'] is String
        ? int.tryParse(json['promoterStatus'])
        : json['promoterStatus'].toInt();
  }
  if (json['inviteCode'] != null) {
    data.inviteCode = json['inviteCode'].toString();
  }
  if (json['auditMemo'] != null) {
    data.auditMemo = json['auditMemo'].toString();
  }
  if (json['provinceName'] != null) {
    data.provinceName = json['provinceName'].toString();
  }
  if (json['cityName'] != null) {
    data.cityName = json['cityName'].toString();
  }
  if (json['countyName'] != null) {
    data.countyName = json['countyName'].toString();
  }
  if (json['countyCode'] != null) {
    data.countyCode = json['countyCode'].toString();
  }
  return data;
}

Map<String, dynamic> agreementListItemToJson(AgreementListItem entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['fileName'] = entity.fileName;
  data['fileId'] = entity.fileId;
  data['signStatus'] = entity.signStatus;
  data['signDate'] = entity.signDate;
  data['dueDate'] = entity.dueDate;
  data['logoUrl'] = entity.logoUrl;
  data['tip'] = entity.tip;
  data['amount'] = entity.amount;
  data['flowId'] = entity.flowId;
  data['fileUrl'] = entity.fileUrl;
  data['type'] = entity.type;
  data['templateId'] = entity.templateId;
  data['contractUrl'] = entity.contractUrl;
  data['signIde'] = entity.signIde;
  data['allowSignIde'] = entity.allowSignIde;
  data['promoterStatus'] = entity.promoterStatus;
  data['inviteCode'] = entity.inviteCode;
  data['auditMemo'] = entity.auditMemo;
  data['provinceName'] = entity.provinceName;
  data['cityName'] = entity.cityName;
  data['countyName'] = entity.countyName;
  data['countyCode'] = entity.countyCode;
  return data;
}
