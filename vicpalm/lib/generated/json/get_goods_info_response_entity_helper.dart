import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';

getGoodsInfoResponseDataFromJson(
    GetGoodsInfoResponseData data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['bonus'] != null) {
    data.bonus = json['bonus'] is String
        ? int.tryParse(json['bonus'])
        : json['bonus'].toInt();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['isTimeoutReaded'] != null) {
    data.isTimeoutReaded = json['isTimeoutReaded'] is String
        ? int.tryParse(json['isTimeoutReaded'])
        : json['isTimeoutReaded'].toInt();
  }
  if (json['isDraftReaded'] != null) {
    data.isDraftReaded = json['isDraftReaded'] is String
        ? int.tryParse(json['isDraftReaded'])
        : json['isDraftReaded'].toInt();
  }
  if (json['rebateEventProducts'] != null) {
    data.rebateEventProducts = (json['rebateEventProducts'] as List)
        .map((v) => GetGoodsInfoResponseDataRebateEventProducts().fromJson(v))
        .toList();
  }
  if (json['areaName'] != null) {
    data.areaName = json['areaName'].toString();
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
    data.onshelf = GetGoodsInfoResponseDataOnshelf().fromJson(json['onshelf']);
  }
  if (json['addressType'] != null) {
    data.addressType = json['addressType'].toString();
  }
  if (json['merchant'] != null) {
    data.merchant =
        GetGoodsInfoResponseDataMerchant().fromJson(json['merchant']);
  }
  if (json['chargeEnum'] != null) {
    data.chargeEnum = json['chargeEnum'].toString();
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
    data.linkman = json['linkman'].toString();
  }
  if (json['tags'] != null) {
    data.tags =
        (json['tags'] as List).map((v) => v.toString()).toList().cast<String>();
  }
  if (json['areaCode'] != null) {
    data.areaCode = json['areaCode'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['provinceName'] != null) {
    data.provinceName = json['provinceName'].toString();
  }
  if (json['productTypeCode'] != null) {
    data.productTypeCode = json['productTypeCode'].toString();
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
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'].toString();
  }
  if (json['discountPrice'] != null) {
    data.discountPrice = json['discountPrice'] is String
        ? int.tryParse(json['discountPrice'])
        : json['discountPrice'].toInt();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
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
    data.cityName = json['cityName'].toString();
  }
  if (json['rebateEventCode'] != null) {
    data.rebateEventCode = json['rebateEventCode'].toString();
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
    data.fileJsonObj =
        GetGoodsInfoResponseDataFileJsonObj().fromJson(json['fileJsonObj']);
  }
  if (json['bonusYuan'] != null) {
    data.bonusYuan = json['bonusYuan'] is String
        ? int.tryParse(json['bonusYuan'])
        : json['bonusYuan'].toInt();
  }
  if (json['product'] != null) {
    data.product = GetGoodsInfoResponseDataProduct().fromJson(json['product']);
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['charge'] != null) {
    data.charge = json['charge'] is String
        ? int.tryParse(json['charge'])
        : json['charge'].toInt();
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
    data.provinceCode = json['provinceCode'].toString();
  }
  if (json['eventSales'] != null) {
    data.eventSales =
        GetGoodsInfoResponseDataRebateEventSales().fromJson(json['eventSales']);
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['categoryCodes'] != null) {
    data.categoryCodes = (json['categoryCodes'] as List)
        .map((v) => CategoryCodesEntity().fromJson(v))
        .toList();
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
  if (json['showStorePhone'] != null) {
    data.showStorePhone = json['showStorePhone'] is String
        ? int.tryParse(json['showStorePhone'])
        : json['showStorePhone'].toInt();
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
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'] is String
        ? int.tryParse(json['priceYuan'])
        : json['priceYuan'].toInt();
  }
  if (json['discounPriceYuan'] != null) {
    data.discounPriceYuan = json['discounPriceYuan'] is String
        ? int.tryParse(json['discounPriceYuan'])
        : json['discounPriceYuan'].toInt();
  }
  if (json['inRewardEventProduct'] != null) {
    data.inRewardEventProduct = (json['inRewardEventProduct'] as List)
        .map((v) => GetGoodsInfoInRewardEventProduct().fromJson(v))
        .toList();
  }
  if (json['originalEventProducts'] != null) {
    data.originalEventProducts = (json['originalEventProducts'] as List)
        .map((v) => GetGoodsInfoOriginalEventProduct().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoResponseDataToJson(
    GetGoodsInfoResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['tagCode'] = entity.tagCode;
  data['bonus'] = entity.bonus;
  data['num'] = entity.num;
  data['isTimeoutReaded'] = entity.isTimeoutReaded;
  data['isDraftReaded'] = entity.isDraftReaded;
  data['rebateEventProducts'] =
      entity.rebateEventProducts?.map((v) => v.toJson())?.toList();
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
  data['chargeEnum'] = entity.chargeEnum;
  data['sort'] = entity.sort;
  data['version'] = entity.version;
  data['linkman'] = entity.linkman;
  data['tags'] = entity.tags;
  data['areaCode'] = entity.areaCode;
  data['phone'] = entity.phone;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['provinceName'] = entity.provinceName;
  data['productTypeCode'] = entity.productTypeCode;
  data['status'] = entity.status;
  data['storeCode'] = entity.storeCode;
  data['code'] = entity.code;
  data['statusStr'] = entity.statusStr;
  data['cityCode'] = entity.cityCode;
  data['discountPrice'] = entity.discountPrice;
  data['description'] = entity.description;
  data['title'] = entity.title;
  data['total'] = entity.total;
  data['attendNum'] = entity.attendNum;
  data['favoritesUserId'] = entity.favoritesUserId;
  data['cityName'] = entity.cityName;
  data['rebateEventCode'] = entity.rebateEventCode;
  data['isVipStore'] = entity.isVipStore;
  data['startTime'] = entity.startTime;
  data['fileJsonObj'] = entity.fileJsonObj?.toJson();
  data['bonusYuan'] = entity.bonusYuan;
  data['product'] = entity.product?.toJson();
  data['address'] = entity.address;
  data['charge'] = entity.charge;
  data['createdUserId'] = entity.createdUserId;
  data['addressTypeEnum'] = entity.addressTypeEnum;
  data['introduce'] = entity.introduce;
  data['provinceCode'] = entity.provinceCode;
  data['eventSales'] = entity.eventSales?.toJson();
  data['tagName'] = entity.tagName;
  data['categoryCodes'] =
      entity.categoryCodes?.map((v) => v.toJson())?.toList();
  data['url'] = entity.url;
  data['typeCode'] = entity.typeCode;
  data['productCode'] = entity.productCode;
  data['showStorePhone'] = entity.showStorePhone;
  data['onshelfCode'] = entity.onshelfCode;
  data['showStorePhoneEnum'] = entity.showStorePhoneEnum;
  data['addressTypeName'] = entity.addressTypeName;
  data['endTime'] = entity.endTime;
  data['priceYuan'] = entity.priceYuan;
  data['discounPriceYuan'] = entity.discounPriceYuan;
  data['inRewardEventProduct'] =
      entity.inRewardEventProduct?.map((v) => v.toJson())?.toList();
  data['originalEventProducts'] =
      entity.originalEventProducts?.map((v) => v.toJson())?.toList();
  return data;
}

getGoodsInfoInRewardEventProductFromJson(
    GetGoodsInfoInRewardEventProduct data, Map<String, dynamic> json) {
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
  if (json['bonus'] != null) {
    data.bonus = json['bonus'] is String
        ? int.tryParse(json['bonus'])
        : json['bonus'].toInt();
  }
  if (json['managerBonus'] != null) {
    data.managerBonus = json['managerBonus'] is String
        ? int.tryParse(json['managerBonus'])
        : json['managerBonus'].toInt();
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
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
  if (json['discountPrice'] != null) {
    data.discountPrice = json['discountPrice'] is String
        ? int.tryParse(json['discountPrice'])
        : json['discountPrice'].toInt();
  }
  if (json['inRewardEventCode'] != null) {
    data.inRewardEventCode = json['inRewardEventCode'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoInRewardEventProductToJson(
    GetGoodsInfoInRewardEventProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['skuProperties'] = entity.skuProperties;
  data['referencePrice'] = entity.referencePrice;
  data['code'] = entity.code;
  data['bonus'] = entity.bonus;
  data['managerBonus'] = entity.managerBonus;
  data['onshelfCode'] = entity.onshelfCode;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['discountPrice'] = entity.discountPrice;
  data['inRewardEventCode'] = entity.inRewardEventCode;
  data['id'] = entity.id;
  return data;
}

getGoodsInfoOriginalEventProductFromJson(
    GetGoodsInfoOriginalEventProduct data, Map<String, dynamic> json) {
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
  if (json['originalEventCode'] != null) {
    data.originalEventCode = json['originalEventCode'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoOriginalEventProductToJson(
    GetGoodsInfoOriginalEventProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['skuProperties'] = entity.skuProperties;
  data['referencePrice'] = entity.referencePrice;
  data['code'] = entity.code;
  data['onshelfCode'] = entity.onshelfCode;
  data['discountPrice'] = entity.discountPrice;
  data['originalEventCode'] = entity.originalEventCode;
  data['id'] = entity.id;
  return data;
}

getGoodsInfoResponseDataRebateEventSalesFromJson(
    GetGoodsInfoResponseDataRebateEventSales data, Map<String, dynamic> json) {
  if (json['totalNum'] != null) {
    data.totalNum = json['totalNum'] is String
        ? int.tryParse(json['totalNum'])
        : json['totalNum'].toInt();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoResponseDataRebateEventSalesToJson(
    GetGoodsInfoResponseDataRebateEventSales entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['totalNum'] = entity.totalNum;
  return data;
}

getGoodsInfoResponseDataRebateEventProductsFromJson(
    GetGoodsInfoResponseDataRebateEventProducts data,
    Map<String, dynamic> json) {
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
  if (json['bonus'] != null) {
    data.bonus = json['bonus'] is String
        ? int.tryParse(json['bonus'])
        : json['bonus'].toInt();
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['rebateEventCode'] != null) {
    data.rebateEventCode = json['rebateEventCode'].toString();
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

Map<String, dynamic> getGoodsInfoResponseDataRebateEventProductsToJson(
    GetGoodsInfoResponseDataRebateEventProducts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['skuProperties'] = entity.skuProperties;
  data['referencePrice'] = entity.referencePrice;
  data['code'] = entity.code;
  data['bonus'] = entity.bonus;
  data['onshelfCode'] = entity.onshelfCode;
  data['rebateEventCode'] = entity.rebateEventCode;
  data['discountPrice'] = entity.discountPrice;
  data['id'] = entity.id;
  return data;
}

getGoodsInfoResponseDataOnshelfFromJson(
    GetGoodsInfoResponseDataOnshelf data, Map<String, dynamic> json) {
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
    data.description = json['description'].toString();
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
        .map((v) => GetGoodsInfoResponseDataOnshelfOnshelfSkus().fromJson(v))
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

Map<String, dynamic> getGoodsInfoResponseDataOnshelfToJson(
    GetGoodsInfoResponseDataOnshelf entity) {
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

getGoodsInfoResponseDataOnshelfOnshelfSkusFromJson(
    GetGoodsInfoResponseDataOnshelfOnshelfSkus data,
    Map<String, dynamic> json) {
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
    data.url = json['url'].toString();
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
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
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

Map<String, dynamic> getGoodsInfoResponseDataOnshelfOnshelfSkusToJson(
    GetGoodsInfoResponseDataOnshelfOnshelfSkus entity) {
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
  data['skuProperties'] = entity.skuProperties;
  data['status'] = entity.status;
  data['storeCode'] = entity.storeCode;
  return data;
}

getGoodsInfoResponseDataMerchantFromJson(
    GetGoodsInfoResponseDataMerchant data, Map<String, dynamic> json) {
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
  if (json['role'] != null) {
    data.role = json['role'].toString();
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
    data.merchantCity = GetGoodsInfoResponseDataMerchantMerchantCity()
        .fromJson(json['merchantCity']);
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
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
  if (json['ultimateET'] != null) {
    data.ultimateET = json['ultimateET'] is String
        ? int.tryParse(json['ultimateET'])
        : json['ultimateET'].toInt();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? int.tryParse(json['distance'])
        : json['distance'].toInt();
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
    data.openingTime = json['openingTime'].toString();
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
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince = GetGoodsInfoResponseDataMerchantMerchantProvince()
        .fromJson(json['merchantProvince']);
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
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? int.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toInt();
  }
  if (json['checkInType'] != null) {
    data.checkInType = json['checkInType'].toString();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoResponseDataMerchantToJson(
    GetGoodsInfoResponseDataMerchant entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['checkInET'] = entity.checkInET;
  data['modifiedTime'] = entity.modifiedTime;
  data['role'] = entity.role;
  data['tagCode'] = entity.tagCode;
  data['headimg'] = entity.headimg;
  data['userPhone'] = entity.userPhone;
  data['channel'] = entity.channel;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['trial'] = entity.trial;
  data['hotRankLocal'] = entity.hotRankLocal;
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
  data['natureName'] = entity.natureName;
  data['userNickname'] = entity.userNickname;
  data['trialChannel'] = entity.trialChannel;
  data['promoterId'] = entity.promoterId;
  data['ultimateET'] = entity.ultimateET;
  data['phone'] = entity.phone;
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['status'] = entity.status;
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
  data['eventNews'] = entity.eventNews;
  data['cardNum'] = entity.cardNum;
  data['channelET'] = entity.channelET;
  data['checkInST'] = entity.checkInST;
  data['tagNameBig'] = entity.tagNameBig;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['statusName'] = entity.statusName;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['certified'] = entity.certified;
  data['addr'] = entity.addr;
  data['merchantType'] = entity.merchantType;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['nature'] = entity.nature;
  data['merchantProvince'] = entity.merchantProvince?.toJson();
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['tagName'] = entity.tagName;
  data['userName'] = entity.userName;
  data['userId'] = entity.userId;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['userHeadimg'] = entity.userHeadimg;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['offlinePayment'] = entity.offlinePayment;
  data['checkInType'] = entity.checkInType;
  return data;
}

getGoodsInfoResponseDataMerchantMerchantCityFromJson(
    GetGoodsInfoResponseDataMerchantMerchantCity data,
    Map<String, dynamic> json) {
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

Map<String, dynamic> getGoodsInfoResponseDataMerchantMerchantCityToJson(
    GetGoodsInfoResponseDataMerchantMerchantCity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['agentUserName'] = entity.agentUserName;
  data['lng'] = entity.lng;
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

getGoodsInfoResponseDataMerchantMerchantProvinceFromJson(
    GetGoodsInfoResponseDataMerchantMerchantProvince data,
    Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['lng'] != null) {
    data.lng =
        json['lng'] is String ? int.tryParse(json['lng']) : json['lng'].toInt();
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
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['lat'] != null) {
    data.lat =
        json['lat'] is String ? int.tryParse(json['lat']) : json['lat'].toInt();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoResponseDataMerchantMerchantProvinceToJson(
    GetGoodsInfoResponseDataMerchantMerchantProvince entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['lng'] = entity.lng;
  data['sort'] = entity.sort;
  data['tid'] = entity.tid;
  data['pcodeStr'] = entity.pcodeStr;
  data['agentUserId'] = entity.agentUserId;
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['lat'] = entity.lat;
  return data;
}

getGoodsInfoResponseDataFileJsonObjFromJson(
    GetGoodsInfoResponseDataFileJsonObj data, Map<String, dynamic> json) {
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

Map<String, dynamic> getGoodsInfoResponseDataFileJsonObjToJson(
    GetGoodsInfoResponseDataFileJsonObj entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['illustration'] = entity.illustration;
  data['longPicture'] = entity.longPicture;
  return data;
}

getGoodsInfoResponseDataProductFromJson(
    GetGoodsInfoResponseDataProduct data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['returnAble'] != null) {
    data.returnAble = json['returnAble'] is String
        ? int.tryParse(json['returnAble'])
        : json['returnAble'].toInt();
  }
  if (json['autoFinishTime'] != null) {
    data.autoFinishTime = json['autoFinishTime'] is String
        ? int.tryParse(json['autoFinishTime'])
        : json['autoFinishTime'].toInt();
  }
  if (json['isDraftReaded'] != null) {
    data.isDraftReaded = json['isDraftReaded'] is String
        ? int.tryParse(json['isDraftReaded'])
        : json['isDraftReaded'].toInt();
  }
  if (json['logistictempCode'] != null) {
    data.logistictempCode = json['logistictempCode'].toString();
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
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['agented'] != null) {
    data.agented = json['agented'];
  }
  if (json['returnAbleEnum'] != null) {
    data.returnAbleEnum = json['returnAbleEnum'].toString();
  }
  if (json['onshelfNum'] != null) {
    data.onshelfNum = json['onshelfNum'] is String
        ? int.tryParse(json['onshelfNum'])
        : json['onshelfNum'].toInt();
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
  if (json['skus'] != null) {
    data.skus = (json['skus'] as List)
        .map((v) => GetGoodsInfoResponseDataProductSkus().fromJson(v))
        .toList();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['sourceTypeName'] != null) {
    data.sourceTypeName = json['sourceTypeName'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['isLockSku'] != null) {
    data.isLockSku = json['isLockSku'] is String
        ? int.tryParse(json['isLockSku'])
        : json['isLockSku'].toInt();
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
  if (json['skuName'] != null) {
    data.skuName = json['skuName'].toString();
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
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? int.tryParse(json['startTime'])
        : json['startTime'].toInt();
  }
  if (json['delayHours'] != null) {
    data.delayHours = json['delayHours'] is String
        ? int.tryParse(json['delayHours'])
        : json['delayHours'].toInt();
  }
  if (json['fileJsonObj'] != null) {
    data.fileJsonObj = GetGoodsInfoResponseDataProductFileJsonObj()
        .fromJson(json['fileJsonObj']);
  }
  if (json['autoAgentEnum'] != null) {
    data.autoAgentEnum = json['autoAgentEnum'].toString();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'] is String
        ? int.tryParse(json['createdUserId'])
        : json['createdUserId'].toInt();
  }
  if (json['introduce'] != null) {
    data.introduce = json['introduce'].toString();
  }
  if (json['store'] != null) {
    data.store = GetGoodsInfoResponseDataProductStore().fromJson(json['store']);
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
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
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
        ? int.tryParse(json['priceYuan'])
        : json['priceYuan'].toInt();
  }
  if (json['houseEventCount'] != null) {
    data.houseEventCount = json['houseEventCount'] is String
        ? int.tryParse(json['houseEventCount'])
        : json['houseEventCount'].toInt();
  }
  if (json['orderRealEstateAttach'] != null) {
    data.orderRealEstateAttach =
        GetGoodsInfoResponseDataProductOrderRealEstateAttach()
            .fromJson(json['orderRealEstateAttach']);
  }
  return data;
}

Map<String, dynamic> getGoodsInfoResponseDataProductToJson(
    GetGoodsInfoResponseDataProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['returnAble'] = entity.returnAble;
  data['autoFinishTime'] = entity.autoFinishTime;
  data['isDraftReaded'] = entity.isDraftReaded;
  data['logistictempCode'] = entity.logistictempCode;
  data['price'] = entity.price;
  data['draft'] = entity.draft;
  data['createdTime'] = entity.createdTime;
  data['autoDrawback'] = entity.autoDrawback;
  data['id'] = entity.id;
  data['stock'] = entity.stock;
  data['fileJson'] = entity.fileJson;
  data['agented'] = entity.agented;
  data['returnAbleEnum'] = entity.returnAbleEnum;
  data['onshelfNum'] = entity.onshelfNum;
  data['sourceType'] = entity.sourceType;
  data['name'] = entity.name;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['isLockInrewardBonus'] = entity.isLockInrewardBonus;
  data['status'] = entity.status;
  data['storeCode'] = entity.storeCode;
  data['code'] = entity.code;
  data['skus'] = entity.skus?.map((v) => v.toJson())?.toList();
  data['hidden'] = entity.hidden;
  data['sourceTypeName'] = entity.sourceTypeName;
  data['description'] = entity.description;
  data['isLockSku'] = entity.isLockSku;
  data['autoAgent'] = entity.autoAgent;
  data['agentNum'] = entity.agentNum;
  data['skuName'] = entity.skuName;
  data['agentUnreaded'] = entity.agentUnreaded;
  data['numPerUser'] = entity.numPerUser;
  data['statusName'] = entity.statusName;
  data['startTime'] = entity.startTime;
  data['delayHours'] = entity.delayHours;
  data['fileJsonObj'] = entity.fileJsonObj?.toJson();
  data['autoAgentEnum'] = entity.autoAgentEnum;
  data['createdUserId'] = entity.createdUserId;
  data['introduce'] = entity.introduce;
  data['store'] = entity.store?.toJson();
  data['url'] = entity.url;
  data['typeCode'] = entity.typeCode;
  data['autoDrawbackEnum'] = entity.autoDrawbackEnum;
  data['skuProperties'] = entity.skuProperties;
  data['sourceTypeEnum'] = entity.sourceTypeEnum;
  data['sellOut'] = entity.sellOut;
  data['endTime'] = entity.endTime;
  data['priceYuan'] = entity.priceYuan;
  data['houseEventCount'] = entity.houseEventCount;
  data['orderRealEstateAttach'] = entity.orderRealEstateAttach?.toJson();
  return data;
}

getGoodsInfoResponseDataProductOrderRealEstateAttachFromJson(
    GetGoodsInfoResponseDataProductOrderRealEstateAttach data,
    Map<String, dynamic> json) {
  if (json['panoramicUrl'] != null) {
    data.panoramicUrl = json['panoramicUrl'].toString();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'].toString();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoResponseDataProductOrderRealEstateAttachToJson(
    GetGoodsInfoResponseDataProductOrderRealEstateAttach entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['panoramicUrl'] = entity.panoramicUrl;
  data['coverImg'] = entity.coverImg;
  return data;
}

getGoodsInfoResponseDataProductSkusFromJson(
    GetGoodsInfoResponseDataProductSkus data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['suggestedPriceYuan'] != null) {
    data.suggestedPriceYuan = json['suggestedPriceYuan'].toString();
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
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['damagePriceYuan'] != null) {
    data.damagePriceYuan = json['damagePriceYuan'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['sharePartnerBonus'] != null) {
    data.sharePartnerBonus = json['sharePartnerBonus'] is String
        ? int.tryParse(json['sharePartnerBonus'])
        : json['sharePartnerBonus'].toInt();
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
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['properties'] != null) {
    data.properties = json['properties'].toString();
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoResponseDataProductSkusToJson(
    GetGoodsInfoResponseDataProductSkus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['suggestedPriceYuan'] = entity.suggestedPriceYuan;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['weight'] = entity.weight;
  data['damagePrice'] = entity.damagePrice;
  data['productCode'] = entity.productCode;
  data['damagePriceYuan'] = entity.damagePriceYuan;
  data['price'] = entity.price;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['name'] = entity.name;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['priceYuan'] = entity.priceYuan;
  data['stock'] = entity.stock;
  data['properties'] = entity.properties;
  data['skuProperties'] = entity.skuProperties;
  data['status'] = entity.status;
  return data;
}

getGoodsInfoResponseDataProductFileJsonObjFromJson(
    GetGoodsInfoResponseDataProductFileJsonObj data,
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

Map<String, dynamic> getGoodsInfoResponseDataProductFileJsonObjToJson(
    GetGoodsInfoResponseDataProductFileJsonObj entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['illustration'] = entity.illustration;
  data['longPicture'] = entity.longPicture;
  return data;
}

getGoodsInfoResponseDataProductStoreFromJson(
    GetGoodsInfoResponseDataProductStore data, Map<String, dynamic> json) {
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
    data.merchantCity = GetGoodsInfoResponseDataProductStoreMerchantCity()
        .fromJson(json['merchantCity']);
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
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
  if (json['ultimateET'] != null) {
    data.ultimateET = json['ultimateET'] is String
        ? int.tryParse(json['ultimateET'])
        : json['ultimateET'].toInt();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? int.tryParse(json['distance'])
        : json['distance'].toInt();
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
    data.openingTime = json['openingTime'].toString();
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
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince =
        GetGoodsInfoResponseDataProductStoreMerchantProvince()
            .fromJson(json['merchantProvince']);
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
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? int.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toInt();
  }
  if (json['checkInType'] != null) {
    data.checkInType = json['checkInType'].toString();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoResponseDataProductStoreToJson(
    GetGoodsInfoResponseDataProductStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['checkInET'] = entity.checkInET;
  data['modifiedTime'] = entity.modifiedTime;
  data['tagCode'] = entity.tagCode;
  data['headimg'] = entity.headimg;
  data['userPhone'] = entity.userPhone;
  data['channel'] = entity.channel;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['trial'] = entity.trial;
  data['hotRankLocal'] = entity.hotRankLocal;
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
  data['natureName'] = entity.natureName;
  data['userNickname'] = entity.userNickname;
  data['trialChannel'] = entity.trialChannel;
  data['promoterId'] = entity.promoterId;
  data['ultimateET'] = entity.ultimateET;
  data['phone'] = entity.phone;
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['status'] = entity.status;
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
  data['eventNews'] = entity.eventNews;
  data['cardNum'] = entity.cardNum;
  data['channelET'] = entity.channelET;
  data['checkInST'] = entity.checkInST;
  data['tagNameBig'] = entity.tagNameBig;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['statusName'] = entity.statusName;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['certified'] = entity.certified;
  data['addr'] = entity.addr;
  data['merchantType'] = entity.merchantType;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['nature'] = entity.nature;
  data['merchantProvince'] = entity.merchantProvince?.toJson();
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['tagName'] = entity.tagName;
  data['userName'] = entity.userName;
  data['userId'] = entity.userId;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['userHeadimg'] = entity.userHeadimg;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['offlinePayment'] = entity.offlinePayment;
  data['checkInType'] = entity.checkInType;
  return data;
}

getGoodsInfoResponseDataProductStoreMerchantCityFromJson(
    GetGoodsInfoResponseDataProductStoreMerchantCity data,
    Map<String, dynamic> json) {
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

Map<String, dynamic> getGoodsInfoResponseDataProductStoreMerchantCityToJson(
    GetGoodsInfoResponseDataProductStoreMerchantCity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['agentUserName'] = entity.agentUserName;
  data['lng'] = entity.lng;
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

getGoodsInfoResponseDataProductStoreMerchantProvinceFromJson(
    GetGoodsInfoResponseDataProductStoreMerchantProvince data,
    Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['lng'] != null) {
    data.lng =
        json['lng'] is String ? int.tryParse(json['lng']) : json['lng'].toInt();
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
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['lat'] != null) {
    data.lat =
        json['lat'] is String ? int.tryParse(json['lat']) : json['lat'].toInt();
  }
  return data;
}

Map<String, dynamic> getGoodsInfoResponseDataProductStoreMerchantProvinceToJson(
    GetGoodsInfoResponseDataProductStoreMerchantProvince entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['lng'] = entity.lng;
  data['sort'] = entity.sort;
  data['tid'] = entity.tid;
  data['pcodeStr'] = entity.pcodeStr;
  data['agentUserId'] = entity.agentUserId;
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['lat'] = entity.lat;
  return data;
}

categoryCodesEntityFromJson(
    CategoryCodesEntity data, Map<String, dynamic> json) {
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

Map<String, dynamic> categoryCodesEntityToJson(CategoryCodesEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['count'] = entity.count;
  return data;
}
