import 'package:com_weclubbing_vicpalm/routes/live/models/merchant_clerk.dart';

merchantClerkFromJson(MerchantClerk data, Map<String, dynamic> json) {
  if (json['merchant'] != null) {
    data.merchant = MerchantClerkMerchant().fromJson(json['merchant']);
  }
  if (json['clerk'] != null) {
    data.clerk = MerchantClerkClerk().fromJson(json['clerk']);
  }
  if (json['eventNum'] != null) {
    data.eventNum = json['eventNum'] is String
        ? double.tryParse(json['eventNum'])
        : json['eventNum'].toDouble();
  }
  return data;
}

Map<String, dynamic> merchantClerkToJson(MerchantClerk entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['merchant'] = entity.merchant?.toJson();
  data['clerk'] = entity.clerk?.toJson();
  data['eventNum'] = entity.eventNum;
  return data;
}

merchantClerkMerchantFromJson(
    MerchantClerkMerchant data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? double.tryParse(json['createdTime'])
        : json['createdTime'].toDouble();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? double.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toDouble();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? double.tryParse(json['status'])
        : json['status'].toDouble();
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
        ? double.tryParse(json['checkInFee'])
        : json['checkInFee'].toDouble();
  }
  if (json['checkInST'] != null) {
    data.checkInST = json['checkInST'] is String
        ? double.tryParse(json['checkInST'])
        : json['checkInST'].toDouble();
  }
  if (json['checkInET'] != null) {
    data.checkInET = json['checkInET'] is String
        ? double.tryParse(json['checkInET'])
        : json['checkInET'].toDouble();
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
    data.promoterCT = json['promoterCT'];
  }
  if (json['merchantCity'] != null) {
    data.merchantCity =
        MerchantClerkMerchantMerchantCity().fromJson(json['merchantCity']);
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince = MerchantClerkMerchantMerchantProvince()
        .fromJson(json['merchantProvince']);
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
        ? double.tryParse(json['hiddenPhone'])
        : json['hiddenPhone'].toDouble();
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
    data.hot = json['hot'] is String
        ? double.tryParse(json['hot'])
        : json['hot'].toDouble();
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'].toString();
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? double.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toDouble();
  }
  if (json['hotRankProvince'] != null) {
    data.hotRankProvince = json['hotRankProvince'] is String
        ? double.tryParse(json['hotRankProvince'])
        : json['hotRankProvince'].toDouble();
  }
  if (json['hotRankCountry'] != null) {
    data.hotRankCountry = json['hotRankCountry'] is String
        ? double.tryParse(json['hotRankCountry'])
        : json['hotRankCountry'].toDouble();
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
        ? double.tryParse(json['tagRankLocal'])
        : json['tagRankLocal'].toDouble();
  }
  if (json['tagRankProvince'] != null) {
    data.tagRankProvince = json['tagRankProvince'] is String
        ? double.tryParse(json['tagRankProvince'])
        : json['tagRankProvince'].toDouble();
  }
  if (json['tagRankCountry'] != null) {
    data.tagRankCountry = json['tagRankCountry'] is String
        ? double.tryParse(json['tagRankCountry'])
        : json['tagRankCountry'].toDouble();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? double.tryParse(json['hidden'])
        : json['hidden'].toDouble();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? double.tryParse(json['distance'])
        : json['distance'].toDouble();
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? double.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toDouble();
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? double.tryParse(json['isFavorites'])
        : json['isFavorites'].toDouble();
  }
  if (json['favoritesUserId'] != null) {
    data.favoritesUserId = json['favoritesUserId'];
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? double.tryParse(json['nature'])
        : json['nature'].toDouble();
  }
  if (json['incharge'] != null) {
    data.incharge = json['incharge'].toString();
  }
  if (json['inchargePhone'] != null) {
    data.inchargePhone = json['inchargePhone'].toString();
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
        ? double.tryParse(json['certified'])
        : json['certified'].toDouble();
  }
  if (json['template'] != null) {
    data.template = json['template'];
  }
  if (json['templates'] != null) {
    data.templates = json['templates'];
  }
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? double.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toDouble();
  }
  if (json['trial'] != null) {
    data.trial = json['trial'] is String
        ? double.tryParse(json['trial'])
        : json['trial'].toDouble();
  }
  if (json['trialET'] != null) {
    data.trialET = json['trialET'];
  }
  if (json['trialMerchant'] != null) {
    data.trialMerchant = json['trialMerchant'] is String
        ? double.tryParse(json['trialMerchant'])
        : json['trialMerchant'].toDouble();
  }
  if (json['trialChannel'] != null) {
    data.trialChannel = json['trialChannel'] is String
        ? double.tryParse(json['trialChannel'])
        : json['trialChannel'].toDouble();
  }
  if (json['trialUltimate'] != null) {
    data.trialUltimate = json['trialUltimate'] is String
        ? double.tryParse(json['trialUltimate'])
        : json['trialUltimate'].toDouble();
  }
  if (json['trialDemotionMerchant'] != null) {
    data.trialDemotionMerchant = json['trialDemotionMerchant'] is String
        ? double.tryParse(json['trialDemotionMerchant'])
        : json['trialDemotionMerchant'].toDouble();
  }
  if (json['trialDemotionChannel'] != null) {
    data.trialDemotionChannel = json['trialDemotionChannel'] is String
        ? double.tryParse(json['trialDemotionChannel'])
        : json['trialDemotionChannel'].toDouble();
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
        ? double.tryParse(json['cardNum'])
        : json['cardNum'].toDouble();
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
  if (json['tagTempalte'] != null) {
    data.tagTempalte = json['tagTempalte'];
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['natureName'] != null) {
    data.natureName = json['natureName'].toString();
  }
  if (json['hiddenPhoneSrc'] != null) {
    data.hiddenPhoneSrc = json['hiddenPhoneSrc'].toString();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? double.tryParse(json['official'])
        : json['official'].toDouble();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? double.tryParse(json['ultimate'])
        : json['ultimate'].toDouble();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? double.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toDouble();
  }
  if (json['channelET'] != null) {
    data.channelET = json['channelET'] is String
        ? double.tryParse(json['channelET'])
        : json['channelET'].toDouble();
  }
  if (json['ultimateET'] != null) {
    data.ultimateET = json['ultimateET'] is String
        ? double.tryParse(json['ultimateET'])
        : json['ultimateET'].toDouble();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? double.tryParse(json['channel'])
        : json['channel'].toDouble();
  }
  return data;
}

