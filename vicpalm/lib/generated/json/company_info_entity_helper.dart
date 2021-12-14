import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';

companyInfoFromJson(CompanyInfo data, Map<String, dynamic> json) {
  if (json['merchant'] != null) {
    data.merchant = CompanyInfoMerchant().fromJson(json['merchant']);
  }
  if (json['haveEvents'] != null) {
    data.haveEvents = json['haveEvents'] is String
        ? int.tryParse(json['haveEvents'])
        : json['haveEvents'].toInt();
  }
  if (json['role'] != null) {
    data.role = json['role'].toString();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['app'] != null) {
    data.app = json['app'];
  }
  if (json['mainStoreCode'] != null) {
    data.mainStoreCode = json['mainStoreCode'].toString();
  }
  if (json['companyInfoConfig'] != null) {
    data.companyInfoConfig = (json['companyInfoConfig'] as List)
        .map((v) => CompanyInfoConfig().fromJson(v))
        .toList();
  }
  if (json['companyStatus'] != null) {
    data.companyStatus = CompanyStatus().fromJson(json['companyStatus']);
  }
  if (json['companyNewsTypes'] != null) {
    data.companyNewsTypes = (json['companyNewsTypes'] as List)
        .map((v) => CompanyNewsType().fromJson(v))
        .toList();
  }
  if (json['companyGoodsType'] != null) {
    data.companyGoodsType =
        CompanyGoodsType().fromJson(json['companyGoodsType']);
  }
  return data;
}

Map<String, dynamic> companyInfoToJson(CompanyInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['merchant'] = entity.merchant?.toJson();
  data['haveEvents'] = entity.haveEvents;
  data['role'] = entity.role;
  data['userCode'] = entity.userCode;
  data['app'] = entity.app;
  data['mainStoreCode'] = entity.mainStoreCode;
  data['companyInfoConfig'] =
      entity.companyInfoConfig?.map((v) => v.toJson())?.toList();
  data['companyStatus'] = entity.companyStatus?.toJson();
  data['companyNewsTypes'] =
      entity.companyNewsTypes?.map((v) => v.toJson())?.toList();
  data['companyGoodsType'] = entity.companyGoodsType?.toJson();
  return data;
}

companyGoodsTypeFromJson(CompanyGoodsType data, Map<String, dynamic> json) {
  if (json['typeList'] != null) {
    data.typeList = (json['typeList'] as List)
        .map((v) => CompanyGoodsTypeList().fromJson(v))
        .toList();
  }
  if (json['otherCount'] != null) {
    data.otherCount = json['otherCount'] is String
        ? int.tryParse(json['otherCount'])
        : json['otherCount'].toInt();
  }
  if (json['allCount'] != null) {
    data.allCount = json['allCount'] is String
        ? int.tryParse(json['allCount'])
        : json['allCount'].toInt();
  }
  return data;
}

Map<String, dynamic> companyGoodsTypeToJson(CompanyGoodsType entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['typeList'] = entity.typeList.map((v) => v.toJson()).toList();
  data['otherCount'] = entity.otherCount;
  data['allCount'] = entity.allCount;
  return data;
}

companyGoodsTypeListFromJson(
    CompanyGoodsTypeList data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  return data;
}

Map<String, dynamic> companyGoodsTypeListToJson(CompanyGoodsTypeList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['count'] = entity.count;
  return data;
}

companyNewsTypeFromJson(CompanyNewsType data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  return data;
}

Map<String, dynamic> companyNewsTypeToJson(CompanyNewsType entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['type'] = entity.type;
  data['typeName'] = entity.typeName;
  data['sort'] = entity.sort;
  data['tagCode'] = entity.tagCode;
  return data;
}

