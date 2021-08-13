import 'package:com_weclubbing_vicpalm/routes/user/models/browse_records_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';

browseRecordsResponseEntityFromJson(
    BrowseRecordsResponseEntity data, Map<String, dynamic> json) {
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
        .map((v) => BrowseRecordsResponseList().fromJson(v))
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
  return data;
}

Map<String, dynamic> browseRecordsResponseEntityToJson(
    BrowseRecordsResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
  data['count'] = entity.count;
  data['list'] = entity.xList.map((v) => v.toJson()).toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['jumpEnable'] = entity.jumpEnable;
  return data;
}

browseRecordsResponseListFromJson(
    BrowseRecordsResponseList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['catalog'] != null) {
    data.catalog = json['catalog'].toString();
  }
  if (json['catalogName'] != null) {
    data.catalogName = json['catalogName'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['eventCode'] != null) {
    data.eventCode = json['eventCode'].toString();
  }
  if (json['recordType'] != null) {
    data.recordType = json['recordType'] is String
        ? int.tryParse(json['recordType'])
        : json['recordType'].toInt();
  }
  if (json['orderEvent'] != null) {
    data.orderEvent = GetGoodsInfoResponseData().fromJson(json['orderEvent']);
  }
  return data;
}

Map<String, dynamic> browseRecordsResponseListToJson(
    BrowseRecordsResponseList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['title'] = entity.title;
  data['catalog'] = entity.catalog;
  data['catalogName'] = entity.catalogName;
  data['userId'] = entity.userId;
  data['userName'] = entity.userName;
  data['eventCode'] = entity.eventCode;
  data['recordType'] = entity.recordType;
  data['orderEvent'] = entity.orderEvent.toJson();
  return data;
}

browseRecordsResponseListOrderEventFromJson(
    BrowseRecordsResponseListOrderEvent data, Map<String, dynamic> json) {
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
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['merchant'] != null) {
    data.merchant = BrowseRecordsResponseListOrderEventMerchant()
        .fromJson(json['merchant']);
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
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
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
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
  if (json['attendNum'] != null) {
    data.attendNum = json['attendNum'] is String
        ? int.tryParse(json['attendNum'])
        : json['attendNum'].toInt();
  }
  if (json['showStorePhone'] != null) {
    data.showStorePhone = json['showStorePhone'] is String
        ? int.tryParse(json['showStorePhone'])
        : json['showStorePhone'].toInt();
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? int.tryParse(json['isFavorites'])
        : json['isFavorites'].toInt();
  }
  if (json['isTimeoutReaded'] != null) {
    data.isTimeoutReaded = json['isTimeoutReaded'] is String
        ? int.tryParse(json['isTimeoutReaded'])
        : json['isTimeoutReaded'].toInt();
  }
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['draft'] != null) {
    data.draft = json['draft'] is String
        ? int.tryParse(json['draft'])
        : json['draft'].toInt();
  }
  if (json['isDraftReaded'] != null) {
    data.isDraftReaded = json['isDraftReaded'] is String
        ? int.tryParse(json['isDraftReaded'])
        : json['isDraftReaded'].toInt();
  }
  if (json['introduce'] != null) {
    data.introduce = json['introduce'].toString();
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
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'] is String
        ? int.tryParse(json['createdUserId'])
        : json['createdUserId'].toInt();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['product'] != null) {
    data.product =
        BrowseRecordsResponseListOrderEventProduct().fromJson(json['product']);
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['onshelf'] != null) {
    data.onshelf =
        BrowseRecordsResponseListOrderEventOnshelf().fromJson(json['onshelf']);
  }
  if (json['addressType'] != null) {
    data.addressType = json['addressType'].toString();
  }
  if (json['originalEventCode'] != null) {
    data.originalEventCode = json['originalEventCode'].toString();
  }
  if (json['total'] != null) {
    data.total = json['total'] is String
        ? int.tryParse(json['total'])
        : json['total'].toInt();
  }
  if (json['originalEventProducts'] != null) {
    data.originalEventProducts = (json['originalEventProducts'] as List)
        .map((v) => BrowseRecordsResponseListOrderEventOriginalEventProducts()
            .fromJson(v))
        .toList();
  }
  if (json['discountPrice'] != null) {
    data.discountPrice = json['discountPrice'] is String
        ? int.tryParse(json['discountPrice'])
        : json['discountPrice'].toInt();
  }
  if (json['discounPriceYuan'] != null) {
    data.discounPriceYuan = json['discounPriceYuan'] is String
        ? int.tryParse(json['discounPriceYuan'])
        : json['discounPriceYuan'].toInt();
  }
  if (json['tags'] != null) {
    data.tags =
        (json['tags'] as List).map((v) => v.toString()).toList().cast<String>();
  }
  if (json['addressTypeEnum'] != null) {
    data.addressTypeEnum = json['addressTypeEnum'].toString();
  }
  if (json['addressTypeName'] != null) {
    data.addressTypeName = json['addressTypeName'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['showStorePhoneEnum'] != null) {
    data.showStorePhoneEnum = json['showStorePhoneEnum'].toString();
  }
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  if (json['fileJsonObj'] != null) {
    data.fileJsonObj = BrowseRecordsResponseListOrderEventFileJsonObj()
        .fromJson(json['fileJsonObj']);
  }
  return data;
}

