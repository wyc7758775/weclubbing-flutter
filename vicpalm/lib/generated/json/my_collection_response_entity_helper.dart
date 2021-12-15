import 'package:com_weclubbing_vicpalm/routes/user/models/my_collection_response_entity.dart';

myCollectionResponseEntityFromJson(
    MyCollectionResponseEntity data, Map<String, dynamic> json) {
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
        .map((v) => MyCollectionResponseList().fromJson(v))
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
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  return data;
}

Map<String, dynamic> myCollectionResponseEntityToJson(
    MyCollectionResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  return data;
}

myCollectionResponseListFromJson(
    MyCollectionResponseList data, Map<String, dynamic> json) {
  if (json['isChoose'] != null) {
    data.isChoose = json['isChoose'];
  }
  if (json['showMask'] != null) {
    data.showMask = json['showMask'];
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'] is String
        ? int.tryParse(json['type'])
        : json['type'].toInt();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['storeName'] != null) {
    data.storeName = json['storeName'].toString();
  }
  if (json['storeImg'] != null) {
    data.storeImg = json['storeImg'].toString();
  }
  if (json['bg'] != null) {
    data.bg = json['bg'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['contentCode'] != null) {
    data.contentCode = json['contentCode'].toString();
  }
  if (json['info'] != null) {
    data.info = MyCollectionResponseListInfo().fromJson(json['info']);
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  return data;
}

Map<String, dynamic> myCollectionResponseListToJson(
    MyCollectionResponseList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['isChoose'] = entity.isChoose;
  data['showMask'] = entity.showMask;
  data['code'] = entity.code;
  data['type'] = entity.type;
  data['storeCode'] = entity.storeCode;
  data['storeName'] = entity.storeName;
  data['storeImg'] = entity.storeImg;
  data['bg'] = entity.bg;
  data['createdTime'] = entity.createdTime;
  data['contentCode'] = entity.contentCode;
  data['info'] = entity.info?.toJson();
  data['typeName'] = entity.typeName;
  return data;
}

myCollectionResponseListInfoFromJson(
    MyCollectionResponseListInfo data, Map<String, dynamic> json) {
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['merchantStatus'] != null) {
    data.merchantStatus = json['merchantStatus'] is String
        ? int.tryParse(json['merchantStatus'])
        : json['merchantStatus'].toInt();
  }
  if (json['eventInfo'] != null) {
    data.eventInfo =
        MyCollectionResponseListInfoEventInfo().fromJson(json['eventInfo']);
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['minPrice'] != null) {
    data.minPrice = json['minPrice'] is String
        ? int.tryParse(json['minPrice'])
        : json['minPrice'].toInt();
  }
  if (json['productStatus'] != null) {
    data.productStatus = json['productStatus'] is String
        ? int.tryParse(json['productStatus'])
        : json['productStatus'].toInt();
  }
  if (json['maxPrice'] != null) {
    data.maxPrice = json['maxPrice'] is String
        ? int.tryParse(json['maxPrice'])
        : json['maxPrice'].toInt();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['productTypeCode'] != null) {
    data.productTypeCode = json['productTypeCode'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['fileUrls'] != null) {
    data.fileUrls = (json['fileUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['json'] != null) {
    data.json = json['json'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['hotRankProvince'] != null) {
    data.hotRankProvince = json['hotRankProvince'] is String
        ? int.tryParse(json['hotRankProvince'])
        : json['hotRankProvince'].toInt();
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['hotRankCountry'] != null) {
    data.hotRankCountry = json['hotRankCountry'] is String
        ? int.tryParse(json['hotRankCountry'])
        : json['hotRankCountry'].toInt();
  }
  if (json['bgs'] != null) {
    data.bgs =
        (json['bgs'] as List).map((v) => v.toString()).toList().cast<String>();
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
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
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['tagRankCountry'] != null) {
    data.tagRankCountry = json['tagRankCountry'] is String
        ? int.tryParse(json['tagRankCountry'])
        : json['tagRankCountry'].toInt();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['liveStatus'] != null) {
    data.liveStatus = json['liveStatus'] is String
        ? int.tryParse(json['liveStatus'])
        : json['liveStatus'].toInt();
  }
  return data;
}

Map<String, dynamic> myCollectionResponseListInfoToJson(
    MyCollectionResponseListInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['fileJson'] = entity.fileJson;
  data['merchantStatus'] = entity.merchantStatus;
  data['eventInfo'] = entity.eventInfo?.toJson();
  data['code'] = entity.code;
  data['minPrice'] = entity.minPrice;
  data['productStatus'] = entity.productStatus;
  data['maxPrice'] = entity.maxPrice;
  data['title'] = entity.title;
  data['url'] = entity.url;
  data['productTypeCode'] = entity.productTypeCode;
  data['status'] = entity.status;
  data['typeCode'] = entity.typeCode;
  data['description'] = entity.description;
  data['fileUrls'] = entity.fileUrls;
  data['json'] = entity.json;
  data['id'] = entity.id;
  data['tagCode'] = entity.tagCode;
  data['lng'] = entity.lng;
  data['hidden'] = entity.hidden;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['hot'] = entity.hot;
  data['tagName'] = entity.tagName;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['bgs'] = entity.bgs;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['name'] = entity.name;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['lat'] = entity.lat;
  data['liveStatus'] = entity.liveStatus;
  return data;
}

myCollectionResponseListInfoEventInfoFromJson(
    MyCollectionResponseListInfoEventInfo data, Map<String, dynamic> json) {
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
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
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
  if (json['product'] != null) {
    data.product = MyCollectionResponseListInfoEventInfoProduct()
        .fromJson(json['product']);
  }
  if (json['merchant'] != null) {
    data.merchant = MyCollectionResponseListInfoEventInfoMerchant()
        .fromJson(json['merchant']);
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  if (json['maxPriceYuan'] != null) {
    data.maxPriceYuan = json['maxPriceYuan'].toString();
  }
  if (json['minPriceYuan'] != null) {
    data.minPriceYuan = json['minPriceYuan'].toString();
  }
  return data;
}

Map<String, dynamic> myCollectionResponseListInfoEventInfoToJson(
    MyCollectionResponseListInfoEventInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['title'] = entity.title;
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
  data['product'] = entity.product?.toJson();
  data['merchant'] = entity.merchant?.toJson();
  data['statusName'] = entity.statusName;
  data['typeCodeName'] = entity.typeCodeName;
  data['statusStr'] = entity.statusStr;
  data['maxPriceYuan'] = entity.maxPriceYuan;
  data['minPriceYuan'] = entity.minPriceYuan;
  return data;
}

myCollectionResponseListInfoEventInfoProductFromJson(
    MyCollectionResponseListInfoEventInfoProduct data,
    Map<String, dynamic> json) {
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
  return data;
}

Map<String, dynamic> myCollectionResponseListInfoEventInfoProductToJson(
    MyCollectionResponseListInfoEventInfoProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['id'] = entity.id;
  data['typeCode'] = entity.typeCode;
  return data;
}

myCollectionResponseListInfoEventInfoMerchantFromJson(
    MyCollectionResponseListInfoEventInfoMerchant data,
    Map<String, dynamic> json) {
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

Map<String, dynamic> myCollectionResponseListInfoEventInfoMerchantToJson(
    MyCollectionResponseListInfoEventInfoMerchant entity) {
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
