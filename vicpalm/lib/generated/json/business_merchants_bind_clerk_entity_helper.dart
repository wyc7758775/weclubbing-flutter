import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_merchants_bind_clerk_entity.dart';

businessMerchantsBindClerkEntityFromJson(
    BusinessMerchantsBindClerkEntity data, Map<String, dynamic> json) {
  if (json['orderKey'] != null) {
    data.orderKey = json['orderKey'];
  }
  if (json['orderSort'] != null) {
    data.orderSort = json['orderSort'];
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => BusinessMerchantsBindClerkList().fromJson(v))
        .toList();
  }
  if (json['extend'] != null) {
    data.extend = json['extend'];
  }
  if (json['filter'] != null) {
    data.filter = json['filter'];
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  return data;
}

Map<String, dynamic> businessMerchantsBindClerkEntityToJson(
    BusinessMerchantsBindClerkEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['orderSort'] = entity.orderSort;
  data['nextDisable'] = entity.nextDisable;
  data['count'] = entity.count;
  data['index'] = entity.index;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['extend'] = entity.extend;
  data['filter'] = entity.filter;
  data['jumpEnable'] = entity.jumpEnable;
  data['condition'] = entity.condition;
  data['prevDisable'] = entity.prevDisable;
  data['limit'] = entity.limit;
  data['jumpDisable'] = entity.jumpDisable;
  data['page'] = entity.page;
  data['searchValue'] = entity.searchValue;
  data['firstDisable'] = entity.firstDisable;
  data['lastDisable'] = entity.lastDisable;
  return data;
}