Map<String, dynamic> browseRecordsResponseListOrderEventToJson(
    BrowseRecordsResponseListOrderEvent entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['storeCode'] = entity.storeCode;
  data['merchant'] = entity.merchant.toJson();
  data['typeCode'] = entity.typeCode;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['title'] = entity.title;
  data['description'] = entity.description;
  data['address'] = entity.address;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['url'] = entity.url;
  data['fileJson'] = entity.fileJson;
  data['num'] = entity.num;
  data['stock'] = entity.stock;
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['attendNum'] = entity.attendNum;
  data['showStorePhone'] = entity.showStorePhone;
  data['isFavorites'] = entity.isFavorites;
  data['isTimeoutReaded'] = entity.isTimeoutReaded;
  data['memo'] = entity.memo;
  data['draft'] = entity.draft;
  data['isDraftReaded'] = entity.isDraftReaded;
  data['introduce'] = entity.introduce;
  data['sort'] = entity.sort;
  data['version'] = entity.version;
  data['createdUserId'] = entity.createdUserId;
  data['productCode'] = entity.productCode;
  data['hot'] = entity.hot;
  data['product'] = entity.product.toJson();
  data['onshelfCode'] = entity.onshelfCode;
  data['onshelf'] = entity.onshelf.toJson();
  data['addressType'] = entity.addressType;
  data['originalEventCode'] = entity.originalEventCode;
  data['total'] = entity.total;
  data['originalEventProducts'] =
      entity.originalEventProducts.map((v) => v.toJson()).toList();
  data['discountPrice'] = entity.discountPrice;
  data['discounPriceYuan'] = entity.discounPriceYuan;
  data['tags'] = entity.tags;
  data['addressTypeEnum'] = entity.addressTypeEnum;
  data['addressTypeName'] = entity.addressTypeName;
  data['typeCodeName'] = entity.typeCodeName;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['showStorePhoneEnum'] = entity.showStorePhoneEnum;
  data['statusStr'] = entity.statusStr;
  data['fileJsonObj'] = entity.fileJsonObj.toJson();
  return data;
}