companyStatusFromJson(CompanyStatus data, Map<String, dynamic> json) {
  if (json['password'] != null) {
    data.password = json['password'].toString();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['officialNewsCount'] != null) {
    data.officialNewsCount = json['officialNewsCount'] is String
        ? int.tryParse(json['officialNewsCount'])
        : json['officialNewsCount'].toInt();
  }
  if (json['staffingCount'] != null) {
    data.staffingCount = json['staffingCount'] is String
        ? int.tryParse(json['staffingCount'])
        : json['staffingCount'].toInt();
  }
  if (json['newsCount'] != null) {
    data.newsCount = json['newsCount'] is String
        ? int.tryParse(json['newsCount'])
        : json['newsCount'].toInt();
  }
  if (json['live'] != null) {
    data.live = json['live'] is String
        ? int.tryParse(json['live'])
        : json['live'].toInt();
  }
  if (json['isPrivate'] != null) {
    data.isPrivate = json['isPrivate'] is String
        ? int.tryParse(json['isPrivate'])
        : json['isPrivate'].toInt();
  }
  if (json['eventCount'] != null) {
    data.eventCount = json['eventCount'] is String
        ? int.tryParse(json['eventCount'])
        : json['eventCount'].toInt();
  }
  if (json['alltypesEventCount'] != null) {
    data.alltypesEventCount = json['alltypesEventCount'] is String
        ? int.tryParse(json['alltypesEventCount'])
        : json['alltypesEventCount'].toInt();
  }
  if (json['productCount'] != null) {
    data.productCount = json['productCount'] is String
        ? int.tryParse(json['productCount'])
        : json['productCount'].toInt();
  }
  if (json['baseProductCount'] != null) {
    data.baseProductCount = json['baseProductCount'] is String
        ? int.tryParse(json['baseProductCount'])
        : json['baseProductCount'].toInt();
  }
  if (json['product'] != null) {
    data.product = json['product'] is String
        ? int.tryParse(json['product'])
        : json['product'].toInt();
  }
  if (json['staffing'] != null) {
    data.staffing = json['staffing'] is String
        ? int.tryParse(json['staffing'])
        : json['staffing'].toInt();
  }
  if (json['news'] != null) {
    data.news = json['news'] is String
        ? int.tryParse(json['news'])
        : json['news'].toInt();
  }
  if (json['alltypesEvent'] != null) {
    data.alltypesEvent = json['alltypesEvent'] is String
        ? int.tryParse(json['alltypesEvent'])
        : json['alltypesEvent'].toInt();
  }
  if (json['event'] != null) {
    data.event = json['event'] is String
        ? int.tryParse(json['event'])
        : json['event'].toInt();
  }
  return data;
}

Map<String, dynamic> companyStatusToJson(CompanyStatus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['password'] = entity.password;
  data['official'] = entity.official;
  data['officialNewsCount'] = entity.officialNewsCount;
  data['staffingCount'] = entity.staffingCount;
  data['newsCount'] = entity.newsCount;
  data['live'] = entity.live;
  data['isPrivate'] = entity.isPrivate;
  data['eventCount'] = entity.eventCount;
  data['alltypesEventCount'] = entity.alltypesEventCount;
  data['productCount'] = entity.productCount;
  data['baseProductCount'] = entity.baseProductCount;
  data['product'] = entity.product;
  data['staffing'] = entity.staffing;
  data['news'] = entity.news;
  data['alltypesEvent'] = entity.alltypesEvent;
  data['event'] = entity.event;
  return data;
}

companyInfoConfigFromJson(CompanyInfoConfig data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['value'] != null) {
    data.value = json['value'].toString();
  }
  return data;
}

Map<String, dynamic> companyInfoConfigToJson(CompanyInfoConfig entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['type'] = entity.type;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['value'] = entity.value;
  return data;
}

