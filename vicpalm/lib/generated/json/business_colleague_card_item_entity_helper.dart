import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_colleague_card_item_entity.dart';

businessColleagueCardItemEntityFromJson(
    BusinessColleagueCardItemEntity data, Map<String, dynamic> json) {
  if (json['result'] != null) {
    data.result = json['result'];
  }
  if (json['resultCode'] != null) {
    data.resultCode = json['resultCode'].toString();
  }
  if (json['message'] != null) {
    data.message = json['message'].toString();
  }
  if (json['data'] != null) {
    data.data = (json['data'] as List)
        .map((v) => BusinessColleagueCardItemData().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> businessColleagueCardItemEntityToJson(
    BusinessColleagueCardItemEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data?.map((v) => v.toJson())?.toList();
  return data;
}

businessColleagueCardItemDataFromJson(
    BusinessColleagueCardItemData data, Map<String, dynamic> json) {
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
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['company'] != null) {
    data.company = json['company'].toString();
  }
  if (json['companyShort'] != null) {
    data.companyShort = json['companyShort'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['merchantAddr'] != null) {
    data.merchantAddr = json['merchantAddr'].toString();
  }
  if (json['merchantBg'] != null) {
    data.merchantBg = json['merchantBg'].toString();
  }
  if (json['merchantBgUrls'] != null) {
    data.merchantBgUrls = (json['merchantBgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['merchantHeadimg'] != null) {
    data.merchantHeadimg = json['merchantHeadimg'].toString();
  }
  if (json['merchantCertified'] != null) {
    data.merchantCertified = json['merchantCertified'] is String
        ? int.tryParse(json['merchantCertified'])
        : json['merchantCertified'].toInt();
  }
  if (json['position'] != null) {
    data.position = json['position'].toString();
  }
  if (json['merchantShortName'] != null) {
    data.merchantShortName = json['merchantShortName'].toString();
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['shares'] != null) {
    data.shares = json['shares'] is String
        ? int.tryParse(json['shares'])
        : json['shares'].toInt();
  }
  if (json['merchantStatus'] != null) {
    data.merchantStatus = json['merchantStatus'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'] is String
        ? int.tryParse(json['role'])
        : json['role'].toInt();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'].toString();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? int.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toInt();
  }
  if (json['merchantUserId'] != null) {
    data.merchantUserId = json['merchantUserId'].toString();
  }
  if (json['clerkRead'] != null) {
    data.clerkRead = json['clerkRead'].toString();
  }
  if (json['recordingDuration'] != null) {
    data.recordingDuration = json['recordingDuration'] is String
        ? int.tryParse(json['recordingDuration'])
        : json['recordingDuration'].toInt();
  }
  if (json['attention'] != null) {
    data.attention = json['attention'] is String
        ? int.tryParse(json['attention'])
        : json['attention'].toInt();
  }
  if (json['memberCount'] != null) {
    data.memberCount = json['memberCount'] is String
        ? int.tryParse(json['memberCount'])
        : json['memberCount'].toInt();
  }
  if (json['applyTime'] != null) {
    data.applyTime = json['applyTime'] is String
        ? int.tryParse(json['applyTime'])
        : json['applyTime'].toInt();
  }
  if (json['branchCount'] != null) {
    data.branchCount = json['branchCount'] is String
        ? int.tryParse(json['branchCount'])
        : json['branchCount'].toInt();
  }
  if (json['merchantFunRadar'] != null) {
    data.merchantFunRadar = json['merchantFunRadar'] is String
        ? int.tryParse(json['merchantFunRadar'])
        : json['merchantFunRadar'].toInt();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  return data;
}

Map<String, dynamic> businessColleagueCardItemDataToJson(
    BusinessColleagueCardItemData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['merchantCode'] = entity.merchantCode;
  data['userId'] = entity.userId;
  data['name'] = entity.name;
  data['company'] = entity.company;
  data['companyShort'] = entity.companyShort;
  data['phone'] = entity.phone;
  data['headimg'] = entity.headimg;
  data['merchantName'] = entity.merchantName;
  data['merchantAddr'] = entity.merchantAddr;
  data['merchantBg'] = entity.merchantBg;
  data['merchantBgUrls'] = entity.merchantBgUrls;
  data['merchantHeadimg'] = entity.merchantHeadimg;
  data['merchantCertified'] = entity.merchantCertified;
  data['position'] = entity.position;
  data['merchantShortName'] = entity.merchantShortName;
  data['hot'] = entity.hot;
  data['shares'] = entity.shares;
  data['merchantStatus'] = entity.merchantStatus;
  data['role'] = entity.role;
  data['clerkId'] = entity.clerkId;
  data['userCode'] = entity.userCode;
  data['lookEachOther'] = entity.lookEachOther;
  data['merchantUserId'] = entity.merchantUserId;
  data['clerkRead'] = entity.clerkRead;
  data['recordingDuration'] = entity.recordingDuration;
  data['attention'] = entity.attention;
  data['memberCount'] = entity.memberCount;
  data['applyTime'] = entity.applyTime;
  data['branchCount'] = entity.branchCount;
  data['merchantFunRadar'] = entity.merchantFunRadar;
  data['merchantType'] = entity.merchantType;
  data['ultimate'] = entity.ultimate;
  data['channel'] = entity.channel;
  return data;
}
