import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';

cardDetailsResponseEntityFromJson(
    CardDetailsResponseEntity data, Map<String, dynamic> json) {
  if (json['cardDetails'] != null) {
    data.cardDetails = CardInfoResponseData().fromJson(json['cardDetails']);
  }
  if (json['browseRecord'] != null) {
    data.browseRecord = (json['browseRecord'] as List)
        .map((v) => GetBrowseByClerkIdResponseData().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> cardDetailsResponseEntityToJson(
    CardDetailsResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['cardDetails'] = entity.cardDetails?.toJson();
  data['browseRecord'] = entity.browseRecord?.map((v) => v.toJson())?.toList();
  return data;
}

cardInfoResponseDataFromJson(
    CardInfoResponseData data, Map<String, dynamic> json) {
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
  if (json['email'] != null) {
    data.email = json['email'].toString();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'].toString();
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
  if (json['qq'] != null) {
    data.qq = json['qq'].toString();
  }
  if (json['wx'] != null) {
    data.wx = json['wx'].toString();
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
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['merchantStatus'] != null) {
    data.merchantStatus = json['merchantStatus'].toString();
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
    data.clerkId = json['clerkId'].toString();
  }
  if (json['cityId'] != null) {
    data.cityId = json['cityId'];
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
  if (json['parentName'] != null) {
    data.parentName = json['parentName'];
  }
  if (json['clerkRead'] != null) {
    data.clerkRead = json['clerkRead'];
  }
  if (json['videoUrl'] != null) {
    data.videoUrl = json['videoUrl'].toString();
  }
  if (json['voiceUrl'] != null) {
    data.voiceUrl = json['voiceUrl'].toString();
  }
  if (json['albumUrl'] != null) {
    data.albumUrl = json['albumUrl'].toString();
  }
  if (json['albumUrlList'] != null) {
    data.albumUrlList = (json['albumUrlList'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['signature'] != null) {
    data.signature = json['signature'].toString();
  }
  if (json['styleId'] != null) {
    data.styleId = json['styleId'].toString();
  }
  if (json['styleType'] != null) {
    data.styleType = json['styleType'].toString();
  }
  if (json['pendantUrl'] != null) {
    data.pendantUrl = json['pendantUrl'].toString();
  }
  if (json['bgskinUrl'] != null) {
    data.bgskinUrl = json['bgskinUrl'].toString();
  }
  if (json['clerkskinUrl'] != null) {
    data.clerkskinUrl = json['clerkskinUrl'].toString();
  }
  if (json['boxUrl'] != null) {
    data.boxUrl = json['boxUrl'].toString();
  }
  if (json['imgUrl'] != null) {
    data.imgUrl = json['imgUrl'].toString();
  }
  if (json['bgmUrl'] != null) {
    data.bgmUrl = json['bgmUrl'].toString();
  }
  if (json['videoDesc'] != null) {
    data.videoDesc = json['videoDesc'].toString();
  }
  if (json['live'] != null) {
    data.live = json['live'].toString();
  }
  if (json['liveId'] != null) {
    data.liveId = json['liveId'].toString();
  }
  if (json['isPrivate'] != null) {
    data.isPrivate = json['isPrivate'].toString();
  }
  if (json['password'] != null) {
    data.password = json['password'];
  }
  if (json['groupId'] != null) {
    data.groupId = json['groupId'].toString();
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
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['attachId'] != null) {
    data.attachId = json['attachId'].toString();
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
    data.applyTime = json['applyTime'] is String
        ? int.tryParse(json['applyTime'])
        : json['applyTime'].toInt();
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
    data.mainMerchantCode = json['mainMerchantCode'].toString();
  }
  if (json['clerkSourceType'] != null) {
    data.clerkSourceType = json['clerkSourceType'].toString();
  }
  if (json['voiceLength'] != null) {
    data.voiceLength = json['voiceLength'].toString();
  }
  if (json['blessing'] != null) {
    data.blessing = json['blessing'].toString();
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
    data.merchantType = json['merchantType'].toString();
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['groupList'] != null) {
    data.groupList = (json['groupList'] as List)
        .map((v) => GetOtherCardInfoResponseDataGroupList().fromJson(v))
        .toList();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  return data;
}

Map<String, dynamic> cardInfoResponseDataToJson(CardInfoResponseData entity) {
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
  data['clerkSourceType'] = entity.clerkSourceType;
  data['voiceLength'] = entity.voiceLength;
  data['blessing'] = entity.blessing;
  data['oldDeptkey'] = entity.oldDeptkey;
  data['oldDeptValue'] = entity.oldDeptValue;
  data['oldWorkStateKey'] = entity.oldWorkStateKey;
  data['oldWorkStateValue'] = entity.oldWorkStateValue;
  data['merchantType'] = entity.merchantType;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['groupList'] = entity.groupList?.map((v) => v.toJson())?.toList();
  data['ultimate'] = entity.ultimate;
  data['channel'] = entity.channel;
  return data;
}

getOtherCardInfoResponseDataGroupListFromJson(
    GetOtherCardInfoResponseDataGroupList data, Map<String, dynamic> json) {
  if (json['groupId'] != null) {
    data.groupId = json['groupId'].toString();
  }
  if (json['groupName'] != null) {
    data.groupName = json['groupName'].toString();
  }
  return data;
}

Map<String, dynamic> getOtherCardInfoResponseDataGroupListToJson(
    GetOtherCardInfoResponseDataGroupList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['groupId'] = entity.groupId;
  data['groupName'] = entity.groupName;
  return data;
}

getBrowseByClerkIdResponseDataFromJson(
    GetBrowseByClerkIdResponseData data, Map<String, dynamic> json) {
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
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'] is String
        ? int.tryParse(json['clerkId'])
        : json['clerkId'].toInt();
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['clerk'] != null) {
    data.clerk = json['clerk'];
  }
  if (json['follow'] != null) {
    data.follow = json['follow'];
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  return data;
}

Map<String, dynamic> getBrowseByClerkIdResponseDataToJson(
    GetBrowseByClerkIdResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['userId'] = entity.userId;
  data['merchantCode'] = entity.merchantCode;
  data['clerkId'] = entity.clerkId;
  data['type'] = entity.type;
  data['clerk'] = entity.clerk;
  data['follow'] = entity.follow;
  data['headimg'] = entity.headimg;
  return data;
}
