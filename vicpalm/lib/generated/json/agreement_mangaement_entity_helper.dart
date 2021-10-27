import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_mangaement_entity.dart';

agreementMangaementEntityFromJson(
    AgreementMangaementEntity data, Map<String, dynamic> json) {
  if (json['signList'] != null) {
    data.signList = (json['signList'] as List)
        .map((v) => AgreementMangaementSignList().fromJson(v))
        .toList();
  }
  if (json['regionAgentList'] != null) {
    data.regionAgentList = (json['regionAgentList'] as List)
        .map((v) => AgreementMangaementRegionAgentList().fromJson(v))
        .toList();
  }
  if (json['promoteList'] != null) {
    data.promoteList = (json['promoteList'] as List)
        .map((v) => AgreementMangaementPromoteList().fromJson(v))
        .toList();
  }
  if (json['checkinList'] != null) {
    data.checkinList = (json['checkinList'] as List)
        .map((v) => AgreementMangaementCheckinList().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> agreementMangaementEntityToJson(
    AgreementMangaementEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['signList'] = entity.signList?.map((v) => v.toJson())?.toList();
  data['regionAgentList'] =
      entity.regionAgentList?.map((v) => v.toJson())?.toList();
  data['promoteList'] = entity.promoteList?.map((v) => v.toJson())?.toList();
  data['checkinList'] = entity.checkinList?.map((v) => v.toJson())?.toList();
  return data;
}

agreementMangaementSignListFromJson(
    AgreementMangaementSignList data, Map<String, dynamic> json) {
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
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'];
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
  if (json['bankName'] != null) {
    data.bankName = json['bankName'];
  }
  if (json['bankCardNumber'] != null) {
    data.bankCardNumber = json['bankCardNumber'];
  }
  if (json['bankOpenName'] != null) {
    data.bankOpenName = json['bankOpenName'];
  }
  if (json['email'] != null) {
    data.email = json['email'];
  }
  if (json['countyCode'] != null) {
    data.countyCode = json['countyCode'].toString();
  }
  return data;
}

Map<String, dynamic> agreementMangaementSignListToJson(
    AgreementMangaementSignList entity) {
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
  data['merchantCode'] = entity.merchantCode;
  data['contractUrl'] = entity.contractUrl;
  data['signIde'] = entity.signIde;
  data['allowSignIde'] = entity.allowSignIde;
  data['promoterStatus'] = entity.promoterStatus;
  data['inviteCode'] = entity.inviteCode;
  data['auditMemo'] = entity.auditMemo;
  data['provinceName'] = entity.provinceName;
  data['cityName'] = entity.cityName;
  data['countyName'] = entity.countyName;
  data['bankName'] = entity.bankName;
  data['bankCardNumber'] = entity.bankCardNumber;
  data['bankOpenName'] = entity.bankOpenName;
  data['email'] = entity.email;
  data['countyCode'] = entity.countyCode;
  return data;
}

agreementMangaementRegionAgentListFromJson(
    AgreementMangaementRegionAgentList data, Map<String, dynamic> json) {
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
    data.signDate = json['signDate'];
  }
  if (json['dueDate'] != null) {
    data.dueDate = json['dueDate'];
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
    data.fileUrl = json['fileUrl'];
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['templateId'] != null) {
    data.templateId = json['templateId'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'];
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
  if (json['countyCode'] != null) {
    data.countyCode = json['countyCode'].toString();
  }
  return data;
}

Map<String, dynamic> agreementMangaementRegionAgentListToJson(
    AgreementMangaementRegionAgentList entity) {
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
  data['merchantCode'] = entity.merchantCode;
  data['contractUrl'] = entity.contractUrl;
  data['signIde'] = entity.signIde;
  data['allowSignIde'] = entity.allowSignIde;
  data['promoterStatus'] = entity.promoterStatus;
  data['inviteCode'] = entity.inviteCode;
  data['auditMemo'] = entity.auditMemo;
  data['provinceName'] = entity.provinceName;
  data['cityName'] = entity.cityName;
  data['countyName'] = entity.countyName;
  data['bankName'] = entity.bankName;
  data['bankCardNumber'] = entity.bankCardNumber;
  data['bankOpenName'] = entity.bankOpenName;
  data['email'] = entity.email;
  data['countyCode'] = entity.countyCode;
  return data;
}

agreementMangaementPromoteListFromJson(
    AgreementMangaementPromoteList data, Map<String, dynamic> json) {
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
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'];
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
    data.provinceName = json['provinceName'];
  }
  if (json['cityName'] != null) {
    data.cityName = json['cityName'];
  }
  if (json['countyName'] != null) {
    data.countyName = json['countyName'];
  }
  if (json['bankName'] != null) {
    data.bankName = json['bankName'];
  }
  if (json['bankCardNumber'] != null) {
    data.bankCardNumber = json['bankCardNumber'];
  }
  if (json['bankOpenName'] != null) {
    data.bankOpenName = json['bankOpenName'];
  }
  if (json['email'] != null) {
    data.email = json['email'];
  }
  if (json['countyCode'] != null) {
    data.countyCode = json['countyCode'];
  }
  return data;
}

Map<String, dynamic> agreementMangaementPromoteListToJson(
    AgreementMangaementPromoteList entity) {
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
  data['merchantCode'] = entity.merchantCode;
  data['contractUrl'] = entity.contractUrl;
  data['signIde'] = entity.signIde;
  data['allowSignIde'] = entity.allowSignIde;
  data['promoterStatus'] = entity.promoterStatus;
  data['inviteCode'] = entity.inviteCode;
  data['auditMemo'] = entity.auditMemo;
  data['provinceName'] = entity.provinceName;
  data['cityName'] = entity.cityName;
  data['countyName'] = entity.countyName;
  data['bankName'] = entity.bankName;
  data['bankCardNumber'] = entity.bankCardNumber;
  data['bankOpenName'] = entity.bankOpenName;
  data['email'] = entity.email;
  data['countyCode'] = entity.countyCode;
  return data;
}

agreementMangaementCheckinListFromJson(
    AgreementMangaementCheckinList data, Map<String, dynamic> json) {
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
    data.signDate = json['signDate'];
  }
  if (json['dueDate'] != null) {
    data.dueDate = json['dueDate'];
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
    data.fileUrl = json['fileUrl'];
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['templateId'] != null) {
    data.templateId = json['templateId'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'];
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
    data.auditMemo = json['auditMemo'];
  }
  if (json['provinceName'] != null) {
    data.provinceName = json['provinceName'];
  }
  if (json['cityName'] != null) {
    data.cityName = json['cityName'];
  }
  if (json['countyName'] != null) {
    data.countyName = json['countyName'];
  }
  if (json['bankName'] != null) {
    data.bankName = json['bankName'];
  }
  if (json['bankCardNumber'] != null) {
    data.bankCardNumber = json['bankCardNumber'];
  }
  if (json['bankOpenName'] != null) {
    data.bankOpenName = json['bankOpenName'];
  }
  if (json['email'] != null) {
    data.email = json['email'];
  }
  if (json['countyCode'] != null) {
    data.countyCode = json['countyCode'];
  }
  return data;
}

Map<String, dynamic> agreementMangaementCheckinListToJson(
    AgreementMangaementCheckinList entity) {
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
  data['merchantCode'] = entity.merchantCode;
  data['contractUrl'] = entity.contractUrl;
  data['signIde'] = entity.signIde;
  data['allowSignIde'] = entity.allowSignIde;
  data['promoterStatus'] = entity.promoterStatus;
  data['inviteCode'] = entity.inviteCode;
  data['auditMemo'] = entity.auditMemo;
  data['provinceName'] = entity.provinceName;
  data['cityName'] = entity.cityName;
  data['countyName'] = entity.countyName;
  data['bankName'] = entity.bankName;
  data['bankCardNumber'] = entity.bankCardNumber;
  data['bankOpenName'] = entity.bankOpenName;
  data['email'] = entity.email;
  data['countyCode'] = entity.countyCode;
  return data;
}
