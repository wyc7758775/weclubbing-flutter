import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_info_response_entity.dart';

merchantInfoResponseDataFromJson(
    MerchantInfoResponseData data, Map<String, dynamic> json) {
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
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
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
        MerchantInfoResponseDataMerchantCity().fromJson(json['merchantCity']);
  }
  if (json['merchantCityId'] != null) {
    data.merchantCityId = json['merchantCityId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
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
  if (json['templates'] != null) {
    data.templates = (json['templates'] as List)
        .map((v) => MerchantInfoResponseDataTemplates().fromJson(v))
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
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? int.tryParse(json['cardNum'])
        : json['cardNum'].toInt();
  }
  if (json['eventNews'] != null) {
    data.eventNews = json['eventNews'];
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['statusAudit'] != null) {
    data.statusAudit = json['statusAudit'] is String
        ? int.tryParse(json['statusAudit'])
        : json['statusAudit'].toInt();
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
  if (json['phoneAudit'] != null) {
    data.phoneAudit = json['phoneAudit'] is String
        ? int.tryParse(json['phoneAudit'])
        : json['phoneAudit'].toInt();
  }
  if (json['albumBgAudit'] != null) {
    data.albumBgAudit = json['albumBgAudit'] is String
        ? int.tryParse(json['albumBgAudit'])
        : json['albumBgAudit'].toInt();
  }
  if (json['natureAudit'] != null) {
    data.natureAudit = json['natureAudit'] is String
        ? int.tryParse(json['natureAudit'])
        : json['natureAudit'].toInt();
  }
  if (json['introAudit'] != null) {
    data.introAudit = json['introAudit'] is String
        ? int.tryParse(json['introAudit'])
        : json['introAudit'].toInt();
  }
  if (json['headimgSrc'] != null) {
    data.headimgSrc = json['headimgSrc'].toString();
  }
  if (json['nameSrc'] != null) {
    data.nameSrc = json['nameSrc'].toString();
  }
  if (json['tagCodeSrc'] != null) {
    data.tagCodeSrc = json['tagCodeSrc'].toString();
  }
  if (json['addrSrc'] != null) {
    data.addrSrc = json['addrSrc'].toString();
  }
  if (json['inchargeSrc'] != null) {
    data.inchargeSrc = json['inchargeSrc'].toString();
  }
  if (json['inchargePhoneSrc'] != null) {
    data.inchargePhoneSrc = json['inchargePhoneSrc'].toString();
  }
  if (json['docsSrc'] != null) {
    data.docsSrc = (json['docsSrc'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['albumBgSrc'] != null) {
    data.albumBgSrc = (json['albumBgSrc'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['natureSrc'] != null) {
    data.natureSrc = json['natureSrc'] is String
        ? int.tryParse(json['natureSrc'])
        : json['natureSrc'].toInt();
  }
  if (json['tagNameSrc'] != null) {
    data.tagNameSrc = json['tagNameSrc'].toString();
  }
  if (json['tagCodeBigSrc'] != null) {
    data.tagCodeBigSrc = json['tagCodeBigSrc'].toString();
  }
  if (json['tagNameBigSrc'] != null) {
    data.tagNameBigSrc = json['tagNameBigSrc'].toString();
  }
  if (json['lngSrc'] != null) {
    data.lngSrc = json['lngSrc'] is String
        ? double.tryParse(json['lngSrc'])
        : json['lngSrc'].toDouble();
  }
  if (json['latSrc'] != null) {
    data.latSrc = json['latSrc'] is String
        ? double.tryParse(json['latSrc'])
        : json['latSrc'].toDouble();
  }
  if (json['merchantCityIdSrc'] != null) {
    data.merchantCityIdSrc = json['merchantCityIdSrc'].toString();
  }
  if (json['services'] != null) {
    data.services = (json['services'] as List)
        .map((v) => MerchantInfoResponseDataServices().fromJson(v))
        .toList();
  }
  if (json['checkProducts'] != null) {
    data.checkProducts = (json['checkProducts'] as List)
        .map((v) => MerchantInfoResponseDataCheckProducts().fromJson(v))
        .toList();
  }
  if (json['products'] != null) {
    data.products = (json['products'] as List)
        .map((v) => MerchantInfoResponseDataProducts().fromJson(v))
        .toList();
  }
  if (json['dataStatus'] != null) {
    data.dataStatus = json['dataStatus'] is String
        ? int.tryParse(json['dataStatus'])
        : json['dataStatus'].toInt();
  }
  if (json['natureName'] != null) {
    data.natureName = json['natureName'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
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

Map<String, dynamic> merchantInfoResponseDataToJson(
    MerchantInfoResponseData entity) {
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
  data['merchantType'] = entity.merchantType;
  data['promoterId'] = entity.promoterId;
  data['promoterCT'] = entity.promoterCT;
  data['merchantCity'] = entity.merchantCity?.toJson();
  data['merchantCityId'] = entity.merchantCityId;
  data['name'] = entity.name;
  data['phone'] = entity.phone;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['addr'] = entity.addr;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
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
  data['nature'] = entity.nature;
  data['incharge'] = entity.incharge;
  data['inchargePhone'] = entity.inchargePhone;
  data['headimg'] = entity.headimg;
  data['docs'] = entity.docs;
  data['albumBg'] = entity.albumBg;
  data['certified'] = entity.certified;
  data['templates'] = entity.templates?.map((v) => v.toJson())?.toList();
  data['offlinePayment'] = entity.offlinePayment;
  data['trial'] = entity.trial;
  data['trialMerchant'] = entity.trialMerchant;
  data['trialChannel'] = entity.trialChannel;
  data['trialUltimate'] = entity.trialUltimate;
  data['trialDemotionMerchant'] = entity.trialDemotionMerchant;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['cardNum'] = entity.cardNum;
  data['eventNews'] = entity.eventNews;
  data['official'] = entity.official;
  data['statusAudit'] = entity.statusAudit;
  data['headimgAudit'] = entity.headimgAudit;
  data['bgAudit'] = entity.bgAudit;
  data['nameAudit'] = entity.nameAudit;
  data['shortNameAudit'] = entity.shortNameAudit;
  data['tagCodeAudit'] = entity.tagCodeAudit;
  data['addrAudit'] = entity.addrAudit;
  data['inchargeAudit'] = entity.inchargeAudit;
  data['inchargePhoneAudit'] = entity.inchargePhoneAudit;
  data['docsAudit'] = entity.docsAudit;
  data['phoneAudit'] = entity.phoneAudit;
  data['albumBgAudit'] = entity.albumBgAudit;
  data['natureAudit'] = entity.natureAudit;
  data['introAudit'] = entity.introAudit;
  data['headimgSrc'] = entity.headimgSrc;
  data['nameSrc'] = entity.nameSrc;
  data['tagCodeSrc'] = entity.tagCodeSrc;
  data['addrSrc'] = entity.addrSrc;
  data['inchargeSrc'] = entity.inchargeSrc;
  data['inchargePhoneSrc'] = entity.inchargePhoneSrc;
  data['docsSrc'] = entity.docsSrc;
  data['albumBgSrc'] = entity.albumBgSrc;
  data['natureSrc'] = entity.natureSrc;
  data['tagNameSrc'] = entity.tagNameSrc;
  data['tagCodeBigSrc'] = entity.tagCodeBigSrc;
  data['tagNameBigSrc'] = entity.tagNameBigSrc;
  data['lngSrc'] = entity.lngSrc;
  data['latSrc'] = entity.latSrc;
  data['merchantCityIdSrc'] = entity.merchantCityIdSrc;
  data['services'] = entity.services?.map((v) => v.toJson())?.toList();
  data['checkProducts'] =
      entity.checkProducts?.map((v) => v.toJson())?.toList();
  data['products'] = entity.products?.map((v) => v.toJson())?.toList();
  data['dataStatus'] = entity.dataStatus;
  data['natureName'] = entity.natureName;
  data['statusName'] = entity.statusName;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['ultimate'] = entity.ultimate;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['channelET'] = entity.channelET;
  data['ultimateET'] = entity.ultimateET;
  data['channel'] = entity.channel;
  return data;
}

merchantInfoResponseDataMerchantCityFromJson(
    MerchantInfoResponseDataMerchantCity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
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

Map<String, dynamic> merchantInfoResponseDataMerchantCityToJson(
    MerchantInfoResponseDataMerchantCity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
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

merchantInfoResponseDataTemplatesFromJson(
    MerchantInfoResponseDataTemplates data, Map<String, dynamic> json) {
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
  if (json['free'] != null) {
    data.free = json['free'] is String
        ? int.tryParse(json['free'])
        : json['free'].toInt();
  }
  return data;
}

Map<String, dynamic> merchantInfoResponseDataTemplatesToJson(
    MerchantInfoResponseDataTemplates entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['templateCode'] = entity.templateCode;
  data['templateName'] = entity.templateName;
  data['free'] = entity.free;
  return data;
}

merchantInfoResponseDataServicesFromJson(
    MerchantInfoResponseDataServices data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['accountType'] != null) {
    data.accountType = json['accountType'].toString();
  }
  if (json['account'] != null) {
    data.account = json['account'].toString();
  }
  if (json['serviceCode'] != null) {
    data.serviceCode = json['serviceCode'].toString();
  }
  if (json['serviceName'] != null) {
    data.serviceName = json['serviceName'].toString();
  }
  if (json['timeST'] != null) {
    data.timeST = json['timeST'] is String
        ? int.tryParse(json['timeST'])
        : json['timeST'].toInt();
  }
  if (json['timeET'] != null) {
    data.timeET = json['timeET'] is String
        ? int.tryParse(json['timeET'])
        : json['timeET'].toInt();
  }
  if (json['timeCheck'] != null) {
    data.timeCheck = json['timeCheck'] is String
        ? int.tryParse(json['timeCheck'])
        : json['timeCheck'].toInt();
  }
  if (json['timeUnit'] != null) {
    data.timeUnit = json['timeUnit'].toString();
  }
  if (json['timeSum'] != null) {
    data.timeSum = json['timeSum'] is String
        ? int.tryParse(json['timeSum'])
        : json['timeSum'].toInt();
  }
  if (json['timeUsed'] != null) {
    data.timeUsed = json['timeUsed'] is String
        ? int.tryParse(json['timeUsed'])
        : json['timeUsed'].toInt();
  }
  if (json['timeRest'] != null) {
    data.timeRest = json['timeRest'] is String
        ? int.tryParse(json['timeRest'])
        : json['timeRest'].toInt();
  }
  return data;
}

Map<String, dynamic> merchantInfoResponseDataServicesToJson(
    MerchantInfoResponseDataServices entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['accountType'] = entity.accountType;
  data['account'] = entity.account;
  data['serviceCode'] = entity.serviceCode;
  data['serviceName'] = entity.serviceName;
  data['timeST'] = entity.timeST;
  data['timeET'] = entity.timeET;
  data['timeCheck'] = entity.timeCheck;
  data['timeUnit'] = entity.timeUnit;
  data['timeSum'] = entity.timeSum;
  data['timeUsed'] = entity.timeUsed;
  data['timeRest'] = entity.timeRest;
  return data;
}

merchantInfoResponseDataCheckProductsFromJson(
    MerchantInfoResponseDataCheckProducts data, Map<String, dynamic> json) {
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
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['checkHas'] != null) {
    data.checkHas = json['checkHas'] is String
        ? int.tryParse(json['checkHas'])
        : json['checkHas'].toInt();
  }
  if (json['checkTips'] != null) {
    data.checkTips = json['checkTips'].toString();
  }
  return data;
}

Map<String, dynamic> merchantInfoResponseDataCheckProductsToJson(
    MerchantInfoResponseDataCheckProducts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['type'] = entity.type;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['checkHas'] = entity.checkHas;
  data['checkTips'] = entity.checkTips;
  return data;
}

merchantInfoResponseDataProductsFromJson(
    MerchantInfoResponseDataProducts data, Map<String, dynamic> json) {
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
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['checkHas'] != null) {
    data.checkHas = json['checkHas'] is String
        ? int.tryParse(json['checkHas'])
        : json['checkHas'].toInt();
  }
  if (json['checkTips'] != null) {
    data.checkTips = json['checkTips'].toString();
  }
  return data;
}

Map<String, dynamic> merchantInfoResponseDataProductsToJson(
    MerchantInfoResponseDataProducts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['type'] = entity.type;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['checkHas'] = entity.checkHas;
  data['checkTips'] = entity.checkTips;
  return data;
}
