import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_list.dart';

estateListFromJson(EstateList data, Map<String, dynamic> json) {
  if (json['orderKey'] != null) {
    data.orderKey = json['orderKey'];
  }
  if (json['orderSort'] != null) {
    data.orderSort = json['orderSort'];
  }
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['filterKey'] != null) {
    data.filterKey = json['filterKey'];
  }
  if (json['filter'] != null) {
    data.filter = json['filter'].toString();
  }
  if (json['extend'] != null) {
    data.extend = json['extend'];
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => EstateListList().fromJson(v))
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
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'].toString();
  }
  return data;
}

Map<String, dynamic> estateListToJson(EstateList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['orderSort'] = entity.orderSort;
  data['condition'] = entity.condition;
  data['filterKey'] = entity.filterKey;
  data['filter'] = entity.filter;
  data['extend'] = entity.extend;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['jumpEnable'] = entity.jumpEnable;
  data['searchValue'] = entity.searchValue;
  return data;
}

estateListListFromJson(EstateListList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'];
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'];
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'];
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['addressType'] != null) {
    data.addressType = json['addressType'].toString();
  }
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['lng'] != null) {
    data.lng =
        json['lng'] is String ? int.tryParse(json['lng']) : json['lng'].toInt();
  }
  if (json['lat'] != null) {
    data.lat =
        json['lat'] is String ? int.tryParse(json['lat']) : json['lat'].toInt();
  }
  if (json['maxPrice'] != null) {
    data.maxPrice = json['maxPrice'] is String
        ? int.tryParse(json['maxPrice'])
        : json['maxPrice'].toInt();
  }
  if (json['minPrice'] != null) {
    data.minPrice = json['minPrice'] is String
        ? int.tryParse(json['minPrice'])
        : json['minPrice'].toInt();
  }
  if (json['total'] != null) {
    data.total = json['total'] is String
        ? int.tryParse(json['total'])
        : json['total'].toInt();
  }
  if (json['totalNum'] != null) {
    data.totalNum = json['totalNum'] is String
        ? int.tryParse(json['totalNum'])
        : json['totalNum'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'];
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
  if (json['bonus'] != null) {
    data.bonus = json['bonus'] is String
        ? int.tryParse(json['bonus'])
        : json['bonus'].toInt();
  }
  if (json['product'] != null) {
    data.product = json['product'];
  }
  if (json['merchant'] != null) {
    data.merchant = json['merchant'];
  }
  if (json['onshelf'] != null) {
    data.onshelf = json['onshelf'];
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['introduce'] != null) {
    data.introduce = json['introduce'];
  }
  if (json['weightVideo'] != null) {
    data.weightVideo = json['weightVideo'] is String
        ? int.tryParse(json['weightVideo'])
        : json['weightVideo'].toInt();
  }
  if (json['weightMerchantType'] != null) {
    data.weightMerchantType = json['weightMerchantType'] is String
        ? int.tryParse(json['weightMerchantType'])
        : json['weightMerchantType'].toInt();
  }
  if (json['weightTypeCode'] != null) {
    data.weightTypeCode = json['weightTypeCode'] is String
        ? int.tryParse(json['weightTypeCode'])
        : json['weightTypeCode'].toInt();
  }
  if (json['weightManual'] != null) {
    data.weightManual = json['weightManual'] is String
        ? int.tryParse(json['weightManual'])
        : json['weightManual'].toInt();
  }
  if (json['weightBrower'] != null) {
    data.weightBrower = json['weightBrower'] is String
        ? int.tryParse(json['weightBrower'])
        : json['weightBrower'].toInt();
  }
  if (json['weightTime'] != null) {
    data.weightTime = json['weightTime'] is String
        ? int.tryParse(json['weightTime'])
        : json['weightTime'].toInt();
  }
  if (json['weightSale'] != null) {
    data.weightSale = json['weightSale'] is String
        ? int.tryParse(json['weightSale'])
        : json['weightSale'].toInt();
  }
  if (json['weightTimeC'] != null) {
    data.weightTimeC = json['weightTimeC'] is String
        ? int.tryParse(json['weightTimeC'])
        : json['weightTimeC'].toInt();
  }
  if (json['weightSaleC'] != null) {
    data.weightSaleC = json['weightSaleC'] is String
        ? int.tryParse(json['weightSaleC'])
        : json['weightSaleC'].toInt();
  }
  if (json['numPerUser'] != null) {
    data.numPerUser = json['numPerUser'] is String
        ? int.tryParse(json['numPerUser'])
        : json['numPerUser'].toInt();
  }
  if (json['address'] != null) {
    data.address = json['address'];
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'];
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['travelEventType'] != null) {
    data.travelEventType = json['travelEventType'];
  }
  if (json['travelEventTypeName'] != null) {
    data.travelEventTypeName = json['travelEventTypeName'];
  }
  if (json['estateInfo'] != null) {
    data.estateInfo = json['estateInfo'];
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'];
  }
  if (json['hasShareBonus'] != null) {
    data.hasShareBonus = json['hasShareBonus'] is String
        ? int.tryParse(json['hasShareBonus'])
        : json['hasShareBonus'].toInt();
  }
  if (json['activityInfo'] != null) {
    data.activityInfo = json['activityInfo'];
  }
  if (json['productStatus'] != null) {
    data.productStatus = json['productStatus'] is String
        ? int.tryParse(json['productStatus'])
        : json['productStatus'].toInt();
  }
  if (json['isPopular'] != null) {
    data.isPopular = json['isPopular'] is String
        ? int.tryParse(json['isPopular'])
        : json['isPopular'].toInt();
  }
  if (json['bizVideoOrderInfo'] != null) {
    data.bizVideoOrderInfo = json['bizVideoOrderInfo'];
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'];
  }
  if (json['productUrl'] != null) {
    data.productUrl = json['productUrl'].toString();
  }
  if (json['orderRealEstateAttach'] != null) {
    data.orderRealEstateAttach = EstateListListOrderRealEstateAttach()
        .fromJson(json['orderRealEstateAttach']);
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['weightTotal'] != null) {
    data.weightTotal = json['weightTotal'] is String
        ? int.tryParse(json['weightTotal'])
        : json['weightTotal'].toInt();
  }
  if (json['maxPriceYuan'] != null) {
    data.maxPriceYuan = json['maxPriceYuan'].toString();
  }
  if (json['minPriceYuan'] != null) {
    data.minPriceYuan = json['minPriceYuan'].toString();
  }
  return data;
}

Map<String, dynamic> estateListListToJson(EstateListList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['title'] = entity.title;
  data['description'] = entity.description;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['typeCode'] = entity.typeCode;
  data['addressType'] = entity.addressType;
  data['fileJson'] = entity.fileJson;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['maxPrice'] = entity.maxPrice;
  data['minPrice'] = entity.minPrice;
  data['total'] = entity.total;
  data['totalNum'] = entity.totalNum;
  data['status'] = entity.status;
  data['storeCode'] = entity.storeCode;
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['bonus'] = entity.bonus;
  data['product'] = entity.product;
  data['merchant'] = entity.merchant;
  data['onshelf'] = entity.onshelf;
  data['modifiedTime'] = entity.modifiedTime;
  data['introduce'] = entity.introduce;
  data['weightVideo'] = entity.weightVideo;
  data['weightMerchantType'] = entity.weightMerchantType;
  data['weightTypeCode'] = entity.weightTypeCode;
  data['weightManual'] = entity.weightManual;
  data['weightBrower'] = entity.weightBrower;
  data['weightTime'] = entity.weightTime;
  data['weightSale'] = entity.weightSale;
  data['weightTimeC'] = entity.weightTimeC;
  data['weightSaleC'] = entity.weightSaleC;
  data['numPerUser'] = entity.numPerUser;
  data['address'] = entity.address;
  data['onshelfCode'] = entity.onshelfCode;
  data['sort'] = entity.sort;
  data['travelEventType'] = entity.travelEventType;
  data['travelEventTypeName'] = entity.travelEventTypeName;
  data['estateInfo'] = entity.estateInfo;
  data['hot'] = entity.hot;
  data['distance'] = entity.distance;
  data['hasShareBonus'] = entity.hasShareBonus;
  data['activityInfo'] = entity.activityInfo;
  data['productStatus'] = entity.productStatus;
  data['isPopular'] = entity.isPopular;
  data['bizVideoOrderInfo'] = entity.bizVideoOrderInfo;
  data['productCode'] = entity.productCode;
  data['productUrl'] = entity.productUrl;
  data['orderRealEstateAttach'] = entity.orderRealEstateAttach?.toJson();
  data['statusName'] = entity.statusName;
  data['typeCodeName'] = entity.typeCodeName;
  data['weightTotal'] = entity.weightTotal;
  data['maxPriceYuan'] = entity.maxPriceYuan;
  data['minPriceYuan'] = entity.minPriceYuan;
  return data;
}

estateListListOrderRealEstateAttachFromJson(
    EstateListListOrderRealEstateAttach data, Map<String, dynamic> json) {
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['estateStatus'] != null) {
    data.estateStatus = json['estateStatus'] is String
        ? int.tryParse(json['estateStatus'])
        : json['estateStatus'].toInt();
  }
  if (json['sellingPriceType'] != null) {
    data.sellingPriceType = json['sellingPriceType'] is String
        ? int.tryParse(json['sellingPriceType'])
        : json['sellingPriceType'].toInt();
  }
  if (json['price'] != null) {
    data.price = json['price'].toString();
  }
  if (json['isNegotiable'] != null) {
    data.isNegotiable = json['isNegotiable'] is String
        ? int.tryParse(json['isNegotiable'])
        : json['isNegotiable'].toInt();
  }
  if (json['buildingArea'] != null) {
    data.buildingArea = json['buildingArea'].toString();
  }
  if (json['panoramicUrl'] != null) {
    data.panoramicUrl = json['panoramicUrl'];
  }
  if (json['editAddr'] != null) {
    data.editAddr = json['editAddr'].toString();
  }
  if (json['city'] != null) {
    data.city = json['city'].toString();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'].toString();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'].toString();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['unitDesc'] != null) {
    data.unitDesc = json['unitDesc'].toString();
  }
  if (json['projectType'] != null) {
    data.projectType = json['projectType'];
  }
  if (json['propertyType'] != null) {
    data.propertyType = json['propertyType'];
  }
  if (json['qualification'] != null) {
    data.qualification = json['qualification'];
  }
  if (json['estateExpandModules'] != null) {
    data.estateExpandModules = (json['estateExpandModules'] as List)
        .map((v) => EstateListListOrderRealEstateAttachEstateExpandModules()
            .fromJson(v))
        .toList();
  }
  if (json['estateSurroundingInfos'] != null) {
    data.estateSurroundingInfos = (json['estateSurroundingInfos'] as List)
        .map((v) => EstateListListOrderRealEstateAttachEstateSurroundingInfos()
            .fromJson(v))
        .toList();
  }
  if (json['estateUnitInfos'] != null) {
    data.estateUnitInfos = (json['estateUnitInfos'] as List)
        .map((v) =>
            EstateListListOrderRealEstateAttachEstateUnitInfos().fromJson(v))
        .toList();
  }
  if (json['estateTags'] != null) {
    data.estateTags = (json['estateTags'] as List)
        .map((v) => EstateListListOrderRealEstateAttachEstateTags().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> estateListListOrderRealEstateAttachToJson(
    EstateListListOrderRealEstateAttach entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['merchantCode'] = entity.merchantCode;
  data['title'] = entity.title;
  data['estateStatus'] = entity.estateStatus;
  data['sellingPriceType'] = entity.sellingPriceType;
  data['price'] = entity.price;
  data['isNegotiable'] = entity.isNegotiable;
  data['buildingArea'] = entity.buildingArea;
  data['panoramicUrl'] = entity.panoramicUrl;
  data['editAddr'] = entity.editAddr;
  data['city'] = entity.city;
  data['address'] = entity.address;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['coverImg'] = entity.coverImg;
  data['type'] = entity.type;
  data['unitDesc'] = entity.unitDesc;
  data['projectType'] = entity.projectType;
  data['propertyType'] = entity.propertyType;
  data['qualification'] = entity.qualification;
  data['estateExpandModules'] =
      entity.estateExpandModules?.map((v) => v.toJson())?.toList();
  data['estateSurroundingInfos'] =
      entity.estateSurroundingInfos?.map((v) => v.toJson())?.toList();
  data['estateUnitInfos'] =
      entity.estateUnitInfos?.map((v) => v.toJson())?.toList();
  data['estateTags'] = entity.estateTags?.map((v) => v.toJson())?.toList();
  return data;
}

estateListListOrderRealEstateAttachEstateExpandModulesFromJson(
    EstateListListOrderRealEstateAttachEstateExpandModules data,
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
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['contentJson'] != null) {
    data.contentJson = json['contentJson'];
  }
  if (json['entry'] != null) {
    data.entry = (json['entry'] as List)
        .map((v) =>
            EstateListListOrderRealEstateAttachEstateExpandModulesEntry()
                .fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic>
    estateListListOrderRealEstateAttachEstateExpandModulesToJson(
        EstateListListOrderRealEstateAttachEstateExpandModules entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['title'] = entity.title;
  data['type'] = entity.type;
  data['contentJson'] = entity.contentJson;
  data['entry'] = entity.entry?.map((v) => v.toJson())?.toList();
  return data;
}

estateListListOrderRealEstateAttachEstateExpandModulesEntryFromJson(
    EstateListListOrderRealEstateAttachEstateExpandModulesEntry data,
    Map<String, dynamic> json) {
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['details'] != null) {
    data.details = json['details'].toString();
  }
  return data;
}

Map<String, dynamic>
    estateListListOrderRealEstateAttachEstateExpandModulesEntryToJson(
        EstateListListOrderRealEstateAttachEstateExpandModulesEntry entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['title'] = entity.title;
  data['details'] = entity.details;
  return data;
}

estateListListOrderRealEstateAttachEstateSurroundingInfosFromJson(
    EstateListListOrderRealEstateAttachEstateSurroundingInfos data,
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
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'];
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['description'] != null) {
    data.description = json['description'];
  }
  if (json['lng'] != null) {
    data.lng = json['lng'];
  }
  if (json['lat'] != null) {
    data.lat = json['lat'];
  }
  return data;
}

Map<String, dynamic>
    estateListListOrderRealEstateAttachEstateSurroundingInfosToJson(
        EstateListListOrderRealEstateAttachEstateSurroundingInfos entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['estateCode'] = entity.estateCode;
  data['title'] = entity.title;
  data['tag'] = entity.tag;
  data['type'] = entity.type;
  data['description'] = entity.description;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  return data;
}

estateListListOrderRealEstateAttachEstateUnitInfosFromJson(
    EstateListListOrderRealEstateAttachEstateUnitInfos data,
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['sellingPriceType'] != null) {
    data.sellingPriceType = json['sellingPriceType'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'].toString();
  }
  if (json['isNegotiable'] != null) {
    data.isNegotiable = json['isNegotiable'] is String
        ? int.tryParse(json['isNegotiable'])
        : json['isNegotiable'].toInt();
  }
  if (json['unitStructure'] != null) {
    data.unitStructure = json['unitStructure'].toString();
  }
  if (json['usageArea'] != null) {
    data.usageArea = json['usageArea'].toString();
  }
  if (json['panoramicUrl'] != null) {
    data.panoramicUrl = json['panoramicUrl'].toString();
  }
  if (json['mediaJson'] != null) {
    data.mediaJson = json['mediaJson'];
  }
  if (json['medias'] != null) {
    data.medias = (json['medias'] as List)
        .map((v) => EstateListListOrderRealEstateAttachEstateUnitInfosMedias()
            .fromJson(v))
        .toList();
  }
  if (json['buildingArea'] != null) {
    data.buildingArea = json['buildingArea'].toString();
  }
  if (json['availableArea'] != null) {
    data.availableArea = json['availableArea'].toString();
  }
  if (json['unitType'] != null) {
    data.unitType = json['unitType'].toString();
  }
  if (json['floorHeight'] != null) {
    data.floorHeight = json['floorHeight'].toString();
  }
  if (json['unitDistribution'] != null) {
    data.unitDistribution = json['unitDistribution'].toString();
  }
  if (json['downPaymentRatio'] != null) {
    data.downPaymentRatio = json['downPaymentRatio'].toString();
  }
  if (json['property'] != null) {
    data.property = json['property'].toString();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'].toString();
  }
  if (json['unitTags'] != null) {
    data.unitTags = json['unitTags'];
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
  if (json['unitTagsList'] != null) {
    data.unitTagsList = (json['unitTagsList'] as List)
        .map((v) =>
            EstateListListOrderRealEstateAttachEstateUnitInfosUnitTagsList()
                .fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> estateListListOrderRealEstateAttachEstateUnitInfosToJson(
    EstateListListOrderRealEstateAttachEstateUnitInfos entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['estateCode'] = entity.estateCode;
  data['title'] = entity.title;
  data['sellingPriceType'] = entity.sellingPriceType;
  data['price'] = entity.price;
  data['isNegotiable'] = entity.isNegotiable;
  data['unitStructure'] = entity.unitStructure;
  data['usageArea'] = entity.usageArea;
  data['panoramicUrl'] = entity.panoramicUrl;
  data['mediaJson'] = entity.mediaJson;
  data['medias'] = entity.medias?.map((v) => v.toJson())?.toList();
  data['buildingArea'] = entity.buildingArea;
  data['availableArea'] = entity.availableArea;
  data['unitType'] = entity.unitType;
  data['floorHeight'] = entity.floorHeight;
  data['unitDistribution'] = entity.unitDistribution;
  data['downPaymentRatio'] = entity.downPaymentRatio;
  data['property'] = entity.property;
  data['coverImg'] = entity.coverImg;
  data['unitTags'] = entity.unitTags;
  data['unitModules'] = entity.unitModules;
  data['unitExpandModulesList'] = entity.unitExpandModulesList;
  data['unitTagsList'] = entity.unitTagsList?.map((v) => v.toJson())?.toList();
  return data;
}

estateListListOrderRealEstateAttachEstateUnitInfosMediasFromJson(
    EstateListListOrderRealEstateAttachEstateUnitInfosMedias data,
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
    estateListListOrderRealEstateAttachEstateUnitInfosMediasToJson(
        EstateListListOrderRealEstateAttachEstateUnitInfosMedias entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['url'] = entity.url;
  return data;
}

estateListListOrderRealEstateAttachEstateUnitInfosUnitTagsListFromJson(
    EstateListListOrderRealEstateAttachEstateUnitInfosUnitTagsList data,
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
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  return data;
}

Map<String, dynamic>
    estateListListOrderRealEstateAttachEstateUnitInfosUnitTagsListToJson(
        EstateListListOrderRealEstateAttachEstateUnitInfosUnitTagsList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['type'] = entity.type;
  data['tag'] = entity.tag;
  return data;
}

estateListListOrderRealEstateAttachEstateTagsFromJson(
    EstateListListOrderRealEstateAttachEstateTags data,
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
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  return data;
}

Map<String, dynamic> estateListListOrderRealEstateAttachEstateTagsToJson(
    EstateListListOrderRealEstateAttachEstateTags entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['type'] = entity.type;
  data['tag'] = entity.tag;
  return data;
}
