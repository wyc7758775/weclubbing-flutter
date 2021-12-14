import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/my_card_info_entity.dart';

myCardInfoDataFromJson(MyCardInfoData data, Map<String, dynamic> json) {
  if (json['clerkskinUrl'] != null) {
    data.clerkskinUrl = json['clerkskinUrl'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['bgskinUrl'] != null) {
    data.bgskinUrl = json['bgskinUrl'].toString();
  }
  if (json['optLimits'] != null) {
    data.optLimits = json['optLimits'];
  }
  if (json['groupId'] != null) {
    data.groupId = json['groupId'];
  }
  if (json['voiceLength'] != null) {
    data.voiceLength = json['voiceLength'];
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['oldDeptValue'] != null) {
    data.oldDeptValue = json['oldDeptValue'];
  }
  if (json['cityId'] != null) {
    data.cityId = json['cityId'];
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['styleType'] != null) {
    data.styleType = json['styleType'].toString();
  }
  if (json['password'] != null) {
    data.password = json['password'];
  }
  if (json['styleId'] != null) {
    data.styleId = json['styleId'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['liveBg'] != null) {
    data.liveBg = json['liveBg'];
  }
  if (json['applyTime'] != null) {
    data.applyTime = json['applyTime'] is String
        ? int.tryParse(json['applyTime'])
        : json['applyTime'].toInt();
  }
  if (json['bgmUrl'] != null) {
    data.bgmUrl = json['bgmUrl'];
  }
  if (json['merchantFunRadar'] != null) {
    data.merchantFunRadar = json['merchantFunRadar'] is String
        ? int.tryParse(json['merchantFunRadar'])
        : json['merchantFunRadar'].toInt();
  }
  if (json['departName'] != null) {
    data.departName = json['departName'];
  }
  if (json['qq'] != null) {
    data.qq = json['qq'];
  }
  if (json['oldWorkStateKey'] != null) {
    data.oldWorkStateKey = json['oldWorkStateKey'];
  }
  if (json['albumUrlList'] != null) {
    data.albumUrlList = json['albumUrlList'];
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'].toString();
  }
  if (json['parentUserId'] != null) {
    data.parentUserId = json['parentUserId'];
  }
  if (json['pendantUrl'] != null) {
    data.pendantUrl = json['pendantUrl'];
  }
  if (json['boxUrl'] != null) {
    data.boxUrl = json['boxUrl'];
  }
  if (json['groupList'] != null) {
    data.groupList =
        (json['groupList'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['params'] != null) {
    data.params = json['params'];
  }
  if (json['merchantAddr'] != null) {
    data.merchantAddr = json['merchantAddr'].toString();
  }
  if (json['voiceUrl'] != null) {
    data.voiceUrl = json['voiceUrl'];
  }
  if (json['parentName'] != null) {
    data.parentName = json['parentName'];
  }
  if (json['entryTime'] != null) {
    data.entryTime = json['entryTime'] is String
        ? int.tryParse(json['entryTime'])
        : json['entryTime'].toInt();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['merchantBg'] != null) {
    data.merchantBg = json['merchantBg'].toString();
  }
  if (json['position'] != null) {
    data.position = json['position'].toString();
  }
  if (json['merchantUserId'] != null) {
    data.merchantUserId = json['merchantUserId'].toString();
  }
  if (json['merchantHeadimg'] != null) {
    data.merchantHeadimg = json['merchantHeadimg'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['blessing'] != null) {
    data.blessing = json['blessing'];
  }
  if (json['merchantShortName'] != null) {
    data.merchantShortName = json['merchantShortName'];
  }
  if (json['role'] != null) {
    data.role = json['role'] is String
        ? int.tryParse(json['role'])
        : json['role'].toInt();
  }
  if (json['signature'] != null) {
    data.signature = json['signature'];
  }
  if (json['videoDesc'] != null) {
    data.videoDesc = json['videoDesc'];
  }
  if (json['liveTitle'] != null) {
    data.liveTitle = json['liveTitle'];
  }
  if (json['merchantBgUrls'] != null) {
    data.merchantBgUrls = (json['merchantBgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'].toString();
  }
  if (json['topStar'] != null) {
    data.topStar = json['topStar'];
  }
  if (json['merchantHidden'] != null) {
    data.merchantHidden = json['merchantHidden'].toString();
  }
  if (json['isPrivate'] != null) {
    data.isPrivate = json['isPrivate'];
  }
  if (json['clerkSourceType'] != null) {
    data.clerkSourceType = json['clerkSourceType'];
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? int.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toInt();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['shares'] != null) {
    data.shares = json['shares'] is String
        ? int.tryParse(json['shares'])
        : json['shares'].toInt();
  }
  if (json['albumUrl'] != null) {
    data.albumUrl = json['albumUrl'];
  }
  if (json['recordingDuration'] != null) {
    data.recordingDuration = json['recordingDuration'] is String
        ? int.tryParse(json['recordingDuration'])
        : json['recordingDuration'].toInt();
  }
  if (json['videoUrl'] != null) {
    data.videoUrl = json['videoUrl'];
  }
  if (json['industryType'] != null) {
    data.industryType = json['industryType'];
  }
  if (json['clerkRead'] != null) {
    data.clerkRead = json['clerkRead'];
  }
  if (json['workState'] != null) {
    data.workState = json['workState'];
  }
  if (json['branchCount'] != null) {
    data.branchCount = json['branchCount'] is String
        ? int.tryParse(json['branchCount'])
        : json['branchCount'].toInt();
  }
  if (json['departId'] != null) {
    data.departId = json['departId'];
  }
  if (json['oldWorkStateValue'] != null) {
    data.oldWorkStateValue = json['oldWorkStateValue'];
  }
  if (json['company'] != null) {
    data.company = json['company'].toString();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['attachId'] != null) {
    data.attachId = json['attachId'].toString();
  }
  if (json['oldDeptkey'] != null) {
    data.oldDeptkey = json['oldDeptkey'];
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['email'] != null) {
    data.email = json['email'];
  }
  if (json['live'] != null) {
    data.live = json['live'].toString();
  }
  if (json['merchantCertified'] != null) {
    data.merchantCertified = json['merchantCertified'] is String
        ? int.tryParse(json['merchantCertified'])
        : json['merchantCertified'].toInt();
  }
  if (json['wx'] != null) {
    data.wx = json['wx'];
  }
  if (json['merchantStatus'] != null) {
    data.merchantStatus = json['merchantStatus'].toString();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'];
  }
  if (json['memberCount'] != null) {
    data.memberCount = json['memberCount'] is String
        ? int.tryParse(json['memberCount'])
        : json['memberCount'].toInt();
  }
  if (json['mainMerchantCode'] != null) {
    data.mainMerchantCode = json['mainMerchantCode'];
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'];
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['liveId'] != null) {
    data.liveId = json['liveId'];
  }
  if (json['imgUrl'] != null) {
    data.imgUrl = json['imgUrl'];
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['companyShort'] != null) {
    data.companyShort = json['companyShort'];
  }
  if (json['attention'] != null) {
    data.attention = json['attention'] is String
        ? int.tryParse(json['attention'])
        : json['attention'].toInt();
  }
  return data;
}

Map<String, dynamic> myCardInfoDataToJson(MyCardInfoData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['clerkskinUrl'] = entity.clerkskinUrl;
  data['modifiedTime'] = entity.modifiedTime;
  data['tagCode'] = entity.tagCode;
  data['headimg'] = entity.headimg;
  data['bgskinUrl'] = entity.bgskinUrl;
  data['optLimits'] = entity.optLimits;
  data['groupId'] = entity.groupId;
  data['voiceLength'] = entity.voiceLength;
  data['channel'] = entity.channel;
  data['oldDeptValue'] = entity.oldDeptValue;
  data['cityId'] = entity.cityId;
  data['merchantName'] = entity.merchantName;
  data['styleType'] = entity.styleType;
  data['password'] = entity.password;
  data['styleId'] = entity.styleId;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['liveBg'] = entity.liveBg;
  data['applyTime'] = entity.applyTime;
  data['bgmUrl'] = entity.bgmUrl;
  data['merchantFunRadar'] = entity.merchantFunRadar;
  data['departName'] = entity.departName;
  data['qq'] = entity.qq;
  data['oldWorkStateKey'] = entity.oldWorkStateKey;
  data['albumUrlList'] = entity.albumUrlList;
  data['merchantCode'] = entity.merchantCode;
  data['ultimate'] = entity.ultimate;
  data['parentUserId'] = entity.parentUserId;
  data['pendantUrl'] = entity.pendantUrl;
  data['boxUrl'] = entity.boxUrl;
  data['groupList'] = entity.groupList;
  data['params'] = entity.params;
  data['merchantAddr'] = entity.merchantAddr;
  data['voiceUrl'] = entity.voiceUrl;
  data['parentName'] = entity.parentName;
  data['entryTime'] = entity.entryTime;
  data['phone'] = entity.phone;
  data['recordingUrl'] = entity.recordingUrl;
  data['name'] = entity.name;
  data['merchantBg'] = entity.merchantBg;
  data['position'] = entity.position;
  data['merchantUserId'] = entity.merchantUserId;
  data['merchantHeadimg'] = entity.merchantHeadimg;
  data['status'] = entity.status;
  data['blessing'] = entity.blessing;
  data['merchantShortName'] = entity.merchantShortName;
  data['role'] = entity.role;
  data['signature'] = entity.signature;
  data['videoDesc'] = entity.videoDesc;
  data['liveTitle'] = entity.liveTitle;
  data['merchantBgUrls'] = entity.merchantBgUrls;
  data['clerkId'] = entity.clerkId;
  data['topStar'] = entity.topStar;
  data['merchantHidden'] = entity.merchantHidden;
  data['isPrivate'] = entity.isPrivate;
  data['clerkSourceType'] = entity.clerkSourceType;
  data['hot'] = entity.hot;
  data['lookEachOther'] = entity.lookEachOther;
  data['userCode'] = entity.userCode;
  data['shares'] = entity.shares;
  data['albumUrl'] = entity.albumUrl;
  data['recordingDuration'] = entity.recordingDuration;
  data['videoUrl'] = entity.videoUrl;
  data['industryType'] = entity.industryType;
  data['clerkRead'] = entity.clerkRead;
  data['workState'] = entity.workState;
  data['branchCount'] = entity.branchCount;
  data['departId'] = entity.departId;
  data['oldWorkStateValue'] = entity.oldWorkStateValue;
  data['company'] = entity.company;
  data['addr'] = entity.addr;
  data['attachId'] = entity.attachId;
  data['oldDeptkey'] = entity.oldDeptkey;
  data['merchantType'] = entity.merchantType;
  data['email'] = entity.email;
  data['live'] = entity.live;
  data['merchantCertified'] = entity.merchantCertified;
  data['wx'] = entity.wx;
  data['merchantStatus'] = entity.merchantStatus;
  data['sex'] = entity.sex;
  data['memberCount'] = entity.memberCount;
  data['mainMerchantCode'] = entity.mainMerchantCode;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['tagName'] = entity.tagName;
  data['userId'] = entity.userId;
  data['liveId'] = entity.liveId;
  data['imgUrl'] = entity.imgUrl;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['companyShort'] = entity.companyShort;
  data['attention'] = entity.attention;
  return data;
}
