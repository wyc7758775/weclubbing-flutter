import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';

companyGoodsFromJson(CompanyGoods data, Map<String, dynamic> json) {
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
    data.filter = json['filter'];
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
        .map((v) => CompanyGoodsList().fromJson(v))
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
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> companyGoodsToJson(CompanyGoods entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['orderSort'] = entity.orderSort;
  data['condition'] = entity.condition;
  data['filterKey'] = entity.filterKey;
  data['filter'] = entity.filter;
  data['extend'] = entity.extend;
  data['count'] = entity.count;
  data['list'] = entity.xList.map((v) => v.toJson()).toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['searchValue'] = entity.searchValue;
  return data;
}

companyGoodsListFromJson(CompanyGoodsList data, Map<String, dynamic> json) {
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
    data.description = json['description'].toString();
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
    data.product = CompanyGoodsListProduct().fromJson(json['product']);
  }
  if (json['merchant'] != null) {
    data.merchant = CompanyGoodsListMerchant().fromJson(json['merchant']);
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
  if (json['maxPriceYuan'] != null) {
    data.maxPriceYuan = json['maxPriceYuan'].toString();
  }
  if (json['minPriceYuan'] != null) {
    data.minPriceYuan = json['minPriceYuan'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['weightTotal'] != null) {
    data.weightTotal = json['weightTotal'] is String
        ? int.tryParse(json['weightTotal'])
        : json['weightTotal'].toInt();
  }
  return data;
}

Map<String, dynamic> companyGoodsListToJson(CompanyGoodsList entity) {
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
  data['product'] = entity.product.toJson();
  data['merchant'] = entity.merchant.toJson();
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
  data['sort'] = entity.sort;
  data['travelEventType'] = entity.travelEventType;
  data['travelEventTypeName'] = entity.travelEventTypeName;
  data['estateInfo'] = entity.estateInfo;
  data['hot'] = entity.hot;
  data['distance'] = entity.distance;
  data['hasShareBonus'] = entity.hasShareBonus;
  data['maxPriceYuan'] = entity.maxPriceYuan;
  data['minPriceYuan'] = entity.minPriceYuan;
  data['typeCodeName'] = entity.typeCodeName;
  data['statusName'] = entity.statusName;
  data['weightTotal'] = entity.weightTotal;
  return data;
}

companyGoodsListProductFromJson(
    CompanyGoodsListProduct data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> companyGoodsListProductToJson(
    CompanyGoodsListProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['id'] = entity.id;
  data['typeCode'] = entity.typeCode;
  data['status'] = entity.status;
  return data;
}

companyGoodsListMerchantFromJson(
    CompanyGoodsListMerchant data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = (json['bgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  return data;
}

Map<String, dynamic> companyGoodsListMerchantToJson(
    CompanyGoodsListMerchant entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['lng'] = entity.lng;
  data['bgUrls'] = entity.bgUrls;
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  data['lat'] = entity.lat;
  return data;
}
