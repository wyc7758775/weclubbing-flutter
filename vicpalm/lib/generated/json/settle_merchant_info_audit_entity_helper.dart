import 'package:com_weclubbing_vicpalm/routes/settle_in/models/settle_merchant_info_audit_entity.dart';

settleMerchantInfoAuditEntityFromJson(
    SettleMerchantInfoAuditEntity data, Map<String, dynamic> json) {
  if (json['checkInET'] != null) {
    data.checkInET = json['checkInET'] is String
        ? int.tryParse(json['checkInET'])
        : json['checkInET'].toInt();
  }
  if (json['reason'] != null) {
    data.reason = json['reason'].toString();
  }
  if (json['mineBg'] != null) {
    data.mineBg = json['mineBg'];
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['userPhone'] != null) {
    data.userPhone = json['userPhone'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  if (json['hotRankProvince'] != null) {
    data.hotRankProvince = json['hotRankProvince'] is String
        ? int.tryParse(json['hotRankProvince'])
        : json['hotRankProvince'].toInt();
  }
  if (json['mainStoreCode'] != null) {
    data.mainStoreCode = json['mainStoreCode'].toString();
  }
  if (json['inchargePhoneReason'] != null) {
    data.inchargePhoneReason = json['inchargePhoneReason'].toString();
  }
  if (json['docsAudit'] != null) {
    data.docsAudit = json['docsAudit'] is String
        ? int.tryParse(json['docsAudit'])
        : json['docsAudit'].toInt();
  }
  if (json['inchargeAudit'] != null) {
    data.inchargeAudit = json['inchargeAudit'] is String
        ? int.tryParse(json['inchargeAudit'])
        : json['inchargeAudit'].toInt();
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
  }
  if (json['docs'] != null) {
    data.docs =
        (json['docs'] as List).map((v) => v.toString()).toList().cast<String>();
  }
  if (json['merchantCityId'] != null) {
    data.merchantCityId = json['merchantCityId'].toString();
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
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['latSrc'] != null) {
    data.latSrc = json['latSrc'] is String
        ? double.tryParse(json['latSrc'])
        : json['latSrc'].toDouble();
  }
  if (json['addrReason'] != null) {
    data.addrReason = json['addrReason'].toString();
  }
  if (json['app'] != null) {
    data.app = json['app'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['phoneSrc'] != null) {
    data.phoneSrc = json['phoneSrc'].toString();
  }
  if (json['tagCodeAudit'] != null) {
    data.tagCodeAudit = json['tagCodeAudit'] is String
        ? int.tryParse(json['tagCodeAudit'])
        : json['tagCodeAudit'].toInt();
  }
  if (json['bgAudit'] != null) {
    data.bgAudit = json['bgAudit'] is String
        ? int.tryParse(json['bgAudit'])
        : json['bgAudit'].toInt();
  }
  if (json['tagTemplate'] != null) {
    data.tagTemplate = json['tagTemplate'];
  }
  if (json['tagNameBigSrc'] != null) {
    data.tagNameBigSrc = json['tagNameBigSrc'].toString();
  }
  if (json['templates'] != null) {
    data.templates = (json['templates'] as List)
        .map((v) => SettleMerchantInfoAuditTemplates().fromJson(v))
        .toList();
  }
  if (json['natureName'] != null) {
    data.natureName = json['natureName'].toString();
  }
  if (json['dataStatus'] != null) {
    data.dataStatus = json['dataStatus'] is String
        ? int.tryParse(json['dataStatus'])
        : json['dataStatus'].toInt();
  }
  if (json['userNickname'] != null) {
    data.userNickname = json['userNickname'].toString();
  }
  if (json['promoterId'] != null) {
    data.promoterId = json['promoterId'].toString();
  }
  if (json['amapGeo'] != null) {
    data.amapGeo = json['amapGeo'];
  }
  if (json['statusAudit'] != null) {
    data.statusAudit = json['statusAudit'] is String
        ? int.tryParse(json['statusAudit'])
        : json['statusAudit'].toInt();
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
  if (json['incharge'] != null) {
    data.incharge = json['incharge'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
  }
  if (json['hiddenPhone'] != null) {
    data.hiddenPhone = json['hiddenPhone'] is String
        ? int.tryParse(json['hiddenPhone'])
        : json['hiddenPhone'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['template'] != null) {
    data.template = json['template'];
  }
  if (json['bg'] != null) {
    data.bg = json['bg'].toString();
  }
  if (json['openingTime'] != null) {
    data.openingTime = json['openingTime'].toString();
  }
  if (json['trialMerchant'] != null) {
    data.trialMerchant = json['trialMerchant'] is String
        ? int.tryParse(json['trialMerchant'])
        : json['trialMerchant'].toInt();
  }
  if (json['albumBgReason'] != null) {
    data.albumBgReason = json['albumBgReason'].toString();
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
    data.userCode = json['userCode'].toString();
  }
  if (json['addrAudit'] != null) {
    data.addrAudit = json['addrAudit'] is String
        ? int.tryParse(json['addrAudit'])
        : json['addrAudit'].toInt();
  }
  if (json['products'] != null) {
    data.products = (json['products'] as List)
        .map((v) => SettleMerchantInfoAuditProducts().fromJson(v))
        .toList();
  }
  if (json['eventNews'] != null) {
    data.eventNews = json['eventNews'];
  }
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? int.tryParse(json['cardNum'])
        : json['cardNum'].toInt();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['tagRankCountry'] != null) {
    data.tagRankCountry = json['tagRankCountry'] is String
        ? int.tryParse(json['tagRankCountry'])
        : json['tagRankCountry'].toInt();
  }
  if (json['certified'] != null) {
    data.certified = json['certified'] is String
        ? int.tryParse(json['certified'])
        : json['certified'].toInt();
  }
  if (json['headimgAudit'] != null) {
    data.headimgAudit = json['headimgAudit'] is String
        ? int.tryParse(json['headimgAudit'])
        : json['headimgAudit'].toInt();
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince = json['merchantProvince'].toString();
  }
  if (json['trialDemotionChannel'] != null) {
    data.trialDemotionChannel = json['trialDemotionChannel'] is String
        ? int.tryParse(json['trialDemotionChannel'])
        : json['trialDemotionChannel'].toInt();
  }
  if (json['services'] != null) {
    data.services = (json['services'] as List)
        .map((v) => SettleMerchantInfoAuditServices().fromJson(v))
        .toList();
  }
  if (json['introSrc'] != null) {
    data.introSrc = json['introSrc'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['hotRankCountry'] != null) {
    data.hotRankCountry = json['hotRankCountry'] is String
        ? int.tryParse(json['hotRankCountry'])
        : json['hotRankCountry'].toInt();
  }
  if (json['headimgSrc'] != null) {
    data.headimgSrc = json['headimgSrc'].toString();
  }
  if (json['nameReason'] != null) {
    data.nameReason = json['nameReason'].toString();
  }
  if (json['merchantTypeAuditTime'] != null) {
    data.merchantTypeAuditTime = json['merchantTypeAuditTime'].toString();
  }
  if (json['checkInType'] != null) {
    data.checkInType = json['checkInType'].toString();
  }
  if (json['openingTimeSrc'] != null) {
    data.openingTimeSrc = json['openingTimeSrc'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['merchantArea'] != null) {
    data.merchantArea = json['merchantArea'];
  }
  if (json['merchantCityIdSrc'] != null) {
    data.merchantCityIdSrc = json['merchantCityIdSrc'].toString();
  }
  if (json['phoneReason'] != null) {
    data.phoneReason = json['phoneReason'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['introAudit'] != null) {
    data.introAudit = json['introAudit'] is String
        ? int.tryParse(json['introAudit'])
        : json['introAudit'].toInt();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['channelType'] != null) {
    data.channelType = json['channelType'].toString();
  }
  if (json['trial'] != null) {
    data.trial = json['trial'] is String
        ? int.tryParse(json['trial'])
        : json['trial'].toInt();
  }
  if (json['reasonUrl'] != null) {
    data.reasonUrl = json['reasonUrl'].toString();
  }
  if (json['inchargePhoneSrc'] != null) {
    data.inchargePhoneSrc = json['inchargePhoneSrc'].toString();
  }
  if (json['isLive'] != null) {
    data.isLive = json['isLive'];
  }
  if (json['statusReason'] != null) {
    data.statusReason = json['statusReason'];
  }
  if (json['checkProducts'] != null) {
    data.checkProducts = (json['checkProducts'] as List)
        .map((v) => SettleMerchantInfoAuditCheckProducts().fromJson(v))
        .toList();
  }
  if (json['natureSrc'] != null) {
    data.natureSrc = json['natureSrc'] is String
        ? int.tryParse(json['natureSrc'])
        : json['natureSrc'].toInt();
  }
  if (json['trialET'] != null) {
    data.trialET = json['trialET'];
  }
  if (json['bgReason'] != null) {
    data.bgReason = json['bgReason'].toString();
  }
  if (json['intro'] != null) {
    data.intro = json['intro'].toString();
  }
  if (json['tagCodeSrc'] != null) {
    data.tagCodeSrc = json['tagCodeSrc'].toString();
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? int.tryParse(json['isFavorites'])
        : json['isFavorites'].toInt();
  }
  if (json['natureReason'] != null) {
    data.natureReason = json['natureReason'].toString();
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
  if (json['addrSrc'] != null) {
    data.addrSrc = json['addrSrc'].toString();
  }
  if (json['merchantCity'] != null) {
    data.merchantCity =
        SettleMerchantInfoAuditMerchantCity().fromJson(json['merchantCity']);
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['docsSrc'] != null) {
    data.docsSrc = (json['docsSrc'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['trialChannel'] != null) {
    data.trialChannel = json['trialChannel'] is String
        ? int.tryParse(json['trialChannel'])
        : json['trialChannel'].toInt();
  }
  if (json['shortNameAudit'] != null) {
    data.shortNameAudit = json['shortNameAudit'] is String
        ? int.tryParse(json['shortNameAudit'])
        : json['shortNameAudit'].toInt();
  }
  if (json['shortNameReason'] != null) {
    data.shortNameReason = json['shortNameReason'].toString();
  }
  if (json['phoneAudit'] != null) {
    data.phoneAudit = json['phoneAudit'] is String
        ? int.tryParse(json['phoneAudit'])
        : json['phoneAudit'].toInt();
  }
  if (json['tagCodeBigSrc'] != null) {
    data.tagCodeBigSrc = json['tagCodeBigSrc'].toString();
  }
  if (json['ultimateET'] != null) {
    data.ultimateET = json['ultimateET'] is String
        ? int.tryParse(json['ultimateET'])
        : json['ultimateET'].toInt();
  }
  if (json['bgUrlsSrc'] != null) {
    data.bgUrlsSrc = json['bgUrlsSrc'].toString();
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['vr'] != null) {
    data.vr = json['vr'];
  }
  if (json['albumBgSrc'] != null) {
    data.albumBgSrc = (json['albumBgSrc'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? double.tryParse(json['distance'])
        : json['distance'].toDouble();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = (json['bgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['tagCodeReason'] != null) {
    data.tagCodeReason = json['tagCodeReason'].toString();
  }
  if (json['channelET'] != null) {
    data.channelET = json['channelET'] is String
        ? int.tryParse(json['channelET'])
        : json['channelET'].toInt();
  }
  if (json['checkInST'] != null) {
    data.checkInST = json['checkInST'] is String
        ? int.tryParse(json['checkInST'])
        : json['checkInST'].toInt();
  }
  if (json['tagNameBig'] != null) {
    data.tagNameBig = json['tagNameBig'].toString();
  }
  if (json['favoritesUserId'] != null) {
    data.favoritesUserId = json['favoritesUserId'];
  }
  if (json['tagRankProvince'] != null) {
    data.tagRankProvince = json['tagRankProvince'] is String
        ? int.tryParse(json['tagRankProvince'])
        : json['tagRankProvince'].toInt();
  }
  if (json['shortNameSrc'] != null) {
    data.shortNameSrc = json['shortNameSrc'].toString();
  }
  if (json['docsReason'] != null) {
    data.docsReason = json['docsReason'].toString();
  }
  if (json['natureAudit'] != null) {
    data.natureAudit = json['natureAudit'] is String
        ? int.tryParse(json['natureAudit'])
        : json['natureAudit'].toInt();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['albumBgAudit'] != null) {
    data.albumBgAudit = json['albumBgAudit'] is String
        ? int.tryParse(json['albumBgAudit'])
        : json['albumBgAudit'].toInt();
  }
  if (json['hiddenPhoneSrc'] != null) {
    data.hiddenPhoneSrc = json['hiddenPhoneSrc'].toString();
  }
  if (json['headimgReason'] != null) {
    data.headimgReason = json['headimgReason'].toString();
  }
  if (json['promoterCT'] != null) {
    data.promoterCT = json['promoterCT'] is String
        ? int.tryParse(json['promoterCT'])
        : json['promoterCT'].toInt();
  }
  if (json['liveDesc'] != null) {
    data.liveDesc = json['liveDesc'].toString();
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['inchargeSrc'] != null) {
    data.inchargeSrc = json['inchargeSrc'].toString();
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['inchargePhoneAudit'] != null) {
    data.inchargePhoneAudit = json['inchargePhoneAudit'] is String
        ? int.tryParse(json['inchargePhoneAudit'])
        : json['inchargePhoneAudit'].toInt();
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'].toString();
  }
  if (json['introReason'] != null) {
    data.introReason = json['introReason'].toString();
  }
  if (json['tagRankLocal'] != null) {
    data.tagRankLocal = json['tagRankLocal'] is String
        ? int.tryParse(json['tagRankLocal'])
        : json['tagRankLocal'].toInt();
  }
  if (json['inchargePhone'] != null) {
    data.inchargePhone = json['inchargePhone'].toString();
  }
  if (json['nameAudit'] != null) {
    data.nameAudit = json['nameAudit'] is String
        ? int.tryParse(json['nameAudit'])
        : json['nameAudit'].toInt();
  }
  if (json['lngSrc'] != null) {
    data.lngSrc = json['lngSrc'] is String
        ? double.tryParse(json['lngSrc'])
        : json['lngSrc'].toDouble();
  }
  if (json['tagNameSrc'] != null) {
    data.tagNameSrc = json['tagNameSrc'].toString();
  }
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? int.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toInt();
  }
  if (json['inchargeReason'] != null) {
    data.inchargeReason = json['inchargeReason'].toString();
  }
  if (json['nameSrc'] != null) {
    data.nameSrc = json['nameSrc'].toString();
  }
  return data;
}

Map<String, dynamic> settleMerchantInfoAuditEntityToJson(
    SettleMerchantInfoAuditEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['checkInET'] = entity.checkInET;
  data['reason'] = entity.reason;
  data['mineBg'] = entity.mineBg;
  data['tagCode'] = entity.tagCode;
  data['userPhone'] = entity.userPhone;
  data['channel'] = entity.channel;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['mainStoreCode'] = entity.mainStoreCode;
  data['inchargePhoneReason'] = entity.inchargePhoneReason;
  data['docsAudit'] = entity.docsAudit;
  data['inchargeAudit'] = entity.inchargeAudit;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['docs'] = entity.docs;
  data['merchantCityId'] = entity.merchantCityId;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['checkInFee'] = entity.checkInFee;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['latSrc'] = entity.latSrc;
  data['addrReason'] = entity.addrReason;
  data['app'] = entity.app;
  data['lng'] = entity.lng;
  data['phoneSrc'] = entity.phoneSrc;
  data['tagCodeAudit'] = entity.tagCodeAudit;
  data['bgAudit'] = entity.bgAudit;
  data['tagTemplate'] = entity.tagTemplate;
  data['tagNameBigSrc'] = entity.tagNameBigSrc;
  data['templates'] = entity.templates?.map((v) => v.toJson())?.toList();
  data['natureName'] = entity.natureName;
  data['dataStatus'] = entity.dataStatus;
  data['userNickname'] = entity.userNickname;
  data['promoterId'] = entity.promoterId;
  data['amapGeo'] = entity.amapGeo;
  data['statusAudit'] = entity.statusAudit;
  data['phone'] = entity.phone;
  data['albumBg'] = entity.albumBg;
  data['incharge'] = entity.incharge;
  data['shortName'] = entity.shortName;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['status'] = entity.status;
  data['template'] = entity.template;
  data['bg'] = entity.bg;
  data['openingTime'] = entity.openingTime;
  data['trialMerchant'] = entity.trialMerchant;
  data['albumBgReason'] = entity.albumBgReason;
  data['trialUltimate'] = entity.trialUltimate;
  data['hot'] = entity.hot;
  data['lookEachOther'] = entity.lookEachOther;
  data['userCode'] = entity.userCode;
  data['addrAudit'] = entity.addrAudit;
  data['products'] = entity.products?.map((v) => v.toJson())?.toList();
  data['eventNews'] = entity.eventNews;
  data['cardNum'] = entity.cardNum;
  data['statusName'] = entity.statusName;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['certified'] = entity.certified;
  data['headimgAudit'] = entity.headimgAudit;
  data['merchantProvince'] = entity.merchantProvince;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['services'] = entity.services?.map((v) => v.toJson())?.toList();
  data['introSrc'] = entity.introSrc;
  data['userId'] = entity.userId;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['headimgSrc'] = entity.headimgSrc;
  data['nameReason'] = entity.nameReason;
  data['merchantTypeAuditTime'] = entity.merchantTypeAuditTime;
  data['checkInType'] = entity.checkInType;
  data['openingTimeSrc'] = entity.openingTimeSrc;
  data['modifiedTime'] = entity.modifiedTime;
  data['merchantArea'] = entity.merchantArea;
  data['merchantCityIdSrc'] = entity.merchantCityIdSrc;
  data['phoneReason'] = entity.phoneReason;
  data['headimg'] = entity.headimg;
  data['introAudit'] = entity.introAudit;
  data['official'] = entity.official;
  data['channelType'] = entity.channelType;
  data['trial'] = entity.trial;
  data['reasonUrl'] = entity.reasonUrl;
  data['inchargePhoneSrc'] = entity.inchargePhoneSrc;
  data['isLive'] = entity.isLive;
  data['statusReason'] = entity.statusReason;
  data['checkProducts'] =
      entity.checkProducts?.map((v) => v.toJson())?.toList();
  data['natureSrc'] = entity.natureSrc;
  data['trialET'] = entity.trialET;
  data['bgReason'] = entity.bgReason;
  data['intro'] = entity.intro;
  data['tagCodeSrc'] = entity.tagCodeSrc;
  data['isFavorites'] = entity.isFavorites;
  data['natureReason'] = entity.natureReason;
  data['trialDemotionMerchant'] = entity.trialDemotionMerchant;
  data['lat'] = entity.lat;
  data['addrSrc'] = entity.addrSrc;
  data['merchantCity'] = entity.merchantCity?.toJson();
  data['ultimate'] = entity.ultimate;
  data['docsSrc'] = entity.docsSrc;
  data['trialChannel'] = entity.trialChannel;
  data['shortNameAudit'] = entity.shortNameAudit;
  data['shortNameReason'] = entity.shortNameReason;
  data['phoneAudit'] = entity.phoneAudit;
  data['tagCodeBigSrc'] = entity.tagCodeBigSrc;
  data['ultimateET'] = entity.ultimateET;
  data['bgUrlsSrc'] = entity.bgUrlsSrc;
  data['recordingUrl'] = entity.recordingUrl;
  data['name'] = entity.name;
  data['vr'] = entity.vr;
  data['albumBgSrc'] = entity.albumBgSrc;
  data['code'] = entity.code;
  data['distance'] = entity.distance;
  data['hidden'] = entity.hidden;
  data['bgUrls'] = entity.bgUrls;
  data['tagCodeReason'] = entity.tagCodeReason;
  data['channelET'] = entity.channelET;
  data['checkInST'] = entity.checkInST;
  data['tagNameBig'] = entity.tagNameBig;
  data['favoritesUserId'] = entity.favoritesUserId;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['shortNameSrc'] = entity.shortNameSrc;
  data['docsReason'] = entity.docsReason;
  data['natureAudit'] = entity.natureAudit;
  data['addr'] = entity.addr;
  data['merchantType'] = entity.merchantType;
  data['albumBgAudit'] = entity.albumBgAudit;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['headimgReason'] = entity.headimgReason;
  data['promoterCT'] = entity.promoterCT;
  data['liveDesc'] = entity.liveDesc;
  data['nature'] = entity.nature;
  data['inchargeSrc'] = entity.inchargeSrc;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['tagName'] = entity.tagName;
  data['userName'] = entity.userName;
  data['inchargePhoneAudit'] = entity.inchargePhoneAudit;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['userHeadimg'] = entity.userHeadimg;
  data['introReason'] = entity.introReason;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['inchargePhone'] = entity.inchargePhone;
  data['nameAudit'] = entity.nameAudit;
  data['lngSrc'] = entity.lngSrc;
  data['tagNameSrc'] = entity.tagNameSrc;
  data['offlinePayment'] = entity.offlinePayment;
  data['inchargeReason'] = entity.inchargeReason;
  data['nameSrc'] = entity.nameSrc;
  return data;
}

settleMerchantInfoAuditTemplatesFromJson(
    SettleMerchantInfoAuditTemplates data, Map<String, dynamic> json) {
  if (json['h5Url'] != null) {
    data.h5Url = json['h5Url'];
  }
  if (json['wxmlPage'] != null) {
    data.wxmlPage = json['wxmlPage'];
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'];
  }
  if (json['templateName'] != null) {
    data.templateName = json['templateName'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['templateCode'] != null) {
    data.templateCode = json['templateCode'].toString();
  }
  if (json['wxmlAppId'] != null) {
    data.wxmlAppId = json['wxmlAppId'];
  }
  if (json['free'] != null) {
    data.free = json['free'] is String
        ? int.tryParse(json['free'])
        : json['free'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> settleMerchantInfoAuditTemplatesToJson(
    SettleMerchantInfoAuditTemplates entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['h5Url'] = entity.h5Url;
  data['wxmlPage'] = entity.wxmlPage;
  data['modifiedTime'] = entity.modifiedTime;
  data['tagCode'] = entity.tagCode;
  data['templateName'] = entity.templateName;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['templateCode'] = entity.templateCode;
  data['wxmlAppId'] = entity.wxmlAppId;
  data['free'] = entity.free;
  data['status'] = entity.status;
  return data;
}

settleMerchantInfoAuditProductsFromJson(
    SettleMerchantInfoAuditProducts data, Map<String, dynamic> json) {
  if (json['checkTips'] != null) {
    data.checkTips = json['checkTips'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['checkHas'] != null) {
    data.checkHas = json['checkHas'] is String
        ? int.tryParse(json['checkHas'])
        : json['checkHas'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  return data;
}

Map<String, dynamic> settleMerchantInfoAuditProductsToJson(
    SettleMerchantInfoAuditProducts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['checkTips'] = entity.checkTips;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['checkHas'] = entity.checkHas;
  data['name'] = entity.name;
  data['createdTime'] = entity.createdTime;
  data['description'] = entity.description;
  data['id'] = entity.id;
  data['type'] = entity.type;
  return data;
}

settleMerchantInfoAuditServicesFromJson(
    SettleMerchantInfoAuditServices data, Map<String, dynamic> json) {
  if (json['timeST'] != null) {
    data.timeST = json['timeST'] is String
        ? int.tryParse(json['timeST'])
        : json['timeST'].toInt();
  }
  if (json['timeCheck'] != null) {
    data.timeCheck = json['timeCheck'] is String
        ? int.tryParse(json['timeCheck'])
        : json['timeCheck'].toInt();
  }
  if (json['timeUsed'] != null) {
    data.timeUsed = json['timeUsed'] is String
        ? double.tryParse(json['timeUsed'])
        : json['timeUsed'].toDouble();
  }
  if (json['serviceCode'] != null) {
    data.serviceCode = json['serviceCode'].toString();
  }
  if (json['accountType'] != null) {
    data.accountType = json['accountType'].toString();
  }
  if (json['serviceName'] != null) {
    data.serviceName = json['serviceName'].toString();
  }
  if (json['timeRest'] != null) {
    data.timeRest = json['timeRest'] is String
        ? double.tryParse(json['timeRest'])
        : json['timeRest'].toDouble();
  }
  if (json['timeET'] != null) {
    data.timeET = json['timeET'];
  }
  if (json['timeSum'] != null) {
    data.timeSum = json['timeSum'] is String
        ? double.tryParse(json['timeSum'])
        : json['timeSum'].toDouble();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['account'] != null) {
    data.account = json['account'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['timeUnit'] != null) {
    data.timeUnit = json['timeUnit'];
  }
  return data;
}

Map<String, dynamic> settleMerchantInfoAuditServicesToJson(
    SettleMerchantInfoAuditServices entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['timeST'] = entity.timeST;
  data['timeCheck'] = entity.timeCheck;
  data['timeUsed'] = entity.timeUsed;
  data['serviceCode'] = entity.serviceCode;
  data['accountType'] = entity.accountType;
  data['serviceName'] = entity.serviceName;
  data['timeRest'] = entity.timeRest;
  data['timeET'] = entity.timeET;
  data['timeSum'] = entity.timeSum;
  data['id'] = entity.id;
  data['account'] = entity.account;
  data['status'] = entity.status;
  data['timeUnit'] = entity.timeUnit;
  return data;
}

settleMerchantInfoAuditCheckProductsFromJson(
    SettleMerchantInfoAuditCheckProducts data, Map<String, dynamic> json) {
  if (json['checkTips'] != null) {
    data.checkTips = json['checkTips'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['checkHas'] != null) {
    data.checkHas = json['checkHas'] is String
        ? int.tryParse(json['checkHas'])
        : json['checkHas'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  return data;
}

Map<String, dynamic> settleMerchantInfoAuditCheckProductsToJson(
    SettleMerchantInfoAuditCheckProducts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['checkTips'] = entity.checkTips;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['checkHas'] = entity.checkHas;
  data['name'] = entity.name;
  data['createdTime'] = entity.createdTime;
  data['description'] = entity.description;
  data['id'] = entity.id;
  data['type'] = entity.type;
  return data;
}

settleMerchantInfoAuditMerchantCityFromJson(
    SettleMerchantInfoAuditMerchantCity data, Map<String, dynamic> json) {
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

Map<String, dynamic> settleMerchantInfoAuditMerchantCityToJson(
    SettleMerchantInfoAuditMerchantCity entity) {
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
