import 'package:com_weclubbing_vicpalm/routes/card/models/apply/get_merchant_info_entity.dart';

getMerchantInfoDataFromJson(
    GetMerchantInfoData data, Map<String, dynamic> json) {
  if (json['checkInET'] != null) {
    data.checkInET = json['checkInET'] is String
        ? int.tryParse(json['checkInET'])
        : json['checkInET'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['reason'] != null) {
    data.reason = json['reason'];
  }
  if (json['merchantArea'] != null) {
    data.merchantArea = json['merchantArea'];
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['userPhone'] != null) {
    data.userPhone = json['userPhone'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['channelType'] != null) {
    data.channelType = json['channelType'];
  }
  if (json['hotRankProvince'] != null) {
    data.hotRankProvince = json['hotRankProvince'] is String
        ? int.tryParse(json['hotRankProvince'])
        : json['hotRankProvince'].toInt();
  }
  if (json['mainStoreCode'] != null) {
    data.mainStoreCode = json['mainStoreCode'];
  }
  if (json['trial'] != null) {
    data.trial = json['trial'] is String
        ? int.tryParse(json['trial'])
        : json['trial'].toInt();
  }
  if (json['reasonUrl'] != null) {
    data.reasonUrl = json['reasonUrl'];
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
  }
  if (json['isLive'] != null) {
    data.isLive = json['isLive'];
  }
  if (json['docs'] != null) {
    data.docs = json['docs'];
  }
  if (json['trialET'] != null) {
    data.trialET = json['trialET'];
  }
  if (json['merchantCityId'] != null) {
    data.merchantCityId = json['merchantCityId'].toString();
  }
  if (json['intro'] != null) {
    data.intro = json['intro'];
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? int.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toInt();
  }
  if (json['checkInFee'] != null) {
    data.checkInFee = json['checkInFee'] is String
        ? int.tryParse(json['checkInFee'])
        : json['checkInFee'].toInt();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? int.tryParse(json['isFavorites'])
        : json['isFavorites'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['trialDemotionMerchant'] != null) {
    data.trialDemotionMerchant = json['trialDemotionMerchant'] is String
        ? int.tryParse(json['trialDemotionMerchant'])
        : json['trialDemotionMerchant'].toInt();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['merchantCity'] != null) {
    data.merchantCity =
        GetMerchantInfoDataMerchantCity().fromJson(json['merchantCity']);
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['tagTemplate'] != null) {
    data.tagTemplate = json['tagTemplate'];
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['templates'] != null) {
    data.templates = json['templates'];
  }
  if (json['natureName'] != null) {
    data.natureName = json['natureName'].toString();
  }
  if (json['userNickname'] != null) {
    data.userNickname = json['userNickname'].toString();
  }
  if (json['trialChannel'] != null) {
    data.trialChannel = json['trialChannel'] is String
        ? int.tryParse(json['trialChannel'])
        : json['trialChannel'].toInt();
  }
  if (json['promoterId'] != null) {
    data.promoterId = json['promoterId'].toString();
  }
  if (json['amapGeo'] != null) {
    data.amapGeo = json['amapGeo'];
  }
  if (json['ultimateET'] != null) {
    data.ultimateET = json['ultimateET'] is String
        ? int.tryParse(json['ultimateET'])
        : json['ultimateET'].toInt();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['albumBg'] != null) {
    data.albumBg = (json['albumBg'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['incharge'] != null) {
    data.incharge = json['incharge'];
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'];
  }
  if (json['vr'] != null) {
    data.vr = json['vr'];
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['hiddenPhone'] != null) {
    data.hiddenPhone = json['hiddenPhone'] is String
        ? int.tryParse(json['hiddenPhone'])
        : json['hiddenPhone'].toInt();
  }
  if (json['template'] != null) {
    data.template = json['template'];
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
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
  if (json['trialMerchant'] != null) {
    data.trialMerchant = json['trialMerchant'] is String
        ? int.tryParse(json['trialMerchant'])
        : json['trialMerchant'].toInt();
  }
  if (json['trialUltimate'] != null) {
    data.trialUltimate = json['trialUltimate'] is String
        ? int.tryParse(json['trialUltimate'])
        : json['trialUltimate'].toInt();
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
    data.userCode = json['userCode'];
  }
  if (json['eventNews'] != null) {
    data.eventNews = json['eventNews'];
  }
  if (json['checkInST'] != null) {
    data.checkInST = json['checkInST'] is String
        ? int.tryParse(json['checkInST'])
        : json['checkInST'].toInt();
  }
  if (json['tagNameBig'] != null) {
    data.tagNameBig = json['tagNameBig'].toString();
  }
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? int.tryParse(json['cardNum'])
        : json['cardNum'].toInt();
  }
  if (json['channelET'] != null) {
    data.channelET = json['channelET'] is String
        ? int.tryParse(json['channelET'])
        : json['channelET'].toInt();
  }
  if (json['favoritesUserId'] != null) {
    data.favoritesUserId = json['favoritesUserId'].toString();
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
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['certified'] != null) {
    data.certified = json['certified'] is String
        ? int.tryParse(json['certified'])
        : json['certified'].toInt();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['hiddenPhoneSrc'] != null) {
    data.hiddenPhoneSrc = json['hiddenPhoneSrc'].toString();
  }
  if (json['promoterCT'] != null) {
    data.promoterCT = json['promoterCT'];
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['liveDesc'] != null) {
    data.liveDesc = json['liveDesc'].toString();
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince = json['merchantProvince'];
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['trialDemotionChannel'] != null) {
    data.trialDemotionChannel = json['trialDemotionChannel'] is String
        ? int.tryParse(json['trialDemotionChannel'])
        : json['trialDemotionChannel'].toInt();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['hotRankCountry'] != null) {
    data.hotRankCountry = json['hotRankCountry'] is String
        ? int.tryParse(json['hotRankCountry'])
        : json['hotRankCountry'].toInt();
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'].toString();
  }
  if (json['tagRankLocal'] != null) {
    data.tagRankLocal = json['tagRankLocal'] is String
        ? int.tryParse(json['tagRankLocal'])
        : json['tagRankLocal'].toInt();
  }
  if (json['inchargePhone'] != null) {
    data.inchargePhone = json['inchargePhone'];
  }
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? int.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toInt();
  }
  if (json['merchantTypeAuditTime'] != null) {
    data.merchantTypeAuditTime = json['merchantTypeAuditTime'];
  }
  if (json['checkInType'] != null) {
    data.checkInType = json['checkInType'].toString();
  }
  return data;
}

Map<String, dynamic> getMerchantInfoDataToJson(GetMerchantInfoData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['checkInET'] = entity.checkInET;
  data['modifiedTime'] = entity.modifiedTime;
  data['reason'] = entity.reason;
  data['merchantArea'] = entity.merchantArea;
  data['tagCode'] = entity.tagCode;
  data['headimg'] = entity.headimg;
  data['userPhone'] = entity.userPhone;
  data['channel'] = entity.channel;
  data['official'] = entity.official;
  data['channelType'] = entity.channelType;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['mainStoreCode'] = entity.mainStoreCode;
  data['trial'] = entity.trial;
  data['reasonUrl'] = entity.reasonUrl;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['isLive'] = entity.isLive;
  data['docs'] = entity.docs;
  data['trialET'] = entity.trialET;
  data['merchantCityId'] = entity.merchantCityId;
  data['intro'] = entity.intro;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['checkInFee'] = entity.checkInFee;
  data['createdTime'] = entity.createdTime;
  data['isFavorites'] = entity.isFavorites;
  data['id'] = entity.id;
  data['trialDemotionMerchant'] = entity.trialDemotionMerchant;
  data['lat'] = entity.lat;
  data['merchantCity'] = entity.merchantCity?.toJson();
  data['lng'] = entity.lng;
  data['tagTemplate'] = entity.tagTemplate;
  data['ultimate'] = entity.ultimate;
  data['templates'] = entity.templates;
  data['natureName'] = entity.natureName;
  data['userNickname'] = entity.userNickname;
  data['trialChannel'] = entity.trialChannel;
  data['promoterId'] = entity.promoterId;
  data['amapGeo'] = entity.amapGeo;
  data['ultimateET'] = entity.ultimateET;
  data['phone'] = entity.phone;
  data['albumBg'] = entity.albumBg;
  data['recordingUrl'] = entity.recordingUrl;
  data['name'] = entity.name;
  data['incharge'] = entity.incharge;
  data['shortName'] = entity.shortName;
  data['vr'] = entity.vr;
  data['status'] = entity.status;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['template'] = entity.template;
  data['code'] = entity.code;
  data['hidden'] = entity.hidden;
  data['distance'] = entity.distance;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['openingTime'] = entity.openingTime;
  data['trialMerchant'] = entity.trialMerchant;
  data['trialUltimate'] = entity.trialUltimate;
  data['hot'] = entity.hot;
  data['lookEachOther'] = entity.lookEachOther;
  data['userCode'] = entity.userCode;
  data['eventNews'] = entity.eventNews;
  data['checkInST'] = entity.checkInST;
  data['tagNameBig'] = entity.tagNameBig;
  data['cardNum'] = entity.cardNum;
  data['channelET'] = entity.channelET;
  data['favoritesUserId'] = entity.favoritesUserId;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['statusName'] = entity.statusName;
  data['certified'] = entity.certified;
  data['addr'] = entity.addr;
  data['merchantType'] = entity.merchantType;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['promoterCT'] = entity.promoterCT;
  data['nature'] = entity.nature;
  data['liveDesc'] = entity.liveDesc;
  data['merchantProvince'] = entity.merchantProvince;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['userName'] = entity.userName;
  data['tagName'] = entity.tagName;
  data['userId'] = entity.userId;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['userHeadimg'] = entity.userHeadimg;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['inchargePhone'] = entity.inchargePhone;
  data['offlinePayment'] = entity.offlinePayment;
  data['merchantTypeAuditTime'] = entity.merchantTypeAuditTime;
  data['checkInType'] = entity.checkInType;
  return data;
}

getMerchantInfoDataMerchantCityFromJson(
    GetMerchantInfoDataMerchantCity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['pcode'] != null) {
    data.pcode = json['pcode'];
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['tid'] != null) {
    data.tid =
        json['tid'] is String ? int.tryParse(json['tid']) : json['tid'].toInt();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'] is String
        ? int.tryParse(json['agentUserId'])
        : json['agentUserId'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  return data;
}

Map<String, dynamic> getMerchantInfoDataMerchantCityToJson(
    GetMerchantInfoDataMerchantCity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['agentUserName'] = entity.agentUserName;
  data['lng'] = entity.lng;
  data['pcode'] = entity.pcode;
  data['cityCode'] = entity.cityCode;
  data['sort'] = entity.sort;
  data['tid'] = entity.tid;
  data['pcodeStr'] = entity.pcodeStr;
  data['agentUserId'] = entity.agentUserId;
  data['name'] = entity.name;
  data['orderCode'] = entity.orderCode;
  data['id'] = entity.id;
  data['lat'] = entity.lat;
  return data;
}
