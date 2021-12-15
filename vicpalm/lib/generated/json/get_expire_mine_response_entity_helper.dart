import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_expire_mine_response_entity.dart';

getExpireMineResponseDataFromJson(
    GetExpireMineResponseData data, Map<String, dynamic> json) {
  if (json['orderKey'] != null) {
    data.orderKey = json['orderKey'];
  }
  if (json['orderSort'] != null) {
    data.orderSort = json['orderSort'];
  }
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['filterKey'] != null) {
    data.filterKey = json['filterKey'];
  }
  if (json['filter'] != null) {
    data.filter = json['filter'];
  }
  if (json['extend'] != null) {
    data.extend = json['extend'];
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => GetExpireMineResponseDataList().fromJson(v))
        .toList();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> getExpireMineResponseDataToJson(
    GetExpireMineResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['orderSort'] = entity.orderSort;
  data['condition'] = entity.condition;
  data['filterKey'] = entity.filterKey;
  data['filter'] = entity.filter;
  data['extend'] = entity.extend;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['jumpEnable'] = entity.jumpEnable;
  data['searchValue'] = entity.searchValue;
  return data;
}

getExpireMineResponseDataListFromJson(
    GetExpireMineResponseDataList data, Map<String, dynamic> json) {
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['checkInType'] != null) {
    data.checkInType = json['checkInType'].toString();
  }
  if (json['checkInFee'] != null) {
    data.checkInFee = json['checkInFee'] is String
        ? int.tryParse(json['checkInFee'])
        : json['checkInFee'].toInt();
  }
  if (json['checkInST'] != null) {
    data.checkInST = json['checkInST'] is String
        ? int.tryParse(json['checkInST'])
        : json['checkInST'].toInt();
  }
  if (json['checkInET'] != null) {
    data.checkInET = json['checkInET'] is String
        ? int.tryParse(json['checkInET'])
        : json['checkInET'].toInt();
  }
  if (json['channelType'] != null) {
    data.channelType = json['channelType'];
  }
  if (json['reason'] != null) {
    data.reason = json['reason'];
  }
  if (json['reasonUrl'] != null) {
    data.reasonUrl = json['reasonUrl'];
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['merchantTypeAuditTime'] != null) {
    data.merchantTypeAuditTime = json['merchantTypeAuditTime'];
  }
  if (json['promoterId'] != null) {
    data.promoterId = json['promoterId'].toString();
  }
  if (json['promoterCT'] != null) {
    data.promoterCT = json['promoterCT'] is String
        ? int.tryParse(json['promoterCT'])
        : json['promoterCT'].toInt();
  }
  if (json['merchantCity'] != null) {
    data.merchantCity = json['merchantCity'];
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince = json['merchantProvince'];
  }
  if (json['merchantArea'] != null) {
    data.merchantArea = json['merchantArea'];
  }
  if (json['merchantCityId'] != null) {
    data.merchantCityId = json['merchantCityId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['hiddenPhone'] != null) {
    data.hiddenPhone = json['hiddenPhone'] is String
        ? int.tryParse(json['hiddenPhone'])
        : json['hiddenPhone'].toInt();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['bg'] != null) {
    data.bg = json['bg'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = (json['bgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['openingTime'] != null) {
    data.openingTime = json['openingTime'];
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['intro'] != null) {
    data.intro = json['intro'];
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['userNickname'] != null) {
    data.userNickname = json['userNickname'].toString();
  }
  if (json['userPhone'] != null) {
    data.userPhone = json['userPhone'].toString();
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'];
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
  }
  if (json['hotRankProvince'] != null) {
    data.hotRankProvince = json['hotRankProvince'] is String
        ? int.tryParse(json['hotRankProvince'])
        : json['hotRankProvince'].toInt();
  }
  if (json['hotRankCountry'] != null) {
    data.hotRankCountry = json['hotRankCountry'] is String
        ? int.tryParse(json['hotRankCountry'])
        : json['hotRankCountry'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['tagNameBig'] != null) {
    data.tagNameBig = json['tagNameBig'].toString();
  }
  if (json['tagRankLocal'] != null) {
    data.tagRankLocal = json['tagRankLocal'] is String
        ? int.tryParse(json['tagRankLocal'])
        : json['tagRankLocal'].toInt();
  }
  if (json['tagRankProvince'] != null) {
    data.tagRankProvince = json['tagRankProvince'] is String
        ? int.tryParse(json['tagRankProvince'])
        : json['tagRankProvince'].toInt();
  }
  if (json['tagRankCountry'] != null) {
    data.tagRankCountry = json['tagRankCountry'] is String
        ? int.tryParse(json['tagRankCountry'])
        : json['tagRankCountry'].toInt();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? int.tryParse(json['distance'])
        : json['distance'].toInt();
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? int.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toInt();
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? int.tryParse(json['isFavorites'])
        : json['isFavorites'].toInt();
  }
  if (json['favoritesUserId'] != null) {
    data.favoritesUserId = json['favoritesUserId'];
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['incharge'] != null) {
    data.incharge = json['incharge'];
  }
  if (json['inchargePhone'] != null) {
    data.inchargePhone = json['inchargePhone'];
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['docs'] != null) {
    data.docs = json['docs'];
  }
  if (json['albumBg'] != null) {
    data.albumBg = json['albumBg'];
  }
  if (json['certified'] != null) {
    data.certified = json['certified'] is String
        ? int.tryParse(json['certified'])
        : json['certified'].toInt();
  }
  if (json['template'] != null) {
    data.template = json['template'];
  }
  if (json['templates'] != null) {
    data.templates = json['templates'];
  }
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? int.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toInt();
  }
  if (json['trial'] != null) {
    data.trial = json['trial'] is String
        ? int.tryParse(json['trial'])
        : json['trial'].toInt();
  }
  if (json['trialET'] != null) {
    data.trialET = json['trialET'];
  }
  if (json['trialMerchant'] != null) {
    data.trialMerchant = json['trialMerchant'] is String
        ? int.tryParse(json['trialMerchant'])
        : json['trialMerchant'].toInt();
  }
  if (json['trialChannel'] != null) {
    data.trialChannel = json['trialChannel'] is String
        ? int.tryParse(json['trialChannel'])
        : json['trialChannel'].toInt();
  }
  if (json['trialUltimate'] != null) {
    data.trialUltimate = json['trialUltimate'] is String
        ? int.tryParse(json['trialUltimate'])
        : json['trialUltimate'].toInt();
  }
  if (json['trialDemotionMerchant'] != null) {
    data.trialDemotionMerchant = json['trialDemotionMerchant'] is String
        ? int.tryParse(json['trialDemotionMerchant'])
        : json['trialDemotionMerchant'].toInt();
  }
  if (json['trialDemotionChannel'] != null) {
    data.trialDemotionChannel = json['trialDemotionChannel'] is String
        ? int.tryParse(json['trialDemotionChannel'])
        : json['trialDemotionChannel'].toInt();
  }
  if (json['isLive'] != null) {
    data.isLive = json['isLive'];
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'];
  }
  if (json['liveDesc'] != null) {
    data.liveDesc = json['liveDesc'].toString();
  }
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? int.tryParse(json['cardNum'])
        : json['cardNum'].toInt();
  }
  if (json['amapGeo'] != null) {
    data.amapGeo = json['amapGeo'];
  }
  if (json['eventNews'] != null) {
    data.eventNews = json['eventNews'];
  }
  if (json['vr'] != null) {
    data.vr = json['vr'];
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'];
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['merchantCityName'] != null) {
    data.merchantCityName = json['merchantCityName'].toString();
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'].toString();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'].toString();
  }
  if (json['agentUserNickname'] != null) {
    data.agentUserNickname = json['agentUserNickname'].toString();
  }
  if (json['agentUserPhone'] != null) {
    data.agentUserPhone = json['agentUserPhone'];
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['promoterName'] != null) {
    data.promoterName = json['promoterName'].toString();
  }
  if (json['promoterNickname'] != null) {
    data.promoterNickname = json['promoterNickname'].toString();
  }
  if (json['promoterPhone'] != null) {
    data.promoterPhone = json['promoterPhone'].toString();
  }
  if (json['headimgAudit'] != null) {
    data.headimgAudit = json['headimgAudit'] is String
        ? int.tryParse(json['headimgAudit'])
        : json['headimgAudit'].toInt();
  }
  if (json['bgAudit'] != null) {
    data.bgAudit = json['bgAudit'] is String
        ? int.tryParse(json['bgAudit'])
        : json['bgAudit'].toInt();
  }
  if (json['nameAudit'] != null) {
    data.nameAudit = json['nameAudit'] is String
        ? int.tryParse(json['nameAudit'])
        : json['nameAudit'].toInt();
  }
  if (json['shortNameAudit'] != null) {
    data.shortNameAudit = json['shortNameAudit'] is String
        ? int.tryParse(json['shortNameAudit'])
        : json['shortNameAudit'].toInt();
  }
  if (json['tagCodeAudit'] != null) {
    data.tagCodeAudit = json['tagCodeAudit'] is String
        ? int.tryParse(json['tagCodeAudit'])
        : json['tagCodeAudit'].toInt();
  }
  if (json['addrAudit'] != null) {
    data.addrAudit = json['addrAudit'] is String
        ? int.tryParse(json['addrAudit'])
        : json['addrAudit'].toInt();
  }
  if (json['inchargeAudit'] != null) {
    data.inchargeAudit = json['inchargeAudit'] is String
        ? int.tryParse(json['inchargeAudit'])
        : json['inchargeAudit'].toInt();
  }
  if (json['inchargePhoneAudit'] != null) {
    data.inchargePhoneAudit = json['inchargePhoneAudit'] is String
        ? int.tryParse(json['inchargePhoneAudit'])
        : json['inchargePhoneAudit'].toInt();
  }
  if (json['docsAudit'] != null) {
    data.docsAudit = json['docsAudit'] is String
        ? int.tryParse(json['docsAudit'])
        : json['docsAudit'].toInt();
  }
  if (json['tags'] != null) {
    data.tags = json['tags'];
  }
  if (json['phoneAudit'] != null) {
    data.phoneAudit = json['phoneAudit'] is String
        ? int.tryParse(json['phoneAudit'])
        : json['phoneAudit'].toInt();
  }
  if (json['labelPay'] != null) {
    data.labelPay = json['labelPay'].toString();
  }
  if (json['timeNature'] != null) {
    data.timeNature = json['timeNature'];
  }
  if (json['timeUpgrade'] != null) {
    data.timeUpgrade = json['timeUpgrade'];
  }
  if (json['statusAudit'] != null) {
    data.statusAudit = json['statusAudit'] is String
        ? int.tryParse(json['statusAudit'])
        : json['statusAudit'].toInt();
  }
  if (json['channelAudit'] != null) {
    data.channelAudit = json['channelAudit'] is String
        ? int.tryParse(json['channelAudit'])
        : json['channelAudit'].toInt();
  }
  if (json['ultimateAudit'] != null) {
    data.ultimateAudit = json['ultimateAudit'] is String
        ? int.tryParse(json['ultimateAudit'])
        : json['ultimateAudit'].toInt();
  }
  if (json['funcServiceNames'] != null) {
    data.funcServiceNames = json['funcServiceNames'].toString();
  }
  if (json['mainStoreCode'] != null) {
    data.mainStoreCode = json['mainStoreCode'];
  }
  if (json['mainStoreName'] != null) {
    data.mainStoreName = json['mainStoreName'];
  }
  if (json['newAuthorizationUserId'] != null) {
    data.newAuthorizationUserId = json['newAuthorizationUserId'];
  }
  if (json['perUserName'] != null) {
    data.perUserName = json['perUserName'];
  }
  if (json['promoterNameWithNickname'] != null) {
    data.promoterNameWithNickname = json['promoterNameWithNickname'].toString();
  }
  if (json['promoterNameWithPhone'] != null) {
    data.promoterNameWithPhone = json['promoterNameWithPhone'].toString();
  }
  if (json['promoterNameWithNicknameWithPhone'] != null) {
    data.promoterNameWithNicknameWithPhone =
        json['promoterNameWithNicknameWithPhone'].toString();
  }
  if (json['auditStatus'] != null) {
    data.auditStatus = json['auditStatus'] is String
        ? int.tryParse(json['auditStatus'])
        : json['auditStatus'].toInt();
  }
  if (json['userNameWithPhone'] != null) {
    data.userNameWithPhone = json['userNameWithPhone'].toString();
  }
  if (json['userNameWithNicknameWithPhone'] != null) {
    data.userNameWithNicknameWithPhone =
        json['userNameWithNicknameWithPhone'].toString();
  }
  if (json['userNameWithNickname'] != null) {
    data.userNameWithNickname = json['userNameWithNickname'].toString();
  }
  if (json['agentUserNameWithNickname'] != null) {
    data.agentUserNameWithNickname =
        json['agentUserNameWithNickname'].toString();
  }
  if (json['agentUserNameWithPhone'] != null) {
    data.agentUserNameWithPhone = json['agentUserNameWithPhone'].toString();
  }
  if (json['agentUserNameWithNicknameWithPhone'] != null) {
    data.agentUserNameWithNicknameWithPhone =
        json['agentUserNameWithNicknameWithPhone'].toString();
  }
  if (json['hiddenPhoneSrc'] != null) {
    data.hiddenPhoneSrc = json['hiddenPhoneSrc'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['natureName'] != null) {
    data.natureName = json['natureName'].toString();
  }
  if (json['channelET'] != null) {
    data.channelET = json['channelET'] is String
        ? int.tryParse(json['channelET'])
        : json['channelET'].toInt();
  }
  if (json['ultimateET'] != null) {
    data.ultimateET = json['ultimateET'] is String
        ? int.tryParse(json['ultimateET'])
        : json['ultimateET'].toInt();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? int.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  return data;
}

Map<String, dynamic> getExpireMineResponseDataListToJson(
    GetExpireMineResponseDataList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['userId'] = entity.userId;
  data['checkInType'] = entity.checkInType;
  data['checkInFee'] = entity.checkInFee;
  data['checkInST'] = entity.checkInST;
  data['checkInET'] = entity.checkInET;
  data['channelType'] = entity.channelType;
  data['reason'] = entity.reason;
  data['reasonUrl'] = entity.reasonUrl;
  data['merchantType'] = entity.merchantType;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['merchantTypeAuditTime'] = entity.merchantTypeAuditTime;
  data['promoterId'] = entity.promoterId;
  data['promoterCT'] = entity.promoterCT;
  data['merchantCity'] = entity.merchantCity;
  data['merchantProvince'] = entity.merchantProvince;
  data['merchantArea'] = entity.merchantArea;
  data['merchantCityId'] = entity.merchantCityId;
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['phone'] = entity.phone;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['addr'] = entity.addr;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['openingTime'] = entity.openingTime;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['intro'] = entity.intro;
  data['userName'] = entity.userName;
  data['userNickname'] = entity.userNickname;
  data['userPhone'] = entity.userPhone;
  data['hot'] = entity.hot;
  data['userHeadimg'] = entity.userHeadimg;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['tagNameBig'] = entity.tagNameBig;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['hidden'] = entity.hidden;
  data['distance'] = entity.distance;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['lookEachOther'] = entity.lookEachOther;
  data['isFavorites'] = entity.isFavorites;
  data['favoritesUserId'] = entity.favoritesUserId;
  data['nature'] = entity.nature;
  data['incharge'] = entity.incharge;
  data['inchargePhone'] = entity.inchargePhone;
  data['headimg'] = entity.headimg;
  data['docs'] = entity.docs;
  data['albumBg'] = entity.albumBg;
  data['certified'] = entity.certified;
  data['template'] = entity.template;
  data['templates'] = entity.templates;
  data['offlinePayment'] = entity.offlinePayment;
  data['trial'] = entity.trial;
  data['trialET'] = entity.trialET;
  data['trialMerchant'] = entity.trialMerchant;
  data['trialChannel'] = entity.trialChannel;
  data['trialUltimate'] = entity.trialUltimate;
  data['trialDemotionMerchant'] = entity.trialDemotionMerchant;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['isLive'] = entity.isLive;
  data['recordingUrl'] = entity.recordingUrl;
  data['liveDesc'] = entity.liveDesc;
  data['cardNum'] = entity.cardNum;
  data['amapGeo'] = entity.amapGeo;
  data['eventNews'] = entity.eventNews;
  data['vr'] = entity.vr;
  data['userCode'] = entity.userCode;
  data['official'] = entity.official;
  data['merchantCityName'] = entity.merchantCityName;
  data['agentUserId'] = entity.agentUserId;
  data['agentUserName'] = entity.agentUserName;
  data['agentUserNickname'] = entity.agentUserNickname;
  data['agentUserPhone'] = entity.agentUserPhone;
  data['promoterCode'] = entity.promoterCode;
  data['promoterName'] = entity.promoterName;
  data['promoterNickname'] = entity.promoterNickname;
  data['promoterPhone'] = entity.promoterPhone;
  data['headimgAudit'] = entity.headimgAudit;
  data['bgAudit'] = entity.bgAudit;
  data['nameAudit'] = entity.nameAudit;
  data['shortNameAudit'] = entity.shortNameAudit;
  data['tagCodeAudit'] = entity.tagCodeAudit;
  data['addrAudit'] = entity.addrAudit;
  data['inchargeAudit'] = entity.inchargeAudit;
  data['inchargePhoneAudit'] = entity.inchargePhoneAudit;
  data['docsAudit'] = entity.docsAudit;
  data['tags'] = entity.tags;
  data['phoneAudit'] = entity.phoneAudit;
  data['labelPay'] = entity.labelPay;
  data['timeNature'] = entity.timeNature;
  data['timeUpgrade'] = entity.timeUpgrade;
  data['statusAudit'] = entity.statusAudit;
  data['channelAudit'] = entity.channelAudit;
  data['ultimateAudit'] = entity.ultimateAudit;
  data['funcServiceNames'] = entity.funcServiceNames;
  data['mainStoreCode'] = entity.mainStoreCode;
  data['mainStoreName'] = entity.mainStoreName;
  data['newAuthorizationUserId'] = entity.newAuthorizationUserId;
  data['perUserName'] = entity.perUserName;
  data['promoterNameWithNickname'] = entity.promoterNameWithNickname;
  data['promoterNameWithPhone'] = entity.promoterNameWithPhone;
  data['promoterNameWithNicknameWithPhone'] =
      entity.promoterNameWithNicknameWithPhone;
  data['auditStatus'] = entity.auditStatus;
  data['userNameWithPhone'] = entity.userNameWithPhone;
  data['userNameWithNicknameWithPhone'] = entity.userNameWithNicknameWithPhone;
  data['userNameWithNickname'] = entity.userNameWithNickname;
  data['agentUserNameWithNickname'] = entity.agentUserNameWithNickname;
  data['agentUserNameWithPhone'] = entity.agentUserNameWithPhone;
  data['agentUserNameWithNicknameWithPhone'] =
      entity.agentUserNameWithNicknameWithPhone;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['statusName'] = entity.statusName;
  data['natureName'] = entity.natureName;
  data['channelET'] = entity.channelET;
  data['ultimateET'] = entity.ultimateET;
  data['ultimate'] = entity.ultimate;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['channel'] = entity.channel;
  return data;
}
