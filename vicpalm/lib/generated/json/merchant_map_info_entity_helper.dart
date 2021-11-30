import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_map_info_entity.dart';

merchantMapInfoFromJson(MerchantMapInfo data, Map<String, dynamic> json) {
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => MerchantMapItem().fromJson(v))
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
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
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
  return data;
}

Map<String, dynamic> merchantMapInfoToJson(MerchantMapInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  return data;
}

merchantMapItemFromJson(MerchantMapItem data, Map<String, dynamic> json) {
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
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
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
  if (json['certified'] != null) {
    data.certified = json['certified'] is String
        ? int.tryParse(json['certified'])
        : json['certified'].toInt();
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
  if (json['isLive'] != null) {
    data.isLive = json['isLive'] is String
        ? int.tryParse(json['isLive'])
        : json['isLive'].toInt();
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
    data.amapGeo = json['amapGeo'].toString();
  }
  if (json['eventNews'] != null) {
    data.eventNews = json['eventNews'];
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['mainStoreCode'] != null) {
    data.mainStoreCode = json['mainStoreCode'].toString();
  }
  if (json['chainName'] != null) {
    data.chainName = json['chainName'].toString();
  }
  if (json['chainSort'] != null) {
    data.chainSort = json['chainSort'] is String
        ? int.tryParse(json['chainSort'])
        : json['chainSort'].toInt();
  }
  if (json['branchStoreSelfStatus'] != null) {
    data.branchStoreSelfStatus = json['branchStoreSelfStatus'].toString();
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
        ? int.tryParse(json['official'])
        : json['official'].toInt();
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

Map<String, dynamic> merchantMapItemToJson(MerchantMapItem entity) {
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
  data['merchantCityId'] = entity.merchantCityId;
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['phone'] = entity.phone;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['addr'] = entity.addr;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['hot'] = entity.hot;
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
  data['liveDesc'] = entity.liveDesc;
  data['cardNum'] = entity.cardNum;
  data['amapGeo'] = entity.amapGeo;
  data['eventNews'] = entity.eventNews;
  data['userCode'] = entity.userCode;
  data['mainStoreCode'] = entity.mainStoreCode;
  data['chainName'] = entity.chainName;
  data['chainSort'] = entity.chainSort;
  data['branchStoreSelfStatus'] = entity.branchStoreSelfStatus;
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

merchantTempEntityFromJson(MerchantTempEntity data, Map<String, dynamic> json) {
  if (json['lnglat'] != null) {
    data.lnglat = MerchantTempLnglat().fromJson(json['lnglat']);
  }
  if (json['addressComponent'] != null) {
    data.addressComponent =
        MerchantTempAddressComponent().fromJson(json['addressComponent']);
  }
  if (json['formattedAddress'] != null) {
    data.formattedAddress = json['formattedAddress'].toString();
  }
  if (json['provincedata'] != null) {
    data.provincedata =
        MerchantTempProvincedata().fromJson(json['provincedata']);
  }
  if (json['citydata'] != null) {
    data.citydata = MerchantTempCitydata().fromJson(json['citydata']);
  }
  return data;
}

Map<String, dynamic> merchantTempEntityToJson(MerchantTempEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['lnglat'] = entity.lnglat?.toJson();
  data['addressComponent'] = entity.addressComponent?.toJson();
  data['formattedAddress'] = entity.formattedAddress;
  data['provincedata'] = entity.provincedata?.toJson();
  data['citydata'] = entity.citydata?.toJson();
  return data;
}

merchantTempLnglatFromJson(MerchantTempLnglat data, Map<String, dynamic> json) {
  if (json['Q'] != null) {
    data.q =
        json['Q'] is String ? double.tryParse(json['Q']) : json['Q'].toDouble();
  }
  if (json['R'] != null) {
    data.r =
        json['R'] is String ? double.tryParse(json['R']) : json['R'].toDouble();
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
  return data;
}

Map<String, dynamic> merchantTempLnglatToJson(MerchantTempLnglat entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['Q'] = entity.q;
  data['R'] = entity.r;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  return data;
}

merchantTempAddressComponentFromJson(
    MerchantTempAddressComponent data, Map<String, dynamic> json) {
  if (json['citycode'] != null) {
    data.citycode = json['citycode'].toString();
  }
  if (json['adcode'] != null) {
    data.adcode = json['adcode'].toString();
  }
  if (json['businessAreas'] != null) {
    data.businessAreas = (json['businessAreas'] as List)
        .map((v) => MerchantTempAddressComponentBusinessAreas().fromJson(v))
        .toList();
  }
  if (json['neighborhoodType'] != null) {
    data.neighborhoodType = json['neighborhoodType'].toString();
  }
  if (json['neighborhood'] != null) {
    data.neighborhood = json['neighborhood'].toString();
  }
  if (json['building'] != null) {
    data.building = json['building'].toString();
  }
  if (json['buildingType'] != null) {
    data.buildingType = json['buildingType'].toString();
  }
  if (json['street'] != null) {
    data.street = json['street'].toString();
  }
  if (json['streetNumber'] != null) {
    data.streetNumber = json['streetNumber'].toString();
  }
  if (json['country'] != null) {
    data.country = json['country'].toString();
  }
  if (json['province'] != null) {
    data.province = json['province'].toString();
  }
  if (json['city'] != null) {
    data.city = json['city'].toString();
  }
  if (json['district'] != null) {
    data.district = json['district'].toString();
  }
  if (json['township'] != null) {
    data.township = json['township'].toString();
  }
  return data;
}

Map<String, dynamic> merchantTempAddressComponentToJson(
    MerchantTempAddressComponent entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['citycode'] = entity.citycode;
  data['adcode'] = entity.adcode;
  data['businessAreas'] =
      entity.businessAreas?.map((v) => v.toJson())?.toList();
  data['neighborhoodType'] = entity.neighborhoodType;
  data['neighborhood'] = entity.neighborhood;
  data['building'] = entity.building;
  data['buildingType'] = entity.buildingType;
  data['street'] = entity.street;
  data['streetNumber'] = entity.streetNumber;
  data['country'] = entity.country;
  data['province'] = entity.province;
  data['city'] = entity.city;
  data['district'] = entity.district;
  data['township'] = entity.township;
  return data;
}

merchantTempAddressComponentBusinessAreasFromJson(
    MerchantTempAddressComponentBusinessAreas data, Map<String, dynamic> json) {
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['location'] != null) {
    data.location = MerchantTempAddressComponentBusinessAreasLocation()
        .fromJson(json['location']);
  }
  return data;
}

Map<String, dynamic> merchantTempAddressComponentBusinessAreasToJson(
    MerchantTempAddressComponentBusinessAreas entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['location'] = entity.location?.toJson();
  return data;
}

merchantTempAddressComponentBusinessAreasLocationFromJson(
    MerchantTempAddressComponentBusinessAreasLocation data,
    Map<String, dynamic> json) {
  if (json['Q'] != null) {
    data.q =
        json['Q'] is String ? double.tryParse(json['Q']) : json['Q'].toDouble();
  }
  if (json['R'] != null) {
    data.r =
        json['R'] is String ? double.tryParse(json['R']) : json['R'].toDouble();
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
  return data;
}

Map<String, dynamic> merchantTempAddressComponentBusinessAreasLocationToJson(
    MerchantTempAddressComponentBusinessAreasLocation entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['Q'] = entity.q;
  data['R'] = entity.r;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  return data;
}

merchantTempProvincedataFromJson(
    MerchantTempProvincedata data, Map<String, dynamic> json) {
  if (json['adcode'] != null) {
    data.adcode = json['adcode'].toString();
  }
  if (json['center'] != null) {
    data.center = MerchantTempProvincedataCenter().fromJson(json['center']);
  }
  if (json['level'] != null) {
    data.level = json['level'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  return data;
}

Map<String, dynamic> merchantTempProvincedataToJson(
    MerchantTempProvincedata entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['adcode'] = entity.adcode;
  data['center'] = entity.center?.toJson();
  data['level'] = entity.level;
  data['name'] = entity.name;
  return data;
}

merchantTempProvincedataCenterFromJson(
    MerchantTempProvincedataCenter data, Map<String, dynamic> json) {
  if (json['Q'] != null) {
    data.q =
        json['Q'] is String ? double.tryParse(json['Q']) : json['Q'].toDouble();
  }
  if (json['R'] != null) {
    data.r =
        json['R'] is String ? double.tryParse(json['R']) : json['R'].toDouble();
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
  return data;
}

Map<String, dynamic> merchantTempProvincedataCenterToJson(
    MerchantTempProvincedataCenter entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['Q'] = entity.q;
  data['R'] = entity.r;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  return data;
}

merchantTempCitydataFromJson(
    MerchantTempCitydata data, Map<String, dynamic> json) {
  if (json['adcode'] != null) {
    data.adcode = json['adcode'].toString();
  }
  if (json['center'] != null) {
    data.center = MerchantTempCitydataCenter().fromJson(json['center']);
  }
  if (json['level'] != null) {
    data.level = json['level'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  return data;
}

Map<String, dynamic> merchantTempCitydataToJson(MerchantTempCitydata entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['adcode'] = entity.adcode;
  data['center'] = entity.center?.toJson();
  data['level'] = entity.level;
  data['name'] = entity.name;
  return data;
}

merchantTempCitydataCenterFromJson(
    MerchantTempCitydataCenter data, Map<String, dynamic> json) {
  if (json['Q'] != null) {
    data.q =
        json['Q'] is String ? double.tryParse(json['Q']) : json['Q'].toDouble();
  }
  if (json['R'] != null) {
    data.r =
        json['R'] is String ? double.tryParse(json['R']) : json['R'].toDouble();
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
  return data;
}

Map<String, dynamic> merchantTempCitydataCenterToJson(
    MerchantTempCitydataCenter entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['Q'] = entity.q;
  data['R'] = entity.r;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  return data;
}
