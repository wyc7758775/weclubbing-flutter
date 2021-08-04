import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_info_response_entity.dart';

getMyCardInfoResponseEntityFromJson(
    GetMyCardInfoResponseEntity data, Map<String, dynamic> json) {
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
    data.data = GetMyCardInfoResponseData().fromJson(json['data']);
  }
  return data;
}

Map<String, dynamic> getMyCardInfoResponseEntityToJson(
    GetMyCardInfoResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data.toJson();
  return data;
}

getMyCardInfoResponseDataFromJson(
    GetMyCardInfoResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'];
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'];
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
    data.userId = json['userId'];
  }
  if (json['name'] != null) {
    data.name = json['name'];
  }
  if (json['company'] != null) {
    data.company = json['company'];
  }
  if (json['companyShort'] != null) {
    data.companyShort = json['companyShort'];
  }
  if (json['phone'] != null) {
    data.phone = json['phone'];
  }
  if (json['email'] != null) {
    data.email = json['email'];
  }
  if (json['addr'] != null) {
    data.addr = json['addr'];
  }
  if (json['sex'] != null) {
    data.sex = json['sex'];
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'];
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'];
  }
  if (json['merchantAddr'] != null) {
    data.merchantAddr = json['merchantAddr'];
  }
  if (json['merchantBg'] != null) {
    data.merchantBg = json['merchantBg'];
  }
  if (json['merchantBgUrls'] != null) {
    data.merchantBgUrls = json['merchantBgUrls'];
  }
  if (json['merchantHeadimg'] != null) {
    data.merchantHeadimg = json['merchantHeadimg'];
  }
  if (json['merchantCertified'] != null) {
    data.merchantCertified = json['merchantCertified'] is String
        ? int.tryParse(json['merchantCertified'])
        : json['merchantCertified'].toInt();
  }
  if (json['position'] != null) {
    data.position = json['position'];
  }
  if (json['qq'] != null) {
    data.qq = json['qq'];
  }
  if (json['wx'] != null) {
    data.wx = json['wx'];
  }
  if (json['merchantShortName'] != null) {
    data.merchantShortName = json['merchantShortName'];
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
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'];
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'];
  }
  if (json['merchantStatus'] != null) {
    data.merchantStatus = json['merchantStatus'];
  }
  if (json['role'] != null) {
    data.role = json['role'] is String
        ? int.tryParse(json['role'])
        : json['role'].toInt();
  }
  if (json['parentUserId'] != null) {
    data.parentUserId = json['parentUserId'];
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'];
  }
  if (json['cityId'] != null) {
    data.cityId = json['cityId'];
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'];
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? int.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toInt();
  }
  if (json['merchantUserId'] != null) {
    data.merchantUserId = json['merchantUserId'];
  }
  if (json['parentName'] != null) {
    data.parentName = json['parentName'];
  }
  if (json['clerkRead'] != null) {
    data.clerkRead = json['clerkRead'];
  }
  if (json['videoUrl'] != null) {
    data.videoUrl = json['videoUrl'];
  }
  if (json['voiceUrl'] != null) {
    data.voiceUrl = json['voiceUrl'];
  }
  if (json['albumUrl'] != null) {
    data.albumUrl = json['albumUrl'];
  }
  if (json['albumUrlList'] != null) {
    data.albumUrlList = json['albumUrlList'];
  }
  if (json['signature'] != null) {
    data.signature = json['signature'];
  }
  if (json['styleId'] != null) {
    data.styleId = json['styleId'];
  }
  if (json['styleType'] != null) {
    data.styleType = json['styleType'];
  }
  if (json['pendantUrl'] != null) {
    data.pendantUrl = json['pendantUrl'];
  }
  if (json['bgskinUrl'] != null) {
    data.bgskinUrl = json['bgskinUrl'];
  }
  if (json['clerkskinUrl'] != null) {
    data.clerkskinUrl = json['clerkskinUrl'];
  }
  if (json['boxUrl'] != null) {
    data.boxUrl = json['boxUrl'];
  }
  if (json['imgUrl'] != null) {
    data.imgUrl = json['imgUrl'];
  }
  if (json['bgmUrl'] != null) {
    data.bgmUrl = json['bgmUrl'];
  }
  if (json['videoDesc'] != null) {
    data.videoDesc = json['videoDesc'];
  }
  if (json['live'] != null) {
    data.live = json['live'];
  }
  if (json['liveId'] != null) {
    data.liveId = json['liveId'];
  }
  if (json['isPrivate'] != null) {
    data.isPrivate = json['isPrivate'];
  }
  if (json['password'] != null) {
    data.password = json['password'];
  }
  if (json['groupId'] != null) {
    data.groupId = json['groupId'];
  }
  if (json['merchantHidden'] != null) {
    data.merchantHidden = json['merchantHidden'];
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
  if (json['optLimits'] != null) {
    data.optLimits = json['optLimits'];
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'];
  }
  if (json['attachId'] != null) {
    data.attachId = json['attachId'];
  }
  if (json['departName'] != null) {
    data.departName = json['departName'];
  }
  if (json['departId'] != null) {
    data.departId = json['departId'];
  }
  if (json['workState'] != null) {
    data.workState = json['workState'];
  }
  if (json['applyTime'] != null) {
    data.applyTime = json['applyTime'];
  }
  if (json['entryTime'] != null) {
    data.entryTime = json['entryTime'];
  }
  if (json['branchCount'] != null) {
    data.branchCount = json['branchCount'] is String
        ? int.tryParse(json['branchCount'])
        : json['branchCount'].toInt();
  }
  if (json['mainMerchantCode'] != null) {
    data.mainMerchantCode = json['mainMerchantCode'];
  }
  if (json['oldDeptkey'] != null) {
    data.oldDeptkey = json['oldDeptkey'];
  }
  if (json['oldDeptValue'] != null) {
    data.oldDeptValue = json['oldDeptValue'];
  }
  if (json['oldWorkStateKey'] != null) {
    data.oldWorkStateKey = json['oldWorkStateKey'];
  }
  if (json['oldWorkStateValue'] != null) {
    data.oldWorkStateValue = json['oldWorkStateValue'];
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'];
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['groupList'] != null) {
    data.groupList = json['groupList'];
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  return data;
}

Map<String, dynamic> getMyCardInfoResponseDataToJson(
    GetMyCardInfoResponseData entity) {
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
  data['email'] = entity.email;
  data['addr'] = entity.addr;
  data['sex'] = entity.sex;
  data['headimg'] = entity.headimg;
  data['merchantName'] = entity.merchantName;
  data['merchantAddr'] = entity.merchantAddr;
  data['merchantBg'] = entity.merchantBg;
  data['merchantBgUrls'] = entity.merchantBgUrls;
  data['merchantHeadimg'] = entity.merchantHeadimg;
  data['merchantCertified'] = entity.merchantCertified;
  data['position'] = entity.position;
  data['qq'] = entity.qq;
  data['wx'] = entity.wx;
  data['merchantShortName'] = entity.merchantShortName;
  data['hot'] = entity.hot;
  data['shares'] = entity.shares;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['merchantStatus'] = entity.merchantStatus;
  data['role'] = entity.role;
  data['parentUserId'] = entity.parentUserId;
  data['clerkId'] = entity.clerkId;
  data['cityId'] = entity.cityId;
  data['userCode'] = entity.userCode;
  data['lookEachOther'] = entity.lookEachOther;
  data['merchantUserId'] = entity.merchantUserId;
  data['parentName'] = entity.parentName;
  data['clerkRead'] = entity.clerkRead;
  data['videoUrl'] = entity.videoUrl;
  data['voiceUrl'] = entity.voiceUrl;
  data['albumUrl'] = entity.albumUrl;
  data['albumUrlList'] = entity.albumUrlList;
  data['signature'] = entity.signature;
  data['styleId'] = entity.styleId;
  data['styleType'] = entity.styleType;
  data['pendantUrl'] = entity.pendantUrl;
  data['bgskinUrl'] = entity.bgskinUrl;
  data['clerkskinUrl'] = entity.clerkskinUrl;
  data['boxUrl'] = entity.boxUrl;
  data['imgUrl'] = entity.imgUrl;
  data['bgmUrl'] = entity.bgmUrl;
  data['videoDesc'] = entity.videoDesc;
  data['live'] = entity.live;
  data['liveId'] = entity.liveId;
  data['isPrivate'] = entity.isPrivate;
  data['password'] = entity.password;
  data['groupId'] = entity.groupId;
  data['merchantHidden'] = entity.merchantHidden;
  data['attention'] = entity.attention;
  data['memberCount'] = entity.memberCount;
  data['optLimits'] = entity.optLimits;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['attachId'] = entity.attachId;
  data['departName'] = entity.departName;
  data['departId'] = entity.departId;
  data['workState'] = entity.workState;
  data['applyTime'] = entity.applyTime;
  data['entryTime'] = entity.entryTime;
  data['branchCount'] = entity.branchCount;
  data['mainMerchantCode'] = entity.mainMerchantCode;
  data['oldDeptkey'] = entity.oldDeptkey;
  data['oldDeptValue'] = entity.oldDeptValue;
  data['oldWorkStateKey'] = entity.oldWorkStateKey;
  data['oldWorkStateValue'] = entity.oldWorkStateValue;
  data['merchantType'] = entity.merchantType;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['groupList'] = entity.groupList;
  data['ultimate'] = entity.ultimate;
  data['channel'] = entity.channel;
  return data;
}
