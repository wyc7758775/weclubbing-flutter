import 'package:com_weclubbing_vicpalm/routes/merchant/models/benchmark_entity.dart';

benchmarkEntityFromJson(BenchmarkEntity data, Map<String, dynamic> json) {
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
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['promoterId'] != null) {
    data.promoterId = json['promoterId'].toString();
  }
  if (json['promoterCT'] != null) {
    data.promoterCT = json['promoterCT'] is String
        ? double.tryParse(json['promoterCT'])
        : json['promoterCT'].toDouble();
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
    data.openingTime = json['openingTime'].toString();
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
  if (json['certified'] != null) {
    data.certified = json['certified'] is String
        ? double.tryParse(json['certified'])
        : json['certified'].toDouble();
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
    data.isLive = json['isLive'] is String
        ? double.tryParse(json['isLive'])
        : json['isLive'].toDouble();
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'].toString();
  }
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? double.tryParse(json['cardNum'])
        : json['cardNum'].toDouble();
  }
  if (json['eventNews'] != null) {
    data.eventNews = json['eventNews'];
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
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? double.tryParse(json['channel'])
        : json['channel'].toDouble();
  }
  return data;
}

Map<String, dynamic> benchmarkEntityToJson(BenchmarkEntity entity) {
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
  data['nature'] = entity.nature;
  data['incharge'] = entity.incharge;
  data['inchargePhone'] = entity.inchargePhone;
  data['headimg'] = entity.headimg;
  data['certified'] = entity.certified;
  data['offlinePayment'] = entity.offlinePayment;
  data['trial'] = entity.trial;
  data['trialMerchant'] = entity.trialMerchant;
  data['trialChannel'] = entity.trialChannel;
  data['trialUltimate'] = entity.trialUltimate;
  data['trialDemotionMerchant'] = entity.trialDemotionMerchant;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['isLive'] = entity.isLive;
  data['recordingUrl'] = entity.recordingUrl;
  data['cardNum'] = entity.cardNum;
  data['eventNews'] = entity.eventNews;
  data['statusName'] = entity.statusName;
  data['natureName'] = entity.natureName;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['official'] = entity.official;
  data['channelET'] = entity.channelET;
  data['ultimateET'] = entity.ultimateET;
  data['ultimate'] = entity.ultimate;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['channel'] = entity.channel;
  return data;
}
