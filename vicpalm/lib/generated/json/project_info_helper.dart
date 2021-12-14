import 'package:com_weclubbing_vicpalm/routes/real_estate/models/project_info.dart';

projectInfoFromJson(ProjectInfo data, Map<String, dynamic> json) {
  if (json['originalEventCode'] != null) {
    data.originalEventCode = json['originalEventCode'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['sharePlay'] != null) {
    data.sharePlay = json['sharePlay'];
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['isTimeoutReaded'] != null) {
    data.isTimeoutReaded = json['isTimeoutReaded'] is String
        ? int.tryParse(json['isTimeoutReaded'])
        : json['isTimeoutReaded'].toInt();
  }
  if (json['isVideoPublish'] != null) {
    data.isVideoPublish = json['isVideoPublish'];
  }
  if (json['isDraftReaded'] != null) {
    data.isDraftReaded = json['isDraftReaded'] is String
        ? int.tryParse(json['isDraftReaded'])
        : json['isDraftReaded'].toInt();
  }
  if (json['allowPay'] != null) {
    data.allowPay = json['allowPay'].toString();
  }
  if (json['minReferencePrice'] != null) {
    data.minReferencePrice = json['minReferencePrice'] is String
        ? int.tryParse(json['minReferencePrice'])
        : json['minReferencePrice'].toInt();
  }
  if (json['trackUserInfo'] != null) {
    data.trackUserInfo = json['trackUserInfo'];
  }
  if (json['areaName'] != null) {
    data.areaName = json['areaName'];
  }
  if (json['draft'] != null) {
    data.draft = json['draft'] is String
        ? int.tryParse(json['draft'])
        : json['draft'].toInt();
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
  if (json['currentUserIsEventStoreVip'] != null) {
    data.currentUserIsEventStoreVip =
        json['currentUserIsEventStoreVip'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['allowCoupon'] != null) {
    data.allowCoupon = json['allowCoupon'].toString();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['onshelf'] != null) {
    data.onshelf = ProjectInfoOnshelf().fromJson(json['onshelf']);
  }
  if (json['addressType'] != null) {
    data.addressType = json['addressType'].toString();
  }
  if (json['merchant'] != null) {
    data.merchant = ProjectInfoMerchant().fromJson(json['merchant']);
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['version'] != null) {
    data.version = json['version'] is String
        ? int.tryParse(json['version'])
        : json['version'].toInt();
  }
  if (json['linkman'] != null) {
    data.linkman = json['linkman'];
  }
  if (json['tags'] != null) {
    data.tags =
        (json['tags'] as List).map((v) => v.toString()).toList().cast<String>();
  }
  if (json['myVipIntegralValue'] != null) {
    data.myVipIntegralValue = json['myVipIntegralValue'] is String
        ? int.tryParse(json['myVipIntegralValue'])
        : json['myVipIntegralValue'].toInt();
  }
  if (json['areaCode'] != null) {
    data.areaCode = json['areaCode'];
  }
  if (json['estateEventInfo'] != null) {
    data.estateEventInfo = json['estateEventInfo'];
  }
  if (json['phone'] != null) {
    data.phone = json['phone'];
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['provinceName'] != null) {
    data.provinceName = json['provinceName'];
  }
  if (json['productTypeCode'] != null) {
    data.productTypeCode = json['productTypeCode'];
  }
  if (json['resPurchased'] != null) {
    data.resPurchased = json['resPurchased'] is String
        ? int.tryParse(json['resPurchased'])
        : json['resPurchased'].toInt();
  }
  if (json['newsInfo'] != null) {
    data.newsInfo = json['newsInfo'];
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'];
  }
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  if (json['travelEventType'] != null) {
    data.travelEventType = json['travelEventType'];
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'];
  }
  if (json['originalEventProducts'] != null) {
    data.originalEventProducts = (json['originalEventProducts'] as List)
        .map((v) => ProjectInfoOriginalEventProducts().fromJson(v))
        .toList();
  }
  if (json['discountPrice'] != null) {
    data.discountPrice = json['discountPrice'] is String
        ? int.tryParse(json['discountPrice'])
        : json['discountPrice'].toInt();
  }
  if (json['description'] != null) {
    data.description = json['description'];
  }
  if (json['travelEventTypeName'] != null) {
    data.travelEventTypeName = json['travelEventTypeName'];
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['total'] != null) {
    data.total = json['total'] is String
        ? int.tryParse(json['total'])
        : json['total'].toInt();
  }
  if (json['attendNum'] != null) {
    data.attendNum = json['attendNum'] is String
        ? int.tryParse(json['attendNum'])
        : json['attendNum'].toInt();
  }
  if (json['favoritesUserId'] != null) {
    data.favoritesUserId = json['favoritesUserId'].toString();
  }
  if (json['cityName'] != null) {
    data.cityName = json['cityName'];
  }
  if (json['street'] != null) {
    data.street = json['street'];
  }
  if (json['isVipStore'] != null) {
    data.isVipStore = json['isVipStore'].toString();
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? int.tryParse(json['startTime'])
        : json['startTime'].toInt();
  }
  if (json['fileJsonObj'] != null) {
    data.fileJsonObj = ProjectInfoFileJsonObj().fromJson(json['fileJsonObj']);
  }
  if (json['orderEventActivityVO'] != null) {
    data.orderEventActivityVO = json['orderEventActivityVO'];
  }
  if (json['product'] != null) {
    data.product = ProjectInfoProduct().fromJson(json['product']);
  }
  if (json['address'] != null) {
    data.address = json['address'];
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'] is String
        ? int.tryParse(json['createdUserId'])
        : json['createdUserId'].toInt();
  }
  if (json['addressTypeEnum'] != null) {
    data.addressTypeEnum = json['addressTypeEnum'].toString();
  }
  if (json['introduce'] != null) {
    data.introduce = json['introduce'].toString();
  }
  if (json['provinceCode'] != null) {
    data.provinceCode = json['provinceCode'];
  }
  if (json['eventSales'] != null) {
    data.eventSales = json['eventSales'];
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['categoryCodes'] != null) {
    data.categoryCodes =
        (json['categoryCodes'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['estateEventCodes'] != null) {
    data.estateEventCodes = json['estateEventCodes'];
  }
  if (json['showStorePhone'] != null) {
    data.showStorePhone = json['showStorePhone'] is String
        ? int.tryParse(json['showStorePhone'])
        : json['showStorePhone'].toInt();
  }
  if (json['currentAuditEventSub'] != null) {
    data.currentAuditEventSub = json['currentAuditEventSub'];
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['showStorePhoneEnum'] != null) {
    data.showStorePhoneEnum = json['showStorePhoneEnum'].toString();
  }
  if (json['addressTypeName'] != null) {
    data.addressTypeName = json['addressTypeName'].toString();
  }
  if (json['endTime'] != null) {
    data.endTime = json['endTime'] is String
        ? int.tryParse(json['endTime'])
        : json['endTime'].toInt();
  }
  if (json['discounPriceYuan'] != null) {
    data.discounPriceYuan = json['discounPriceYuan'] is String
        ? double.tryParse(json['discounPriceYuan'])
        : json['discounPriceYuan'].toDouble();
  }
  return data;
}

Map<String, dynamic> projectInfoToJson(ProjectInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['originalEventCode'] = entity.originalEventCode;
  data['modifiedTime'] = entity.modifiedTime;
  data['sharePlay'] = entity.sharePlay;
  data['tagCode'] = entity.tagCode;
  data['num'] = entity.num;
  data['memo'] = entity.memo;
  data['isTimeoutReaded'] = entity.isTimeoutReaded;
  data['isVideoPublish'] = entity.isVideoPublish;
  data['isDraftReaded'] = entity.isDraftReaded;
  data['allowPay'] = entity.allowPay;
  data['minReferencePrice'] = entity.minReferencePrice;
  data['trackUserInfo'] = entity.trackUserInfo;
  data['areaName'] = entity.areaName;
  data['draft'] = entity.draft;
  data['createdTime'] = entity.createdTime;
  data['isFavorites'] = entity.isFavorites;
  data['currentUserIsEventStoreVip'] = entity.currentUserIsEventStoreVip;
  data['id'] = entity.id;
  data['stock'] = entity.stock;
  data['allowCoupon'] = entity.allowCoupon;
  data['lat'] = entity.lat;
  data['fileJson'] = entity.fileJson;
  data['typeCodeName'] = entity.typeCodeName;
  data['lng'] = entity.lng;
  data['onshelf'] = entity.onshelf?.toJson();
  data['addressType'] = entity.addressType;
  data['merchant'] = entity.merchant?.toJson();
  data['sort'] = entity.sort;
  data['version'] = entity.version;
  data['linkman'] = entity.linkman;
  data['tags'] = entity.tags;
  data['myVipIntegralValue'] = entity.myVipIntegralValue;
  data['areaCode'] = entity.areaCode;
  data['estateEventInfo'] = entity.estateEventInfo;
  data['phone'] = entity.phone;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['provinceName'] = entity.provinceName;
  data['productTypeCode'] = entity.productTypeCode;
  data['resPurchased'] = entity.resPurchased;
  data['newsInfo'] = entity.newsInfo;
  data['status'] = entity.status;
  data['storeCode'] = entity.storeCode;
  data['code'] = entity.code;
  data['distance'] = entity.distance;
  data['statusStr'] = entity.statusStr;
  data['travelEventType'] = entity.travelEventType;
  data['cityCode'] = entity.cityCode;
  data['originalEventProducts'] =
      entity.originalEventProducts?.map((v) => v.toJson())?.toList();
  data['discountPrice'] = entity.discountPrice;
  data['description'] = entity.description;
  data['travelEventTypeName'] = entity.travelEventTypeName;
  data['hot'] = entity.hot;
  data['title'] = entity.title;
  data['total'] = entity.total;
  data['attendNum'] = entity.attendNum;
  data['favoritesUserId'] = entity.favoritesUserId;
  data['cityName'] = entity.cityName;
  data['street'] = entity.street;
  data['isVipStore'] = entity.isVipStore;
  data['startTime'] = entity.startTime;
  data['fileJsonObj'] = entity.fileJsonObj?.toJson();
  data['orderEventActivityVO'] = entity.orderEventActivityVO;
  data['product'] = entity.product?.toJson();
  data['address'] = entity.address;
  data['createdUserId'] = entity.createdUserId;
  data['addressTypeEnum'] = entity.addressTypeEnum;
  data['introduce'] = entity.introduce;
  data['provinceCode'] = entity.provinceCode;
  data['eventSales'] = entity.eventSales;
  data['tagName'] = entity.tagName;
  data['categoryCodes'] = entity.categoryCodes;
  data['url'] = entity.url;
  data['typeCode'] = entity.typeCode;
  data['productCode'] = entity.productCode;
  data['estateEventCodes'] = entity.estateEventCodes;
  data['showStorePhone'] = entity.showStorePhone;
  data['currentAuditEventSub'] = entity.currentAuditEventSub;
  data['onshelfCode'] = entity.onshelfCode;
  data['showStorePhoneEnum'] = entity.showStorePhoneEnum;
  data['addressTypeName'] = entity.addressTypeName;
  data['endTime'] = entity.endTime;
  data['discounPriceYuan'] = entity.discounPriceYuan;
  return data;
}

projectInfoOnshelfFromJson(ProjectInfoOnshelf data, Map<String, dynamic> json) {
  if (json['stockChanged'] != null) {
    data.stockChanged = json['stockChanged'] is String
        ? int.tryParse(json['stockChanged'])
        : json['stockChanged'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'];
  }
  if (json['eventType'] != null) {
    data.eventType = json['eventType'] is String
        ? int.tryParse(json['eventType'])
        : json['eventType'].toInt();
  }
  if (json['priceChanged'] != null) {
    data.priceChanged = json['priceChanged'] is String
        ? int.tryParse(json['priceChanged'])
        : json['priceChanged'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['onshelfSkus'] != null) {
    data.onshelfSkus = (json['onshelfSkus'] as List)
        .map((v) => ProjectInfoOnshelfOnshelfSkus().fromJson(v))
        .toList();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? int.tryParse(json['startTime'])
        : json['startTime'].toInt();
  }
  if (json['endTime'] != null) {
    data.endTime = json['endTime'] is String
        ? int.tryParse(json['endTime'])
        : json['endTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  return data;
}

Map<String, dynamic> projectInfoOnshelfToJson(ProjectInfoOnshelf entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['stockChanged'] = entity.stockChanged;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['statusStr'] = entity.statusStr;
  data['description'] = entity.description;
  data['eventType'] = entity.eventType;
  data['priceChanged'] = entity.priceChanged;
  data['url'] = entity.url;
  data['productCode'] = entity.productCode;
  data['onshelfSkus'] = entity.onshelfSkus?.map((v) => v.toJson())?.toList();
  data['name'] = entity.name;
  data['createdTime'] = entity.createdTime;
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['storeCode'] = entity.storeCode;
  return data;
}

projectInfoOnshelfOnshelfSkusFromJson(
    ProjectInfoOnshelfOnshelfSkus data, Map<String, dynamic> json) {
  if (json['stockChanged'] != null) {
    data.stockChanged = json['stockChanged'] is String
        ? int.tryParse(json['stockChanged'])
        : json['stockChanged'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['priceLastVer'] != null) {
    data.priceLastVer = json['priceLastVer'] is String
        ? int.tryParse(json['priceLastVer'])
        : json['priceLastVer'].toInt();
  }
  if (json['priceChanged'] != null) {
    data.priceChanged = json['priceChanged'] is String
        ? int.tryParse(json['priceChanged'])
        : json['priceChanged'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'];
  }
  if (json['stockLastVer'] != null) {
    data.stockLastVer = json['stockLastVer'] is String
        ? int.tryParse(json['stockLastVer'])
        : json['stockLastVer'].toInt();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'].toString();
  }
  if (json['properties'] != null) {
    data.properties = json['properties'].toString();
  }
  if (json['newsInfo'] != null) {
    data.newsInfo = json['newsInfo'];
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  return data;
}

Map<String, dynamic> projectInfoOnshelfOnshelfSkusToJson(
    ProjectInfoOnshelfOnshelfSkus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['stockChanged'] = entity.stockChanged;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['priceLastVer'] = entity.priceLastVer;
  data['priceChanged'] = entity.priceChanged;
  data['url'] = entity.url;
  data['stockLastVer'] = entity.stockLastVer;
  data['productCode'] = entity.productCode;
  data['onshelfCode'] = entity.onshelfCode;
  data['price'] = entity.price;
  data['name'] = entity.name;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['priceYuan'] = entity.priceYuan;
  data['properties'] = entity.properties;
  data['newsInfo'] = entity.newsInfo;
  data['status'] = entity.status;
  data['storeCode'] = entity.storeCode;
  return data;
}

projectInfoMerchantFromJson(
    ProjectInfoMerchant data, Map<String, dynamic> json) {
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
  if (json['trial'] != null) {
    data.trial = json['trial'] is String
        ? int.tryParse(json['trial'])
        : json['trial'].toInt();
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
  }
  if (json['reasonUrl'] != null) {
    data.reasonUrl = json['reasonUrl'];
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
    data.intro = json['intro'].toString();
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
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['merchantCity'] != null) {
    data.merchantCity =
        ProjectInfoMerchantMerchantCity().fromJson(json['merchantCity']);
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
    data.albumBg = json['albumBg'];
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['incharge'] != null) {
    data.incharge = json['incharge'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
  }
  if (json['vr'] != null) {
    data.vr = json['vr'].toString();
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
  if (json['liveDesc'] != null) {
    data.liveDesc = json['liveDesc'].toString();
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince = ProjectInfoMerchantMerchantProvince()
        .fromJson(json['merchantProvince']);
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['trialDemotionChannel'] != null) {
    data.trialDemotionChannel = json['trialDemotionChannel'] is String
        ? int.tryParse(json['trialDemotionChannel'])
        : json['trialDemotionChannel'].toInt();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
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
    data.inchargePhone = json['inchargePhone'].toString();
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

Map<String, dynamic> projectInfoMerchantToJson(ProjectInfoMerchant entity) {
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
  data['trial'] = entity.trial;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['reasonUrl'] = entity.reasonUrl;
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
  data['lng'] = entity.lng;
  data['merchantCity'] = entity.merchantCity?.toJson();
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
  data['hiddenPhone'] = entity.hiddenPhone;
  data['status'] = entity.status;
  data['template'] = entity.template;
  data['code'] = entity.code;
  data['distance'] = entity.distance;
  data['hidden'] = entity.hidden;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['openingTime'] = entity.openingTime;
  data['trialMerchant'] = entity.trialMerchant;
  data['trialUltimate'] = entity.trialUltimate;
  data['hot'] = entity.hot;
  data['lookEachOther'] = entity.lookEachOther;
  data['userCode'] = entity.userCode;
  data['eventNews'] = entity.eventNews;
  data['cardNum'] = entity.cardNum;
  data['channelET'] = entity.channelET;
  data['checkInST'] = entity.checkInST;
  data['tagNameBig'] = entity.tagNameBig;
  data['favoritesUserId'] = entity.favoritesUserId;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['statusName'] = entity.statusName;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['certified'] = entity.certified;
  data['addr'] = entity.addr;
  data['merchantType'] = entity.merchantType;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['promoterCT'] = entity.promoterCT;
  data['liveDesc'] = entity.liveDesc;
  data['nature'] = entity.nature;
  data['merchantProvince'] = entity.merchantProvince?.toJson();
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['tagName'] = entity.tagName;
  data['userName'] = entity.userName;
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

projectInfoMerchantMerchantCityFromJson(
    ProjectInfoMerchantMerchantCity data, Map<String, dynamic> json) {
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

Map<String, dynamic> projectInfoMerchantMerchantCityToJson(
    ProjectInfoMerchantMerchantCity entity) {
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

projectInfoMerchantMerchantProvinceFromJson(
    ProjectInfoMerchantMerchantProvince data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'];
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
    data.cityCode = json['cityCode'];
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
    data.orderCode = json['orderCode'];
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

Map<String, dynamic> projectInfoMerchantMerchantProvinceToJson(
    ProjectInfoMerchantMerchantProvince entity) {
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

projectInfoOriginalEventProductsFromJson(
    ProjectInfoOriginalEventProducts data, Map<String, dynamic> json) {
  if (json['originalEventCode'] != null) {
    data.originalEventCode = json['originalEventCode'].toString();
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
  }
  if (json['referencePrice'] != null) {
    data.referencePrice = json['referencePrice'] is String
        ? int.tryParse(json['referencePrice'])
        : json['referencePrice'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['discountPrice'] != null) {
    data.discountPrice = json['discountPrice'] is String
        ? int.tryParse(json['discountPrice'])
        : json['discountPrice'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  return data;
}

Map<String, dynamic> projectInfoOriginalEventProductsToJson(
    ProjectInfoOriginalEventProducts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['originalEventCode'] = entity.originalEventCode;
  data['skuProperties'] = entity.skuProperties;
  data['referencePrice'] = entity.referencePrice;
  data['code'] = entity.code;
  data['onshelfCode'] = entity.onshelfCode;
  data['discountPrice'] = entity.discountPrice;
  data['id'] = entity.id;
  return data;
}

projectInfoFileJsonObjFromJson(
    ProjectInfoFileJsonObj data, Map<String, dynamic> json) {
  if (json['illustration'] != null) {
    data.illustration = (json['illustration'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> projectInfoFileJsonObjToJson(
    ProjectInfoFileJsonObj entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['illustration'] = entity.illustration;
  return data;
}

projectInfoProductFromJson(ProjectInfoProduct data, Map<String, dynamic> json) {
  if (json['expandModuleJson'] != null) {
    data.expandModuleJson = json['expandModuleJson'];
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['orderLogisticsTemple'] != null) {
    data.orderLogisticsTemple = json['orderLogisticsTemple'];
  }
  if (json['returnAble'] != null) {
    data.returnAble = json['returnAble'] is String
        ? int.tryParse(json['returnAble'])
        : json['returnAble'].toInt();
  }
  if (json['estateType'] != null) {
    data.estateType = json['estateType'];
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['estateSellingPriceType'] != null) {
    data.estateSellingPriceType = json['estateSellingPriceType'] is String
        ? int.tryParse(json['estateSellingPriceType'])
        : json['estateSellingPriceType'].toInt();
  }
  if (json['tagJson'] != null) {
    data.tagJson = json['tagJson'];
  }
  if (json['autoFinishTime'] != null) {
    data.autoFinishTime = json['autoFinishTime'] is String
        ? int.tryParse(json['autoFinishTime'])
        : json['autoFinishTime'].toInt();
  }
  if (json['estatePrice'] != null) {
    data.estatePrice = json['estatePrice'];
  }
  if (json['projectType'] != null) {
    data.projectType = json['projectType'];
  }
  if (json['estateUnitDesc'] != null) {
    data.estateUnitDesc = json['estateUnitDesc'];
  }
  if (json['isDraftReaded'] != null) {
    data.isDraftReaded = json['isDraftReaded'] is String
        ? int.tryParse(json['isDraftReaded'])
        : json['isDraftReaded'].toInt();
  }
  if (json['currentAuditProductSub'] != null) {
    data.currentAuditProductSub = json['currentAuditProductSub'];
  }
  if (json['logistictempCode'] != null) {
    data.logistictempCode = json['logistictempCode'];
  }
  if (json['createdUserName'] != null) {
    data.createdUserName = json['createdUserName'];
  }
  if (json['estateAddress'] != null) {
    data.estateAddress = json['estateAddress'];
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['draft'] != null) {
    data.draft = json['draft'] is String
        ? int.tryParse(json['draft'])
        : json['draft'].toInt();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['autoDrawback'] != null) {
    data.autoDrawback = json['autoDrawback'] is String
        ? int.tryParse(json['autoDrawback'])
        : json['autoDrawback'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['estateEditAddr'] != null) {
    data.estateEditAddr = json['estateEditAddr'];
  }
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['estateLat'] != null) {
    data.estateLat = json['estateLat'];
  }
  if (json['estateProductInfo'] != null) {
    data.estateProductInfo = json['estateProductInfo'];
  }
  if (json['agented'] != null) {
    data.agented = json['agented'];
  }
  if (json['estateLng'] != null) {
    data.estateLng = json['estateLng'];
  }
  if (json['orderRealEstateAttach'] != null) {
    data.orderRealEstateAttach = ProjectInfoProductOrderRealEstateAttach()
        .fromJson(json['orderRealEstateAttach']);
  }
  if (json['returnAbleEnum'] != null) {
    data.returnAbleEnum = json['returnAbleEnum'].toString();
  }
  if (json['extendInfo'] != null) {
    data.extendInfo = json['extendInfo'];
  }
  if (json['estateBuildingArea'] != null) {
    data.estateBuildingArea = json['estateBuildingArea'];
  }
  if (json['qualification'] != null) {
    data.qualification = json['qualification'];
  }
  if (json['onshelfNum'] != null) {
    data.onshelfNum = json['onshelfNum'] is String
        ? int.tryParse(json['onshelfNum'])
        : json['onshelfNum'].toInt();
  }
  if (json['unit'] != null) {
    data.unit = json['unit'];
  }
  if (json['sourceType'] != null) {
    data.sourceType = json['sourceType'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['isLockInrewardBonus'] != null) {
    data.isLockInrewardBonus = json['isLockInrewardBonus'] is String
        ? int.tryParse(json['isLockInrewardBonus'])
        : json['isLockInrewardBonus'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['orderRealEstateTags'] != null) {
    data.orderRealEstateTags = json['orderRealEstateTags'];
  }
  if (json['skus'] != null) {
    data.skus = (json['skus'] as List)
        .map((v) => ProjectInfoProductSkus().fromJson(v))
        .toList();
  }
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'];
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['travelEventType'] != null) {
    data.travelEventType = json['travelEventType'];
  }
  if (json['estateIsNegotiable'] != null) {
    data.estateIsNegotiable = json['estateIsNegotiable'] is String
        ? int.tryParse(json['estateIsNegotiable'])
        : json['estateIsNegotiable'].toInt();
  }
  if (json['estateStatus'] != null) {
    data.estateStatus = json['estateStatus'] is String
        ? int.tryParse(json['estateStatus'])
        : json['estateStatus'].toInt();
  }
  if (json['sourceTypeName'] != null) {
    data.sourceTypeName = json['sourceTypeName'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'];
  }
  if (json['isLockSku'] != null) {
    data.isLockSku = json['isLockSku'] is String
        ? int.tryParse(json['isLockSku'])
        : json['isLockSku'].toInt();
  }
  if (json['estateCity'] != null) {
    data.estateCity = json['estateCity'];
  }
  if (json['estateMerchantCode'] != null) {
    data.estateMerchantCode = json['estateMerchantCode'];
  }
  if (json['autoAgent'] != null) {
    data.autoAgent = json['autoAgent'] is String
        ? int.tryParse(json['autoAgent'])
        : json['autoAgent'].toInt();
  }
  if (json['orderRealEstateSurroundingInfos'] != null) {
    data.orderRealEstateSurroundingInfos =
        json['orderRealEstateSurroundingInfos'];
  }
  if (json['agentNum'] != null) {
    data.agentNum = json['agentNum'] is String
        ? int.tryParse(json['agentNum'])
        : json['agentNum'].toInt();
  }
  if (json['skuName'] != null) {
    data.skuName = json['skuName'];
  }
  if (json['agentUnreaded'] != null) {
    data.agentUnreaded = json['agentUnreaded'] is String
        ? int.tryParse(json['agentUnreaded'])
        : json['agentUnreaded'].toInt();
  }
  if (json['numPerUser'] != null) {
    data.numPerUser = json['numPerUser'] is String
        ? int.tryParse(json['numPerUser'])
        : json['numPerUser'].toInt();
  }
  if (json['unitInfoJson'] != null) {
    data.unitInfoJson = json['unitInfoJson'];
  }
  if (json['estateCoverImg'] != null) {
    data.estateCoverImg = json['estateCoverImg'];
  }
  if (json['propertyType'] != null) {
    data.propertyType = json['propertyType'];
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['orderRealEstateUnitInfos'] != null) {
    data.orderRealEstateUnitInfos = json['orderRealEstateUnitInfos'];
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? int.tryParse(json['startTime'])
        : json['startTime'].toInt();
  }
  if (json['attach'] != null) {
    data.attach = json['attach'];
  }
  if (json['delayHours'] != null) {
    data.delayHours = json['delayHours'] is String
        ? int.tryParse(json['delayHours'])
        : json['delayHours'].toInt();
  }
  if (json['estatePanoramicUrl'] != null) {
    data.estatePanoramicUrl = json['estatePanoramicUrl'];
  }
  if (json['fileJsonObj'] != null) {
    data.fileJsonObj =
        ProjectInfoProductFileJsonObj().fromJson(json['fileJsonObj']);
  }
  if (json['autoAgentEnum'] != null) {
    data.autoAgentEnum = json['autoAgentEnum'].toString();
  }
  if (json['orderRealEstateExpandModules'] != null) {
    data.orderRealEstateExpandModules = json['orderRealEstateExpandModules'];
  }
  if (json['variables'] != null) {
    data.variables =
        (json['variables'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'] is String
        ? int.tryParse(json['createdUserId'])
        : json['createdUserId'].toInt();
  }
  if (json['estateTitle'] != null) {
    data.estateTitle = json['estateTitle'];
  }
  if (json['introduce'] != null) {
    data.introduce = json['introduce'].toString();
  }
  if (json['store'] != null) {
    data.store = ProjectInfoProductStore().fromJson(json['store']);
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['categoryCodes'] != null) {
    data.categoryCodes = json['categoryCodes'];
  }
  if (json['surroundingInfoJson'] != null) {
    data.surroundingInfoJson = json['surroundingInfoJson'];
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['autoDrawbackEnum'] != null) {
    data.autoDrawbackEnum = json['autoDrawbackEnum'].toString();
  }
  if (json['autoPushEventParam'] != null) {
    data.autoPushEventParam = json['autoPushEventParam'];
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'];
  }
  if (json['sourceTypeEnum'] != null) {
    data.sourceTypeEnum = json['sourceTypeEnum'].toString();
  }
  if (json['sellOut'] != null) {
    data.sellOut = json['sellOut'] is String
        ? int.tryParse(json['sellOut'])
        : json['sellOut'].toInt();
  }
  if (json['endTime'] != null) {
    data.endTime = json['endTime'] is String
        ? int.tryParse(json['endTime'])
        : json['endTime'].toInt();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'] is String
        ? double.tryParse(json['priceYuan'])
        : json['priceYuan'].toDouble();
  }
  if (json['houseEventCount'] != null) {
    data.houseEventCount = json['houseEventCount'] is String
        ? int.tryParse(json['houseEventCount'])
        : json['houseEventCount'].toInt();
  }
  if (json['estateProductCode'] != null) {
    data.estateProductCode = json['estateProductCode'];
  }
  return data;
}

Map<String, dynamic> projectInfoProductToJson(ProjectInfoProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['expandModuleJson'] = entity.expandModuleJson;
  data['modifiedTime'] = entity.modifiedTime;
  data['orderLogisticsTemple'] = entity.orderLogisticsTemple;
  data['returnAble'] = entity.returnAble;
  data['estateType'] = entity.estateType;
  data['tagCode'] = entity.tagCode;
  data['estateSellingPriceType'] = entity.estateSellingPriceType;
  data['tagJson'] = entity.tagJson;
  data['autoFinishTime'] = entity.autoFinishTime;
  data['estatePrice'] = entity.estatePrice;
  data['projectType'] = entity.projectType;
  data['estateUnitDesc'] = entity.estateUnitDesc;
  data['isDraftReaded'] = entity.isDraftReaded;
  data['currentAuditProductSub'] = entity.currentAuditProductSub;
  data['logistictempCode'] = entity.logistictempCode;
  data['createdUserName'] = entity.createdUserName;
  data['estateAddress'] = entity.estateAddress;
  data['price'] = entity.price;
  data['draft'] = entity.draft;
  data['createdTime'] = entity.createdTime;
  data['autoDrawback'] = entity.autoDrawback;
  data['id'] = entity.id;
  data['stock'] = entity.stock;
  data['estateEditAddr'] = entity.estateEditAddr;
  data['fileJson'] = entity.fileJson;
  data['estateLat'] = entity.estateLat;
  data['estateProductInfo'] = entity.estateProductInfo;
  data['agented'] = entity.agented;
  data['estateLng'] = entity.estateLng;
  data['orderRealEstateAttach'] = entity.orderRealEstateAttach?.toJson();
  data['returnAbleEnum'] = entity.returnAbleEnum;
  data['extendInfo'] = entity.extendInfo;
  data['estateBuildingArea'] = entity.estateBuildingArea;
  data['qualification'] = entity.qualification;
  data['onshelfNum'] = entity.onshelfNum;
  data['unit'] = entity.unit;
  data['sourceType'] = entity.sourceType;
  data['name'] = entity.name;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['isLockInrewardBonus'] = entity.isLockInrewardBonus;
  data['status'] = entity.status;
  data['storeCode'] = entity.storeCode;
  data['code'] = entity.code;
  data['orderRealEstateTags'] = entity.orderRealEstateTags;
  data['skus'] = entity.skus?.map((v) => v.toJson())?.toList();
  data['estateCode'] = entity.estateCode;
  data['hidden'] = entity.hidden;
  data['travelEventType'] = entity.travelEventType;
  data['estateIsNegotiable'] = entity.estateIsNegotiable;
  data['estateStatus'] = entity.estateStatus;
  data['sourceTypeName'] = entity.sourceTypeName;
  data['description'] = entity.description;
  data['isLockSku'] = entity.isLockSku;
  data['estateCity'] = entity.estateCity;
  data['estateMerchantCode'] = entity.estateMerchantCode;
  data['autoAgent'] = entity.autoAgent;
  data['orderRealEstateSurroundingInfos'] =
      entity.orderRealEstateSurroundingInfos;
  data['agentNum'] = entity.agentNum;
  data['skuName'] = entity.skuName;
  data['agentUnreaded'] = entity.agentUnreaded;
  data['numPerUser'] = entity.numPerUser;
  data['unitInfoJson'] = entity.unitInfoJson;
  data['estateCoverImg'] = entity.estateCoverImg;
  data['propertyType'] = entity.propertyType;
  data['statusName'] = entity.statusName;
  data['orderRealEstateUnitInfos'] = entity.orderRealEstateUnitInfos;
  data['startTime'] = entity.startTime;
  data['attach'] = entity.attach;
  data['delayHours'] = entity.delayHours;
  data['estatePanoramicUrl'] = entity.estatePanoramicUrl;
  data['fileJsonObj'] = entity.fileJsonObj?.toJson();
  data['autoAgentEnum'] = entity.autoAgentEnum;
  data['orderRealEstateExpandModules'] = entity.orderRealEstateExpandModules;
  data['variables'] = entity.variables;
  data['createdUserId'] = entity.createdUserId;
  data['estateTitle'] = entity.estateTitle;
  data['introduce'] = entity.introduce;
  data['store'] = entity.store?.toJson();
  data['tagName'] = entity.tagName;
  data['categoryCodes'] = entity.categoryCodes;
  data['surroundingInfoJson'] = entity.surroundingInfoJson;
  data['url'] = entity.url;
  data['typeCode'] = entity.typeCode;
  data['autoDrawbackEnum'] = entity.autoDrawbackEnum;
  data['autoPushEventParam'] = entity.autoPushEventParam;
  data['skuProperties'] = entity.skuProperties;
  data['sourceTypeEnum'] = entity.sourceTypeEnum;
  data['sellOut'] = entity.sellOut;
  data['endTime'] = entity.endTime;
  data['priceYuan'] = entity.priceYuan;
  data['houseEventCount'] = entity.houseEventCount;
  data['estateProductCode'] = entity.estateProductCode;
  return data;
}

projectInfoProductOrderRealEstateAttachFromJson(
    ProjectInfoProductOrderRealEstateAttach data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['estateExpandModules'] != null) {
    data.estateExpandModules = (json['estateExpandModules'] as List)
        .map((v) => ProjectInfoProductOrderRealEstateAttachEstateExpandModules()
            .fromJson(v))
        .toList();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'].toString();
  }
  if (json['city'] != null) {
    data.city = json['city'].toString();
  }
  if (json['estateStatus'] != null) {
    data.estateStatus = json['estateStatus'] is String
        ? int.tryParse(json['estateStatus'])
        : json['estateStatus'].toInt();
  }
  if (json['projectType'] != null) {
    data.projectType = json['projectType'];
  }
  if (json['buildingArea'] != null) {
    data.buildingArea = json['buildingArea'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'].toString();
  }
  if (json['propertyType'] != null) {
    data.propertyType = json['propertyType'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['panoramicUrl'] != null) {
    data.panoramicUrl = json['panoramicUrl'];
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'].toString();
  }
  if (json['estateTags'] != null) {
    data.estateTags = (json['estateTags'] as List)
        .map((v) =>
            ProjectInfoProductOrderRealEstateAttachEstateTags().fromJson(v))
        .toList();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'].toString();
  }
  if (json['estateSurroundingInfos'] != null) {
    data.estateSurroundingInfos = (json['estateSurroundingInfos'] as List)
        .map((v) =>
            ProjectInfoProductOrderRealEstateAttachEstateSurroundingInfos()
                .fromJson(v))
        .toList();
  }
  if (json['sellingPriceType'] != null) {
    data.sellingPriceType = json['sellingPriceType'] is String
        ? int.tryParse(json['sellingPriceType'])
        : json['sellingPriceType'].toInt();
  }
  if (json['editAddr'] != null) {
    data.editAddr = json['editAddr'].toString();
  }
  if (json['qualification'] != null) {
    data.qualification = json['qualification'];
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['unitDesc'] != null) {
    data.unitDesc = json['unitDesc'].toString();
  }
  if (json['isNegotiable'] != null) {
    data.isNegotiable = json['isNegotiable'] is String
        ? int.tryParse(json['isNegotiable'])
        : json['isNegotiable'].toInt();
  }
  if (json['estateUnitInfos'] != null) {
    data.estateUnitInfos = (json['estateUnitInfos'] as List)
        .map((v) => ProjectInfoProductOrderRealEstateAttachEstateUnitInfos()
            .fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> projectInfoProductOrderRealEstateAttachToJson(
    ProjectInfoProductOrderRealEstateAttach entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['estateExpandModules'] =
      entity.estateExpandModules?.map((v) => v.toJson())?.toList();
  data['coverImg'] = entity.coverImg;
  data['city'] = entity.city;
  data['estateStatus'] = entity.estateStatus;
  data['projectType'] = entity.projectType;
  data['buildingArea'] = entity.buildingArea;
  data['title'] = entity.title;
  data['type'] = entity.type;
  data['price'] = entity.price;
  data['propertyType'] = entity.propertyType;
  data['createdTime'] = entity.createdTime;
  data['panoramicUrl'] = entity.panoramicUrl;
  data['id'] = entity.id;
  data['lat'] = entity.lat;
  data['estateTags'] = entity.estateTags?.map((v) => v.toJson())?.toList();
  data['merchantCode'] = entity.merchantCode;
  data['address'] = entity.address;
  data['lng'] = entity.lng;
  data['estateSurroundingInfos'] =
      entity.estateSurroundingInfos?.map((v) => v.toJson())?.toList();
  data['sellingPriceType'] = entity.sellingPriceType;
  data['editAddr'] = entity.editAddr;
  data['qualification'] = entity.qualification;
  data['productCode'] = entity.productCode;
  data['unitDesc'] = entity.unitDesc;
  data['isNegotiable'] = entity.isNegotiable;
  data['estateUnitInfos'] =
      entity.estateUnitInfos?.map((v) => v.toJson())?.toList();
  return data;
}

projectInfoProductOrderRealEstateAttachEstateExpandModulesFromJson(
    ProjectInfoProductOrderRealEstateAttachEstateExpandModules data,
    Map<String, dynamic> json) {
  if (json['entry'] != null) {
    data.entry = (json['entry'] as List)
        .map((v) =>
            ProjectInfoProductOrderRealEstateAttachEstateExpandModulesEntry()
                .fromJson(v))
        .toList();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['contentJson'] != null) {
    data.contentJson = json['contentJson'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  return data;
}

Map<String, dynamic>
    projectInfoProductOrderRealEstateAttachEstateExpandModulesToJson(
        ProjectInfoProductOrderRealEstateAttachEstateExpandModules entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['entry'] = entity.entry?.map((v) => v.toJson())?.toList();
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['contentJson'] = entity.contentJson;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['title'] = entity.title;
  data['type'] = entity.type;
  return data;
}

projectInfoProductOrderRealEstateAttachEstateExpandModulesEntryFromJson(
    ProjectInfoProductOrderRealEstateAttachEstateExpandModulesEntry data,
    Map<String, dynamic> json) {
  if (json['details'] != null) {
    data.details = json['details'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  return data;
}

Map<String, dynamic>
    projectInfoProductOrderRealEstateAttachEstateExpandModulesEntryToJson(
        ProjectInfoProductOrderRealEstateAttachEstateExpandModulesEntry
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['details'] = entity.details;
  data['title'] = entity.title;
  return data;
}

projectInfoProductOrderRealEstateAttachEstateTagsFromJson(
    ProjectInfoProductOrderRealEstateAttachEstateTags data,
    Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  return data;
}

Map<String, dynamic> projectInfoProductOrderRealEstateAttachEstateTagsToJson(
    ProjectInfoProductOrderRealEstateAttachEstateTags entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['tag'] = entity.tag;
  data['type'] = entity.type;
  return data;
}

projectInfoProductOrderRealEstateAttachEstateSurroundingInfosFromJson(
    ProjectInfoProductOrderRealEstateAttachEstateSurroundingInfos data,
    Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['description'] != null) {
    data.description = json['description'];
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'];
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['lat'] != null) {
    data.lat = json['lat'];
  }
  return data;
}

Map<String, dynamic>
    projectInfoProductOrderRealEstateAttachEstateSurroundingInfosToJson(
        ProjectInfoProductOrderRealEstateAttachEstateSurroundingInfos entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['estateCode'] = entity.estateCode;
  data['lng'] = entity.lng;
  data['createdTime'] = entity.createdTime;
  data['description'] = entity.description;
  data['id'] = entity.id;
  data['tag'] = entity.tag;
  data['title'] = entity.title;
  data['type'] = entity.type;
  data['lat'] = entity.lat;
  return data;
}

projectInfoProductOrderRealEstateAttachEstateUnitInfosFromJson(
    ProjectInfoProductOrderRealEstateAttachEstateUnitInfos data,
    Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'].toString();
  }
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'].toString();
  }
  if (json['buildingArea'] != null) {
    data.buildingArea = json['buildingArea'].toString();
  }
  if (json['unitTagsList'] != null) {
    data.unitTagsList = (json['unitTagsList'] as List)
        .map((v) =>
            ProjectInfoProductOrderRealEstateAttachEstateUnitInfosUnitTagsList()
                .fromJson(v))
        .toList();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['unitType'] != null) {
    data.unitType = json['unitType'].toString();
  }
  if (json['usageArea'] != null) {
    data.usageArea = json['usageArea'].toString();
  }
  if (json['unitStructure'] != null) {
    data.unitStructure = json['unitStructure'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'].toString();
  }
  if (json['downPaymentRatio'] != null) {
    data.downPaymentRatio = json['downPaymentRatio'].toString();
  }
  if (json['property'] != null) {
    data.property = json['property'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['panoramicUrl'] != null) {
    data.panoramicUrl = json['panoramicUrl'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['floorHeight'] != null) {
    data.floorHeight = json['floorHeight'].toString();
  }
  if (json['sellingPriceType'] != null) {
    data.sellingPriceType = json['sellingPriceType'].toString();
  }
  if (json['availableArea'] != null) {
    data.availableArea = json['availableArea'].toString();
  }
  if (json['unitModules'] != null) {
    data.unitModules = json['unitModules'];
  }
  if (json['unitExpandModulesList'] != null) {
    data.unitExpandModulesList = (json['unitExpandModulesList'] as List)
        .map((v) => v)
        .toList()
        .cast<dynamic>();
  }
  if (json['medias'] != null) {
    data.medias = (json['medias'] as List)
        .map((v) =>
            ProjectInfoProductOrderRealEstateAttachEstateUnitInfosMedias()
                .fromJson(v))
        .toList();
  }
  if (json['unitTags'] != null) {
    data.unitTags = json['unitTags'];
  }
  if (json['unitDistribution'] != null) {
    data.unitDistribution = json['unitDistribution'].toString();
  }
  if (json['isNegotiable'] != null) {
    data.isNegotiable = json['isNegotiable'] is String
        ? int.tryParse(json['isNegotiable'])
        : json['isNegotiable'].toInt();
  }
  if (json['mediaJson'] != null) {
    data.mediaJson = json['mediaJson'];
  }
  return data;
}

Map<String, dynamic>
    projectInfoProductOrderRealEstateAttachEstateUnitInfosToJson(
        ProjectInfoProductOrderRealEstateAttachEstateUnitInfos entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['coverImg'] = entity.coverImg;
  data['estateCode'] = entity.estateCode;
  data['buildingArea'] = entity.buildingArea;
  data['unitTagsList'] = entity.unitTagsList?.map((v) => v.toJson())?.toList();
  data['title'] = entity.title;
  data['unitType'] = entity.unitType;
  data['usageArea'] = entity.usageArea;
  data['unitStructure'] = entity.unitStructure;
  data['price'] = entity.price;
  data['downPaymentRatio'] = entity.downPaymentRatio;
  data['property'] = entity.property;
  data['createdTime'] = entity.createdTime;
  data['panoramicUrl'] = entity.panoramicUrl;
  data['id'] = entity.id;
  data['floorHeight'] = entity.floorHeight;
  data['sellingPriceType'] = entity.sellingPriceType;
  data['availableArea'] = entity.availableArea;
  data['unitModules'] = entity.unitModules;
  data['unitExpandModulesList'] = entity.unitExpandModulesList;
  data['medias'] = entity.medias?.map((v) => v.toJson())?.toList();
  data['unitTags'] = entity.unitTags;
  data['unitDistribution'] = entity.unitDistribution;
  data['isNegotiable'] = entity.isNegotiable;
  data['mediaJson'] = entity.mediaJson;
  return data;
}

projectInfoProductOrderRealEstateAttachEstateUnitInfosUnitTagsListFromJson(
    ProjectInfoProductOrderRealEstateAttachEstateUnitInfosUnitTagsList data,
    Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  return data;
}

Map<String, dynamic>
    projectInfoProductOrderRealEstateAttachEstateUnitInfosUnitTagsListToJson(
        ProjectInfoProductOrderRealEstateAttachEstateUnitInfosUnitTagsList
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['tag'] = entity.tag;
  data['type'] = entity.type;
  return data;
}

projectInfoProductOrderRealEstateAttachEstateUnitInfosMediasFromJson(
    ProjectInfoProductOrderRealEstateAttachEstateUnitInfosMedias data,
    Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic>
    projectInfoProductOrderRealEstateAttachEstateUnitInfosMediasToJson(
        ProjectInfoProductOrderRealEstateAttachEstateUnitInfosMedias entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['url'] = entity.url;
  return data;
}

projectInfoProductSkusFromJson(
    ProjectInfoProductSkus data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['damagePriceYuan'] != null) {
    data.damagePriceYuan = json['damagePriceYuan'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['model'] != null) {
    data.model = json['model'];
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['suggestedPriceYuan'] != null) {
    data.suggestedPriceYuan = json['suggestedPriceYuan'].toString();
  }
  if (json['otherJson'] != null) {
    data.otherJson = json['otherJson'];
  }
  if (json['productSpecs'] != null) {
    data.productSpecs = json['productSpecs'];
  }
  if (json['causePartnerBonus'] != null) {
    data.causePartnerBonus = json['causePartnerBonus'] is String
        ? int.tryParse(json['causePartnerBonus'])
        : json['causePartnerBonus'].toInt();
  }
  if (json['weight'] != null) {
    data.weight = json['weight'] is String
        ? int.tryParse(json['weight'])
        : json['weight'].toInt();
  }
  if (json['damagePrice'] != null) {
    data.damagePrice = json['damagePrice'] is String
        ? int.tryParse(json['damagePrice'])
        : json['damagePrice'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['suggestedPrice'] != null) {
    data.suggestedPrice = json['suggestedPrice'] is String
        ? int.tryParse(json['suggestedPrice'])
        : json['suggestedPrice'].toInt();
  }
  if (json['newsId'] != null) {
    data.newsId = json['newsId'];
  }
  if (json['unit'] != null) {
    data.unit = json['unit'];
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['material'] != null) {
    data.material = json['material'];
  }
  if (json['sharePartnerBonus'] != null) {
    data.sharePartnerBonus = json['sharePartnerBonus'] is String
        ? int.tryParse(json['sharePartnerBonus'])
        : json['sharePartnerBonus'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'].toString();
  }
  if (json['retailPrice'] != null) {
    data.retailPrice = json['retailPrice'] is String
        ? int.tryParse(json['retailPrice'])
        : json['retailPrice'].toInt();
  }
  if (json['properties'] != null) {
    data.properties = json['properties'].toString();
  }
  if (json['newsInfo'] != null) {
    data.newsInfo = json['newsInfo'];
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'];
  }
  return data;
}

Map<String, dynamic> projectInfoProductSkusToJson(
    ProjectInfoProductSkus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['damagePriceYuan'] = entity.damagePriceYuan;
  data['price'] = entity.price;
  data['createdTime'] = entity.createdTime;
  data['model'] = entity.model;
  data['id'] = entity.id;
  data['stock'] = entity.stock;
  data['suggestedPriceYuan'] = entity.suggestedPriceYuan;
  data['otherJson'] = entity.otherJson;
  data['productSpecs'] = entity.productSpecs;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['weight'] = entity.weight;
  data['damagePrice'] = entity.damagePrice;
  data['url'] = entity.url;
  data['suggestedPrice'] = entity.suggestedPrice;
  data['newsId'] = entity.newsId;
  data['unit'] = entity.unit;
  data['productCode'] = entity.productCode;
  data['material'] = entity.material;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['name'] = entity.name;
  data['priceYuan'] = entity.priceYuan;
  data['retailPrice'] = entity.retailPrice;
  data['properties'] = entity.properties;
  data['newsInfo'] = entity.newsInfo;
  data['status'] = entity.status;
  data['storeCode'] = entity.storeCode;
  return data;
}

projectInfoProductFileJsonObjFromJson(
    ProjectInfoProductFileJsonObj data, Map<String, dynamic> json) {
  if (json['illustration'] != null) {
    data.illustration = (json['illustration'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> projectInfoProductFileJsonObjToJson(
    ProjectInfoProductFileJsonObj entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['illustration'] = entity.illustration;
  return data;
}

projectInfoProductStoreFromJson(
    ProjectInfoProductStore data, Map<String, dynamic> json) {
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
  if (json['trial'] != null) {
    data.trial = json['trial'] is String
        ? int.tryParse(json['trial'])
        : json['trial'].toInt();
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
  }
  if (json['reasonUrl'] != null) {
    data.reasonUrl = json['reasonUrl'];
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
    data.intro = json['intro'].toString();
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
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['merchantCity'] != null) {
    data.merchantCity =
        ProjectInfoProductStoreMerchantCity().fromJson(json['merchantCity']);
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
    data.albumBg = json['albumBg'];
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['incharge'] != null) {
    data.incharge = json['incharge'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
  }
  if (json['vr'] != null) {
    data.vr = json['vr'].toString();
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
  if (json['liveDesc'] != null) {
    data.liveDesc = json['liveDesc'].toString();
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince = ProjectInfoProductStoreMerchantProvince()
        .fromJson(json['merchantProvince']);
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['trialDemotionChannel'] != null) {
    data.trialDemotionChannel = json['trialDemotionChannel'] is String
        ? int.tryParse(json['trialDemotionChannel'])
        : json['trialDemotionChannel'].toInt();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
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
    data.inchargePhone = json['inchargePhone'].toString();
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

Map<String, dynamic> projectInfoProductStoreToJson(
    ProjectInfoProductStore entity) {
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
  data['trial'] = entity.trial;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['reasonUrl'] = entity.reasonUrl;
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
  data['lng'] = entity.lng;
  data['merchantCity'] = entity.merchantCity?.toJson();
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
  data['hiddenPhone'] = entity.hiddenPhone;
  data['status'] = entity.status;
  data['template'] = entity.template;
  data['code'] = entity.code;
  data['distance'] = entity.distance;
  data['hidden'] = entity.hidden;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['openingTime'] = entity.openingTime;
  data['trialMerchant'] = entity.trialMerchant;
  data['trialUltimate'] = entity.trialUltimate;
  data['hot'] = entity.hot;
  data['lookEachOther'] = entity.lookEachOther;
  data['userCode'] = entity.userCode;
  data['eventNews'] = entity.eventNews;
  data['cardNum'] = entity.cardNum;
  data['channelET'] = entity.channelET;
  data['checkInST'] = entity.checkInST;
  data['tagNameBig'] = entity.tagNameBig;
  data['favoritesUserId'] = entity.favoritesUserId;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['statusName'] = entity.statusName;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['certified'] = entity.certified;
  data['addr'] = entity.addr;
  data['merchantType'] = entity.merchantType;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['promoterCT'] = entity.promoterCT;
  data['liveDesc'] = entity.liveDesc;
  data['nature'] = entity.nature;
  data['merchantProvince'] = entity.merchantProvince?.toJson();
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['tagName'] = entity.tagName;
  data['userName'] = entity.userName;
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

projectInfoProductStoreMerchantCityFromJson(
    ProjectInfoProductStoreMerchantCity data, Map<String, dynamic> json) {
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

Map<String, dynamic> projectInfoProductStoreMerchantCityToJson(
    ProjectInfoProductStoreMerchantCity entity) {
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

projectInfoProductStoreMerchantProvinceFromJson(
    ProjectInfoProductStoreMerchantProvince data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'];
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
    data.cityCode = json['cityCode'];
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
    data.orderCode = json['orderCode'];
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

Map<String, dynamic> projectInfoProductStoreMerchantProvinceToJson(
    ProjectInfoProductStoreMerchantProvince entity) {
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