companyInfoMerchantFromJson(
    CompanyInfoMerchant data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['followCount'] != null) {
    data.followCount = json['followCount'] is String
        ? int.tryParse(json['followCount'])
        : json['followCount'].toInt();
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
    data.merchantCity =
        CompanyInfoMerchantMerchantCity().fromJson(json['merchantCity']);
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
    data.intro = json['intro'].toString();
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
    data.userHeadimg = json['userHeadimg'].toString();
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
    data.incharge = json['incharge'].toString();
  }
  if (json['inchargePhone'] != null) {
    data.inchargePhone = json['inchargePhone'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['docs'] != null) {
    data.docs =
        (json['docs'] as List).map((v) => v.toString()).toList().cast<String>();
  }
  if (json['albumBg'] != null) {
    data.albumBg = (json['albumBg'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['certified'] != null) {
    data.certified = json['certified'] is String
        ? int.tryParse(json['certified'])
        : json['certified'].toInt();
  }
  if (json['template'] != null) {
    data.template = CompanyInfoMerchantTemplates().fromJson(json['template']);
  }
  if (json['templates'] != null) {
    data.templates = (json['templates'] as List)
        .map((v) => CompanyInfoMerchantTemplates().fromJson(v))
        .toList();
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
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['natureName'] != null) {
    data.natureName = json['natureName'].toString();
  }
  if (json['hiddenPhoneSrc'] != null) {
    data.hiddenPhoneSrc = json['hiddenPhoneSrc'].toString();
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
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  return data;
}

Map<String, dynamic> companyInfoMerchantToJson(CompanyInfoMerchant entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['followCount'] = entity.followCount;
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
  data['template'] = entity.template?.toJson();
  data['templates'] = entity.templates?.map((v) => v.toJson())?.toList();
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
  data['cardNum'] = entity.cardNum;
  data['amapGeo'] = entity.amapGeo;
  data['eventNews'] = entity.eventNews;
  data['vr'] = entity.vr;
  data['statusName'] = entity.statusName;
  data['natureName'] = entity.natureName;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['ultimate'] = entity.ultimate;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['channelET'] = entity.channelET;
  data['ultimateET'] = entity.ultimateET;
  data['channel'] = entity.channel;
  return data;
}

companyInfoMerchantMerchantCityFromJson(
    CompanyInfoMerchantMerchantCity data, Map<String, dynamic> json) {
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
        ? int.tryParse(json['agentUserId'])
        : json['agentUserId'].toInt();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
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
    data.tid =
        json['tid'] is String ? int.tryParse(json['tid']) : json['tid'].toInt();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> companyInfoMerchantMerchantCityToJson(
    CompanyInfoMerchantMerchantCity entity) {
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

companyInfoMerchantTemplateFromJson(
    CompanyInfoMerchantTemplate data, Map<String, dynamic> json) {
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
  if (json['templateCode'] != null) {
    data.templateCode = json['templateCode'].toString();
  }
  if (json['templateName'] != null) {
    data.templateName = json['templateName'].toString();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'];
  }
  if (json['free'] != null) {
    data.free = json['free'] is String
        ? int.tryParse(json['free'])
        : json['free'].toInt();
  }
  if (json['wxmlAppId'] != null) {
    data.wxmlAppId = json['wxmlAppId'];
  }
  if (json['wxmlPage'] != null) {
    data.wxmlPage = json['wxmlPage'];
  }
  if (json['h5Url'] != null) {
    data.h5Url = json['h5Url'];
  }
  return data;
}

Map<String, dynamic> companyInfoMerchantTemplateToJson(
    CompanyInfoMerchantTemplate entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['templateCode'] = entity.templateCode;
  data['templateName'] = entity.templateName;
  data['tagCode'] = entity.tagCode;
  data['free'] = entity.free;
  data['wxmlAppId'] = entity.wxmlAppId;
  data['wxmlPage'] = entity.wxmlPage;
  data['h5Url'] = entity.h5Url;
  return data;
}

companyInfoMerchantTemplatesFromJson(
    CompanyInfoMerchantTemplates data, Map<String, dynamic> json) {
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
  if (json['templateCode'] != null) {
    data.templateCode = json['templateCode'].toString();
  }
  if (json['templateName'] != null) {
    data.templateName = json['templateName'].toString();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'];
  }
  if (json['free'] != null) {
    data.free = json['free'] is String
        ? int.tryParse(json['free'])
        : json['free'].toInt();
  }
  if (json['wxmlAppId'] != null) {
    data.wxmlAppId = json['wxmlAppId'];
  }
  if (json['wxmlPage'] != null) {
    data.wxmlPage = json['wxmlPage'];
  }
  if (json['h5Url'] != null) {
    data.h5Url = json['h5Url'];
  }
  return data;
}

Map<String, dynamic> companyInfoMerchantTemplatesToJson(
    CompanyInfoMerchantTemplates entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['templateCode'] = entity.templateCode;
  data['templateName'] = entity.templateName;
  data['tagCode'] = entity.tagCode;
  data['free'] = entity.free;
  data['wxmlAppId'] = entity.wxmlAppId;
  data['wxmlPage'] = entity.wxmlPage;
  data['h5Url'] = entity.h5Url;
  return data;
}
