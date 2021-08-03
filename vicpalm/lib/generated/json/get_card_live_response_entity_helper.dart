import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_live_response_entity.dart';

getCardLiveResponseEntityFromJson(
    GetCardLiveResponseEntity data, Map<String, dynamic> json) {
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
        .map((v) => GetCardLiveResponseData().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> getCardLiveResponseEntityToJson(
    GetCardLiveResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data.map((v) => v.toJson()).toList();
  return data;
}

getCardLiveResponseDataFromJson(
    GetCardLiveResponseData data, Map<String, dynamic> json) {
  if (json['clerkUserId'] != null) {
    data.clerkUserId = json['clerkUserId'];
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['live'] != null) {
    data.live = json['live'].toString();
  }
  if (json['liveId'] != null) {
    data.liveId = json['liveId'].toString();
  }
  if (json['merchantHeadimg'] != null) {
    data.merchantHeadimg = json['merchantHeadimg'].toString();
  }
  if (json['merchantUserId'] != null) {
    data.merchantUserId = json['merchantUserId'].toString();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'];
  }
  if (json['clerkHeadimg'] != null) {
    data.clerkHeadimg = json['clerkHeadimg'];
  }
  if (json['isPrivate'] != null) {
    data.isPrivate = json['isPrivate'].toString();
  }
  if (json['password'] != null) {
    data.password = json['password'].toString();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'];
  }
  if (json['merchantHeadimgUrl'] != null) {
    data.merchantHeadimgUrl = (json['merchantHeadimgUrl'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['merchantCertified'] != null) {
    data.merchantCertified = json['merchantCertified'] is String
        ? int.tryParse(json['merchantCertified'])
        : json['merchantCertified'].toInt();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  return data;
}

Map<String, dynamic> getCardLiveResponseDataToJson(
    GetCardLiveResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['clerkUserId'] = entity.clerkUserId;
  data['merchantCode'] = entity.merchantCode;
  data['live'] = entity.live;
  data['liveId'] = entity.liveId;
  data['merchantHeadimg'] = entity.merchantHeadimg;
  data['merchantUserId'] = entity.merchantUserId;
  data['clerkId'] = entity.clerkId;
  data['clerkHeadimg'] = entity.clerkHeadimg;
  data['isPrivate'] = entity.isPrivate;
  data['password'] = entity.password;
  data['merchantName'] = entity.merchantName;
  data['role'] = entity.role;
  data['merchantHeadimgUrl'] = entity.merchantHeadimgUrl;
  data['merchantCertified'] = entity.merchantCertified;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['merchantType'] = entity.merchantType;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['ultimate'] = entity.ultimate;
  data['channel'] = entity.channel;
  return data;
}