Map<String, dynamic> merchantClerkMerchantToJson(MerchantClerkMerchant entity) {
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
  data['merchantCity'] = entity.merchantCity?.toJson();
  data['merchantProvince'] = entity.merchantProvince?.toJson();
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
  data['tagTempalte'] = entity.tagTempalte;
  data['statusName'] = entity.statusName;
  data['natureName'] = entity.natureName;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['official'] = entity.official;
  data['ultimate'] = entity.ultimate;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['channelET'] = entity.channelET;
  data['ultimateET'] = entity.ultimateET;
  data['channel'] = entity.channel;
  return data;
}

merchantClerkMerchantMerchantCityFromJson(
    MerchantClerkMerchantMerchantCity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['pcode'] != null) {
    data.pcode = json['pcode'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'].toString();
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'] is String
        ? double.tryParse(json['agentUserId'])
        : json['agentUserId'].toDouble();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? double.tryParse(json['sort'])
        : json['sort'].toDouble();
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
  if (json['tid'] != null) {
    data.tid = json['tid'] is String
        ? double.tryParse(json['tid'])
        : json['tid'].toDouble();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> merchantClerkMerchantMerchantCityToJson(
    MerchantClerkMerchantMerchantCity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['pcode'] = entity.pcode;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['agentUserId'] = entity.agentUserId;
  data['agentUserName'] = entity.agentUserName;
  data['sort'] = entity.sort;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['tid'] = entity.tid;
  data['orderCode'] = entity.orderCode;
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

merchantClerkMerchantMerchantProvinceFromJson(
    MerchantClerkMerchantMerchantProvince data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['pcode'] != null) {
    data.pcode = json['pcode'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'];
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'] is String
        ? double.tryParse(json['agentUserId'])
        : json['agentUserId'].toDouble();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'];
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? double.tryParse(json['sort'])
        : json['sort'].toDouble();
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
  if (json['tid'] != null) {
    data.tid = json['tid'] is String
        ? double.tryParse(json['tid'])
        : json['tid'].toDouble();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'];
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> merchantClerkMerchantMerchantProvinceToJson(
    MerchantClerkMerchantMerchantProvince entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['pcode'] = entity.pcode;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['agentUserId'] = entity.agentUserId;
  data['agentUserName'] = entity.agentUserName;
  data['sort'] = entity.sort;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['tid'] = entity.tid;
  data['orderCode'] = entity.orderCode;
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

merchantClerkClerkFromJson(MerchantClerkClerk data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? double.tryParse(json['createdTime'])
        : json['createdTime'].toDouble();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? double.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toDouble();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? double.tryParse(json['status'])
        : json['status'].toDouble();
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
    data.email = json['email'];
  }
  if (json['addr'] != null) {
    data.addr = json['addr'];
  }
  if (json['sex'] != null) {
    data.sex = json['sex'];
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
        ? double.tryParse(json['merchantCertified'])
        : json['merchantCertified'].toDouble();
  }
  if (json['position'] != null) {
    data.position = json['position'].toString();
  }
  if (json['qq'] != null) {
    data.qq = json['qq'];
  }
  if (json['wx'] != null) {
    data.wx = json['wx'];
  }
  if (json['merchantShortName'] != null) {
    data.merchantShortName = json['merchantShortName'].toString();
  }
  if (json['hot'] != null) {
    data.hot = json['hot'] is String
        ? double.tryParse(json['hot'])
        : json['hot'].toDouble();
  }
  if (json['shares'] != null) {
    data.shares = json['shares'] is String
        ? double.tryParse(json['shares'])
        : json['shares'].toDouble();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'];
  }
  if (json['merchantStatus'] != null) {
    data.merchantStatus = json['merchantStatus'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'] is String
        ? double.tryParse(json['role'])
        : json['role'].toDouble();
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
        ? double.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toDouble();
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
    data.videoUrl = json['videoUrl'];
  }
  if (json['voiceUrl'] != null) {
    data.voiceUrl = json['voiceUrl'];
  }
  if (json['albumUrl'] != null) {
    data.albumUrl = json['albumUrl'].toString();
  }
  if (json['albumUrlList'] != null) {
    data.albumUrlList = json['albumUrlList'];
  }
  if (json['signature'] != null) {
    data.signature = json['signature'].toString();
  }
  if (json['styleId'] != null) {
    data.styleId = json['styleId'];
  }
  if (json['styleType'] != null) {
    data.styleType = json['styleType'].toString();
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
    data.live = json['live'].toString();
  }
  if (json['liveId'] != null) {
    data.liveId = json['liveId'].toString();
  }
  if (json['isPrivate'] != null) {
    data.isPrivate = json['isPrivate'].toString();
  }
  if (json['password'] != null) {
    data.password = json['password'].toString();
  }
  if (json['liveBg'] != null) {
    data.liveBg = json['liveBg'];
  }
  if (json['liveTitle'] != null) {
    data.liveTitle = json['liveTitle'];
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'];
  }
  if (json['recordingDuration'] != null) {
    data.recordingDuration = json['recordingDuration'] is String
        ? double.tryParse(json['recordingDuration'])
        : json['recordingDuration'].toDouble();
  }
  if (json['groupId'] != null) {
    data.groupId = json['groupId'];
  }
  if (json['merchantHidden'] != null) {
    data.merchantHidden = json['merchantHidden'].toString();
  }
  if (json['attention'] != null) {
    data.attention = json['attention'] is String
        ? double.tryParse(json['attention'])
        : json['attention'].toDouble();
  }
  if (json['memberCount'] != null) {
    data.memberCount = json['memberCount'] is String
        ? double.tryParse(json['memberCount'])
        : json['memberCount'].toDouble();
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
        ? double.tryParse(json['applyTime'])
        : json['applyTime'].toDouble();
  }
  if (json['entryTime'] != null) {
    data.entryTime = json['entryTime'];
  }
  if (json['branchCount'] != null) {
    data.branchCount = json['branchCount'] is String
        ? double.tryParse(json['branchCount'])
        : json['branchCount'].toDouble();
  }
  if (json['mainMerchantCode'] != null) {
    data.mainMerchantCode = json['mainMerchantCode'];
  }
  if (json['clerkSourceType'] != null) {
    data.clerkSourceType = json['clerkSourceType'];
  }
  if (json['voiceLength'] != null) {
    data.voiceLength = json['voiceLength'];
  }
  if (json['blessing'] != null) {
    data.blessing = json['blessing'].toString();
  }
  if (json['params'] != null) {
    data.params = json['params'];
  }
  if (json['industryType'] != null) {
    data.industryType = json['industryType'];
  }
  if (json['merchantFunRadar'] != null) {
    data.merchantFunRadar = json['merchantFunRadar'] is String
        ? double.tryParse(json['merchantFunRadar'])
        : json['merchantFunRadar'].toDouble();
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

Map<String, dynamic> merchantClerkClerkToJson(MerchantClerkClerk entity) {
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
  data['liveBg'] = entity.liveBg;
  data['liveTitle'] = entity.liveTitle;
  data['recordingUrl'] = entity.recordingUrl;
  data['recordingDuration'] = entity.recordingDuration;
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
  data['params'] = entity.params;
  data['industryType'] = entity.industryType;
  data['merchantFunRadar'] = entity.merchantFunRadar;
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