businessMerchantsBindClerkListFromJson(
    BusinessMerchantsBindClerkList data, Map<String, dynamic> json) {
  if (json['clerkskinUrl'] != null) {
    data.clerkskinUrl = json['clerkskinUrl'];
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'];
  }
  if (json['topProfessor'] != null) {
    data.topProfessor = json['topProfessor'];
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'];
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['bgskinUrl'] != null) {
    data.bgskinUrl = json['bgskinUrl'];
  }
  if (json['optLimits'] != null) {
    data.optLimits = json['optLimits'];
  }
  if (json['passTime'] != null) {
    data.passTime = json['passTime'];
  }
  if (json['groupId'] != null) {
    data.groupId = json['groupId'];
  }
  if (json['clerkLabel'] != null) {
    data.clerkLabel = json['clerkLabel'];
  }
  if (json['cityId'] != null) {
    data.cityId = json['cityId'];
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['styleType'] != null) {
    data.styleType = json['styleType'];
  }
  if (json['password'] != null) {
    data.password = json['password'];
  }
  if (json['styleId'] != null) {
    data.styleId = json['styleId'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'];
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['applyTime'] != null) {
    data.applyTime = json['applyTime'];
  }
  if (json['lat'] != null) {
    data.lat = json['lat'].toString();
  }
  if (json['bgmUrl'] != null) {
    data.bgmUrl = json['bgmUrl'];
  }
  if (json['departName'] != null) {
    data.departName = json['departName'];
  }
  if (json['qq'] != null) {
    data.qq = json['qq'];
  }
  if (json['albumUrlList'] != null) {
    data.albumUrlList = json['albumUrlList'];
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'].toString();
  }
  if (json['pendantUrl'] != null) {
    data.pendantUrl = json['pendantUrl'];
  }
  if (json['parentUserId'] != null) {
    data.parentUserId = json['parentUserId'].toString();
  }
  if (json['boxUrl'] != null) {
    data.boxUrl = json['boxUrl'];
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
    data.entryTime = json['entryTime'];
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['cseLevel'] != null) {
    data.cseLevel = json['cseLevel'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['merchantBg'] != null) {
    data.merchantBg = json['merchantBg'].toString();
  }
  if (json['merchantUserId'] != null) {
    data.merchantUserId = json['merchantUserId'].toString();
  }
  if (json['position'] != null) {
    data.position = json['position'].toString();
  }
  if (json['merchantHeadimg'] != null) {
    data.merchantHeadimg = json['merchantHeadimg'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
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
  if (json['merchantBgUrls'] != null) {
    data.merchantBgUrls = (json['merchantBgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'].toString();
  }
  if (json['professorMember'] != null) {
    data.professorMember = json['professorMember'];
  }
  if (json['topStar'] != null) {
    data.topStar = json['topStar'];
  }
  if (json['merchantHidden'] != null) {
    data.merchantHidden = json['merchantHidden'];
  }
  if (json['clerkSourceType'] != null) {
    data.clerkSourceType = json['clerkSourceType'];
  }
  if (json['isPrivate'] != null) {
    data.isPrivate = json['isPrivate'];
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
  if (json['videoUrl'] != null) {
    data.videoUrl = json['videoUrl'];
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
  if (json['company'] != null) {
    data.company = json['company'].toString();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['attachId'] != null) {
    data.attachId = json['attachId'];
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['live'] != null) {
    data.live = json['live'];
  }
  if (json['email'] != null) {
    data.email = json['email'];
  }
  if (json['wx'] != null) {
    data.wx = json['wx'].toString();
  }
  if (json['merchantStatus'] != null) {
    data.merchantStatus = json['merchantStatus'].toString();
  }
  if (json['clerkConfig'] != null) {
    data.clerkConfig = json['clerkConfig'];
  }
  if (json['memberCount'] != null) {
    data.memberCount = json['memberCount'] is String
        ? int.tryParse(json['memberCount'])
        : json['memberCount'].toInt();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'];
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['mainMerchantCode'] != null) {
    data.mainMerchantCode = json['mainMerchantCode'];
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
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'];
  }
  if (json['imgUrl'] != null) {
    data.imgUrl = json['imgUrl'];
  }
  if (json['companyShort'] != null) {
    data.companyShort = json['companyShort'];
  }
  if (json['starMember'] != null) {
    data.starMember = json['starMember'];
  }
  if (json['wxQR'] != null) {
    data.wxQR = json['wxQR'];
  }
  if (json['attention'] != null) {
    data.attention = json['attention'] is String
        ? int.tryParse(json['attention'])
        : json['attention'].toInt();
  }
  return data;
}

Map<String, dynamic> businessMerchantsBindClerkListToJson(
    BusinessMerchantsBindClerkList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['clerkskinUrl'] = entity.clerkskinUrl;
  data['modifiedTime'] = entity.modifiedTime;
  data['topProfessor'] = entity.topProfessor;
  data['tagCode'] = entity.tagCode;
  data['headimg'] = entity.headimg;
  data['bgskinUrl'] = entity.bgskinUrl;
  data['optLimits'] = entity.optLimits;
  data['passTime'] = entity.passTime;
  data['groupId'] = entity.groupId;
  data['clerkLabel'] = entity.clerkLabel;
  data['cityId'] = entity.cityId;
  data['merchantName'] = entity.merchantName;
  data['styleType'] = entity.styleType;
  data['password'] = entity.password;
  data['styleId'] = entity.styleId;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['applyTime'] = entity.applyTime;
  data['lat'] = entity.lat;
  data['bgmUrl'] = entity.bgmUrl;
  data['departName'] = entity.departName;
  data['qq'] = entity.qq;
  data['albumUrlList'] = entity.albumUrlList;
  data['merchantCode'] = entity.merchantCode;
  data['lng'] = entity.lng;
  data['pendantUrl'] = entity.pendantUrl;
  data['parentUserId'] = entity.parentUserId;
  data['boxUrl'] = entity.boxUrl;
  data['merchantAddr'] = entity.merchantAddr;
  data['voiceUrl'] = entity.voiceUrl;
  data['parentName'] = entity.parentName;
  data['entryTime'] = entity.entryTime;
  data['phone'] = entity.phone;
  data['cseLevel'] = entity.cseLevel;
  data['name'] = entity.name;
  data['merchantBg'] = entity.merchantBg;
  data['merchantUserId'] = entity.merchantUserId;
  data['position'] = entity.position;
  data['merchantHeadimg'] = entity.merchantHeadimg;
  data['status'] = entity.status;
  data['merchantShortName'] = entity.merchantShortName;
  data['role'] = entity.role;
  data['signature'] = entity.signature;
  data['videoDesc'] = entity.videoDesc;
  data['merchantBgUrls'] = entity.merchantBgUrls;
  data['clerkId'] = entity.clerkId;
  data['professorMember'] = entity.professorMember;
  data['topStar'] = entity.topStar;
  data['merchantHidden'] = entity.merchantHidden;
  data['clerkSourceType'] = entity.clerkSourceType;
  data['isPrivate'] = entity.isPrivate;
  data['hot'] = entity.hot;
  data['lookEachOther'] = entity.lookEachOther;
  data['userCode'] = entity.userCode;
  data['shares'] = entity.shares;
  data['albumUrl'] = entity.albumUrl;
  data['videoUrl'] = entity.videoUrl;
  data['clerkRead'] = entity.clerkRead;
  data['workState'] = entity.workState;
  data['branchCount'] = entity.branchCount;
  data['departId'] = entity.departId;
  data['company'] = entity.company;
  data['addr'] = entity.addr;
  data['attachId'] = entity.attachId;
  data['merchantType'] = entity.merchantType;
  data['live'] = entity.live;
  data['email'] = entity.email;
  data['wx'] = entity.wx;
  data['merchantStatus'] = entity.merchantStatus;
  data['clerkConfig'] = entity.clerkConfig;
  data['memberCount'] = entity.memberCount;
  data['sex'] = entity.sex;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['mainMerchantCode'] = entity.mainMerchantCode;
  data['tagName'] = entity.tagName;
  data['userId'] = entity.userId;
  data['liveId'] = entity.liveId;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['imgUrl'] = entity.imgUrl;
  data['companyShort'] = entity.companyShort;
  data['starMember'] = entity.starMember;
  data['wxQR'] = entity.wxQR;
  data['attention'] = entity.attention;
  return data;
}