browseRecordsResponseListOrderEventMerchantFromJson(
    BrowseRecordsResponseListOrderEventMerchant data,
    Map<String, dynamic> json) {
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
        BrowseRecordsResponseListOrderEventMerchantMerchantCity()
            .fromJson(json['merchantCity']);
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince =
        BrowseRecordsResponseListOrderEventMerchantMerchantProvince()
            .fromJson(json['merchantProvince']);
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
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? int.tryParse(json['cardNum'])
        : json['cardNum'].toInt();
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

Map<String, dynamic> browseRecordsResponseListOrderEventMerchantToJson(
    BrowseRecordsResponseListOrderEventMerchant entity) {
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
  data['merchantCity'] = entity.merchantCity.toJson();
  data['merchantProvince'] = entity.merchantProvince.toJson();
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
  data['cardNum'] = entity.cardNum;
  data['eventNews'] = entity.eventNews;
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

browseRecordsResponseListOrderEventMerchantMerchantCityFromJson(
    BrowseRecordsResponseListOrderEventMerchantMerchantCity data,
    Map<String, dynamic> json) {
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

Map<String, dynamic>
    browseRecordsResponseListOrderEventMerchantMerchantCityToJson(
        BrowseRecordsResponseListOrderEventMerchantMerchantCity entity) {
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

browseRecordsResponseListOrderEventMerchantMerchantProvinceFromJson(
    BrowseRecordsResponseListOrderEventMerchantMerchantProvince data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'] is String
        ? int.tryParse(json['agentUserId'])
        : json['agentUserId'].toInt();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['lng'] != null) {
    data.lng =
        json['lng'] is String ? int.tryParse(json['lng']) : json['lng'].toInt();
  }
  if (json['lat'] != null) {
    data.lat =
        json['lat'] is String ? int.tryParse(json['lat']) : json['lat'].toInt();
  }
  if (json['tid'] != null) {
    data.tid =
        json['tid'] is String ? int.tryParse(json['tid']) : json['tid'].toInt();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic>
    browseRecordsResponseListOrderEventMerchantMerchantProvinceToJson(
        BrowseRecordsResponseListOrderEventMerchantMerchantProvince entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['agentUserId'] = entity.agentUserId;
  data['sort'] = entity.sort;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['tid'] = entity.tid;
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

browseRecordsResponseListOrderEventProductFromJson(
    BrowseRecordsResponseListOrderEventProduct data,
    Map<String, dynamic> json) {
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
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['store'] != null) {
    data.store = BrowseRecordsResponseListOrderEventProductStore()
        .fromJson(json['store']);
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['numPerUser'] != null) {
    data.numPerUser = json['numPerUser'] is String
        ? int.tryParse(json['numPerUser'])
        : json['numPerUser'].toInt();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['autoFinishTime'] != null) {
    data.autoFinishTime = json['autoFinishTime'] is String
        ? int.tryParse(json['autoFinishTime'])
        : json['autoFinishTime'].toInt();
  }
  if (json['returnAble'] != null) {
    data.returnAble = json['returnAble'] is String
        ? int.tryParse(json['returnAble'])
        : json['returnAble'].toInt();
  }
  if (json['autoDrawback'] != null) {
    data.autoDrawback = json['autoDrawback'] is String
        ? int.tryParse(json['autoDrawback'])
        : json['autoDrawback'].toInt();
  }
  if (json['delayHours'] != null) {
    data.delayHours = json['delayHours'] is String
        ? int.tryParse(json['delayHours'])
        : json['delayHours'].toInt();
  }
  if (json['skus'] != null) {
    data.skus = (json['skus'] as List)
        .map(
            (v) => BrowseRecordsResponseListOrderEventProductSkus().fromJson(v))
        .toList();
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
  if (json['sourceType'] != null) {
    data.sourceType = json['sourceType'].toString();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['draft'] != null) {
    data.draft = json['draft'] is String
        ? int.tryParse(json['draft'])
        : json['draft'].toInt();
  }
  if (json['isDraftReaded'] != null) {
    data.isDraftReaded = json['isDraftReaded'] is String
        ? int.tryParse(json['isDraftReaded'])
        : json['isDraftReaded'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['autoAgent'] != null) {
    data.autoAgent = json['autoAgent'] is String
        ? int.tryParse(json['autoAgent'])
        : json['autoAgent'].toInt();
  }
  if (json['agentNum'] != null) {
    data.agentNum = json['agentNum'] is String
        ? int.tryParse(json['agentNum'])
        : json['agentNum'].toInt();
  }
  if (json['onshelfNum'] != null) {
    data.onshelfNum = json['onshelfNum'] is String
        ? int.tryParse(json['onshelfNum'])
        : json['onshelfNum'].toInt();
  }
  if (json['agented'] != null) {
    data.agented = json['agented'];
  }
  if (json['agentUnreaded'] != null) {
    data.agentUnreaded = json['agentUnreaded'] is String
        ? int.tryParse(json['agentUnreaded'])
        : json['agentUnreaded'].toInt();
  }
  if (json['introduce'] != null) {
    data.introduce = json['introduce'].toString();
  }
  if (json['isLockSku'] != null) {
    data.isLockSku = json['isLockSku'] is String
        ? int.tryParse(json['isLockSku'])
        : json['isLockSku'].toInt();
  }
  if (json['isLockInrewardBonus'] != null) {
    data.isLockInrewardBonus = json['isLockInrewardBonus'] is String
        ? int.tryParse(json['isLockInrewardBonus'])
        : json['isLockInrewardBonus'].toInt();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'] is String
        ? int.tryParse(json['createdUserId'])
        : json['createdUserId'].toInt();
  }
  if (json['sellOut'] != null) {
    data.sellOut = json['sellOut'] is String
        ? int.tryParse(json['sellOut'])
        : json['sellOut'].toInt();
  }
  if (json['houseEventCount'] != null) {
    data.houseEventCount = json['houseEventCount'] is String
        ? int.tryParse(json['houseEventCount'])
        : json['houseEventCount'].toInt();
  }
  if (json['sourceTypeEnum'] != null) {
    data.sourceTypeEnum = json['sourceTypeEnum'].toString();
  }
  if (json['returnAbleEnum'] != null) {
    data.returnAbleEnum = json['returnAbleEnum'].toString();
  }
  if (json['autoDrawbackEnum'] != null) {
    data.autoDrawbackEnum = json['autoDrawbackEnum'].toString();
  }
  if (json['autoAgentEnum'] != null) {
    data.autoAgentEnum = json['autoAgentEnum'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['sourceTypeName'] != null) {
    data.sourceTypeName = json['sourceTypeName'].toString();
  }
  if (json['fileJsonObj'] != null) {
    data.fileJsonObj = BrowseRecordsResponseListOrderEventProductFileJsonObj()
        .fromJson(json['fileJsonObj']);
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'] is String
        ? int.tryParse(json['priceYuan'])
        : json['priceYuan'].toInt();
  }
  return data;
}

Map<String, dynamic> browseRecordsResponseListOrderEventProductToJson(
    BrowseRecordsResponseListOrderEventProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['storeCode'] = entity.storeCode;
  data['store'] = entity.store.toJson();
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['url'] = entity.url;
  data['fileJson'] = entity.fileJson;
  data['price'] = entity.price;
  data['stock'] = entity.stock;
  data['numPerUser'] = entity.numPerUser;
  data['typeCode'] = entity.typeCode;
  data['autoFinishTime'] = entity.autoFinishTime;
  data['returnAble'] = entity.returnAble;
  data['autoDrawback'] = entity.autoDrawback;
  data['delayHours'] = entity.delayHours;
  data['skus'] = entity.skus.map((v) => v.toJson()).toList();
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['sourceType'] = entity.sourceType;
  data['hidden'] = entity.hidden;
  data['draft'] = entity.draft;
  data['isDraftReaded'] = entity.isDraftReaded;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['autoAgent'] = entity.autoAgent;
  data['agentNum'] = entity.agentNum;
  data['onshelfNum'] = entity.onshelfNum;
  data['agented'] = entity.agented;
  data['agentUnreaded'] = entity.agentUnreaded;
  data['introduce'] = entity.introduce;
  data['isLockSku'] = entity.isLockSku;
  data['isLockInrewardBonus'] = entity.isLockInrewardBonus;
  data['createdUserId'] = entity.createdUserId;
  data['sellOut'] = entity.sellOut;
  data['houseEventCount'] = entity.houseEventCount;
  data['sourceTypeEnum'] = entity.sourceTypeEnum;
  data['returnAbleEnum'] = entity.returnAbleEnum;
  data['autoDrawbackEnum'] = entity.autoDrawbackEnum;
  data['autoAgentEnum'] = entity.autoAgentEnum;
  data['statusName'] = entity.statusName;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['sourceTypeName'] = entity.sourceTypeName;
  data['fileJsonObj'] = entity.fileJsonObj.toJson();
  data['priceYuan'] = entity.priceYuan;
  return data;
}

browseRecordsResponseListOrderEventProductStoreFromJson(
    BrowseRecordsResponseListOrderEventProductStore data,
    Map<String, dynamic> json) {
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
  if (json['merchantCity'] != null) {
    data.merchantCity =
        BrowseRecordsResponseListOrderEventProductStoreMerchantCity()
            .fromJson(json['merchantCity']);
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince =
        BrowseRecordsResponseListOrderEventProductStoreMerchantProvince()
            .fromJson(json['merchantProvince']);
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
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? int.tryParse(json['cardNum'])
        : json['cardNum'].toInt();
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

Map<String, dynamic> browseRecordsResponseListOrderEventProductStoreToJson(
    BrowseRecordsResponseListOrderEventProductStore entity) {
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
  data['merchantCity'] = entity.merchantCity.toJson();
  data['merchantProvince'] = entity.merchantProvince.toJson();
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
  data['cardNum'] = entity.cardNum;
  data['eventNews'] = entity.eventNews;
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

browseRecordsResponseListOrderEventProductStoreMerchantCityFromJson(
    BrowseRecordsResponseListOrderEventProductStoreMerchantCity data,
    Map<String, dynamic> json) {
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

Map<String, dynamic>
    browseRecordsResponseListOrderEventProductStoreMerchantCityToJson(
        BrowseRecordsResponseListOrderEventProductStoreMerchantCity entity) {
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

browseRecordsResponseListOrderEventProductStoreMerchantProvinceFromJson(
    BrowseRecordsResponseListOrderEventProductStoreMerchantProvince data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'] is String
        ? int.tryParse(json['agentUserId'])
        : json['agentUserId'].toInt();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['lng'] != null) {
    data.lng =
        json['lng'] is String ? int.tryParse(json['lng']) : json['lng'].toInt();
  }
  if (json['lat'] != null) {
    data.lat =
        json['lat'] is String ? int.tryParse(json['lat']) : json['lat'].toInt();
  }
  if (json['tid'] != null) {
    data.tid =
        json['tid'] is String ? int.tryParse(json['tid']) : json['tid'].toInt();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic>
    browseRecordsResponseListOrderEventProductStoreMerchantProvinceToJson(
        BrowseRecordsResponseListOrderEventProductStoreMerchantProvince
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['agentUserId'] = entity.agentUserId;
  data['sort'] = entity.sort;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['tid'] = entity.tid;
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

browseRecordsResponseListOrderEventProductSkusFromJson(
    BrowseRecordsResponseListOrderEventProductSkus data,
    Map<String, dynamic> json) {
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
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['suggestedPrice'] != null) {
    data.suggestedPrice = json['suggestedPrice'] is String
        ? int.tryParse(json['suggestedPrice'])
        : json['suggestedPrice'].toInt();
  }
  if (json['damagePrice'] != null) {
    data.damagePrice = json['damagePrice'] is String
        ? int.tryParse(json['damagePrice'])
        : json['damagePrice'].toInt();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['properties'] != null) {
    data.properties = json['properties'].toString();
  }
  if (json['weight'] != null) {
    data.weight = json['weight'] is String
        ? int.tryParse(json['weight'])
        : json['weight'].toInt();
  }
  if (json['sharePartnerBonus'] != null) {
    data.sharePartnerBonus = json['sharePartnerBonus'] is String
        ? int.tryParse(json['sharePartnerBonus'])
        : json['sharePartnerBonus'].toInt();
  }
  if (json['causePartnerBonus'] != null) {
    data.causePartnerBonus = json['causePartnerBonus'] is String
        ? int.tryParse(json['causePartnerBonus'])
        : json['causePartnerBonus'].toInt();
  }
  if (json['damagePriceYuan'] != null) {
    data.damagePriceYuan = json['damagePriceYuan'].toString();
  }
  if (json['suggestedPriceYuan'] != null) {
    data.suggestedPriceYuan = json['suggestedPriceYuan'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'].toString();
  }
  return data;
}

Map<String, dynamic> browseRecordsResponseListOrderEventProductSkusToJson(
    BrowseRecordsResponseListOrderEventProductSkus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['name'] = entity.name;
  data['price'] = entity.price;
  data['suggestedPrice'] = entity.suggestedPrice;
  data['damagePrice'] = entity.damagePrice;
  data['stock'] = entity.stock;
  data['url'] = entity.url;
  data['properties'] = entity.properties;
  data['weight'] = entity.weight;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['damagePriceYuan'] = entity.damagePriceYuan;
  data['suggestedPriceYuan'] = entity.suggestedPriceYuan;
  data['priceYuan'] = entity.priceYuan;
  return data;
}

browseRecordsResponseListOrderEventProductFileJsonObjFromJson(
    BrowseRecordsResponseListOrderEventProductFileJsonObj data,
    Map<String, dynamic> json) {
  if (json['illustration'] != null) {
    data.illustration = (json['illustration'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['longPicture'] != null) {
    data.longPicture = (json['longPicture'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic>
    browseRecordsResponseListOrderEventProductFileJsonObjToJson(
        BrowseRecordsResponseListOrderEventProductFileJsonObj entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['illustration'] = entity.illustration;
  data['longPicture'] = entity.longPicture;
  return data;
}

browseRecordsResponseListOrderEventOnshelfFromJson(
    BrowseRecordsResponseListOrderEventOnshelf data,
    Map<String, dynamic> json) {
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
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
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
  if (json['onshelfSkus'] != null) {
    data.onshelfSkus = (json['onshelfSkus'] as List)
        .map((v) =>
            BrowseRecordsResponseListOrderEventOnshelfOnshelfSkus().fromJson(v))
        .toList();
  }
  if (json['eventType'] != null) {
    data.eventType = json['eventType'] is String
        ? int.tryParse(json['eventType'])
        : json['eventType'].toInt();
  }
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  if (json['priceChanged'] != null) {
    data.priceChanged = json['priceChanged'] is String
        ? int.tryParse(json['priceChanged'])
        : json['priceChanged'].toInt();
  }
  if (json['stockChanged'] != null) {
    data.stockChanged = json['stockChanged'] is String
        ? int.tryParse(json['stockChanged'])
        : json['stockChanged'].toInt();
  }
  return data;
}

Map<String, dynamic> browseRecordsResponseListOrderEventOnshelfToJson(
    BrowseRecordsResponseListOrderEventOnshelf entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['storeCode'] = entity.storeCode;
  data['productCode'] = entity.productCode;
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['url'] = entity.url;
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['onshelfSkus'] = entity.onshelfSkus.map((v) => v.toJson()).toList();
  data['eventType'] = entity.eventType;
  data['statusStr'] = entity.statusStr;
  data['priceChanged'] = entity.priceChanged;
  data['stockChanged'] = entity.stockChanged;
  return data;
}

browseRecordsResponseListOrderEventOnshelfOnshelfSkusFromJson(
    BrowseRecordsResponseListOrderEventOnshelfOnshelfSkus data,
    Map<String, dynamic> json) {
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
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['properties'] != null) {
    data.properties = json['properties'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['priceChanged'] != null) {
    data.priceChanged = json['priceChanged'] is String
        ? int.tryParse(json['priceChanged'])
        : json['priceChanged'].toInt();
  }
  if (json['priceLastVer'] != null) {
    data.priceLastVer = json['priceLastVer'] is String
        ? int.tryParse(json['priceLastVer'])
        : json['priceLastVer'].toInt();
  }
  if (json['stockChanged'] != null) {
    data.stockChanged = json['stockChanged'] is String
        ? int.tryParse(json['stockChanged'])
        : json['stockChanged'].toInt();
  }
  if (json['stockLastVer'] != null) {
    data.stockLastVer = json['stockLastVer'] is String
        ? int.tryParse(json['stockLastVer'])
        : json['stockLastVer'].toInt();
  }
  if (json['discountPrice'] != null) {
    data.discountPrice = json['discountPrice'] is String
        ? int.tryParse(json['discountPrice'])
        : json['discountPrice'].toInt();
  }
  if (json['maxDiscountedPrice'] != null) {
    data.maxDiscountedPrice = json['maxDiscountedPrice'] is String
        ? int.tryParse(json['maxDiscountedPrice'])
        : json['maxDiscountedPrice'].toInt();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'].toString();
  }
  return data;
}

Map<String, dynamic>
    browseRecordsResponseListOrderEventOnshelfOnshelfSkusToJson(
        BrowseRecordsResponseListOrderEventOnshelfOnshelfSkus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['onshelfCode'] = entity.onshelfCode;
  data['storeCode'] = entity.storeCode;
  data['productCode'] = entity.productCode;
  data['name'] = entity.name;
  data['properties'] = entity.properties;
  data['price'] = entity.price;
  data['url'] = entity.url;
  data['priceChanged'] = entity.priceChanged;
  data['priceLastVer'] = entity.priceLastVer;
  data['stockChanged'] = entity.stockChanged;
  data['stockLastVer'] = entity.stockLastVer;
  data['discountPrice'] = entity.discountPrice;
  data['maxDiscountedPrice'] = entity.maxDiscountedPrice;
  data['priceYuan'] = entity.priceYuan;
  return data;
}

browseRecordsResponseListOrderEventOriginalEventProductsFromJson(
    BrowseRecordsResponseListOrderEventOriginalEventProducts data,
    Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['originalEventCode'] != null) {
    data.originalEventCode = json['originalEventCode'].toString();
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
  }
  if (json['discountPrice'] != null) {
    data.discountPrice = json['discountPrice'] is String
        ? int.tryParse(json['discountPrice'])
        : json['discountPrice'].toInt();
  }
  if (json['referencePrice'] != null) {
    data.referencePrice = json['referencePrice'] is String
        ? int.tryParse(json['referencePrice'])
        : json['referencePrice'].toInt();
  }
  return data;
}

Map<String, dynamic>
    browseRecordsResponseListOrderEventOriginalEventProductsToJson(
        BrowseRecordsResponseListOrderEventOriginalEventProducts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['originalEventCode'] = entity.originalEventCode;
  data['onshelfCode'] = entity.onshelfCode;
  data['skuProperties'] = entity.skuProperties;
  data['discountPrice'] = entity.discountPrice;
  data['referencePrice'] = entity.referencePrice;
  return data;
}

browseRecordsResponseListOrderEventFileJsonObjFromJson(
    BrowseRecordsResponseListOrderEventFileJsonObj data,
    Map<String, dynamic> json) {
  if (json['illustration'] != null) {
    data.illustration = (json['illustration'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['longPicture'] != null) {
    data.longPicture = (json['longPicture'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> browseRecordsResponseListOrderEventFileJsonObjToJson(
    BrowseRecordsResponseListOrderEventFileJsonObj entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['illustration'] = entity.illustration;
  data['longPicture'] = entity.longPicture;
  return data;
}
