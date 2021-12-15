import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';

getCardMallGoodsListResponseDataFromJson(
    GetCardMallGoodsListResponseData data, Map<String, dynamic> json) {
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
        .map((v) => GetCardMallGoodsListResponseDataList().fromJson(v))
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

Map<String, dynamic> getCardMallGoodsListResponseDataToJson(
    GetCardMallGoodsListResponseData entity) {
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
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['searchValue'] = entity.searchValue;
  return data;
}

getCardMallGoodsListResponseDataListFromJson(
    GetCardMallGoodsListResponseDataList data, Map<String, dynamic> json) {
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
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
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
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['product'] != null) {
    data.product =
        GetCardMallGoodsListResponseDataListProduct().fromJson(json['product']);
  }
  if (json['merchant'] != null) {
    data.merchant = GetCardMallGoodsListResponseDataListMerchant()
        .fromJson(json['merchant']);
  }
  if (json['onshelf'] != null) {
    data.onshelf = json['onshelf'];
  }
  if (json['inRewardEventProduct'] != null) {
    data.inRewardEventProduct = (json['inRewardEventProduct'] as List)
        .map((v) => GetCardMallGoodsListResponseDataListInRewardEventProduct()
            .fromJson(v))
        .toList();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['maxPriceYuan'] != null) {
    data.maxPriceYuan = json['maxPriceYuan'].toString();
  }
  if (json['minPriceYuan'] != null) {
    data.minPriceYuan = json['minPriceYuan'].toString();
  }
  if (json['isChoose'] != null) {
    data.isChoose = json['isChoose'];
  }
  return data;
}

Map<String, dynamic> getCardMallGoodsListResponseDataListToJson(
    GetCardMallGoodsListResponseDataList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['title'] = entity.title;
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
  data['sort'] = entity.sort;
  data['product'] = entity.product?.toJson();
  data['merchant'] = entity.merchant?.toJson();
  data['onshelf'] = entity.onshelf;
  data['inRewardEventProduct'] =
      entity.inRewardEventProduct?.map((v) => v.toJson())?.toList();
  data['typeCodeName'] = entity.typeCodeName;
  data['maxPriceYuan'] = entity.maxPriceYuan;
  data['minPriceYuan'] = entity.minPriceYuan;
  data['isChoose'] = entity.isChoose;
  return data;
}

getCardMallGoodsListResponseDataListProductFromJson(
    GetCardMallGoodsListResponseDataListProduct data,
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

Map<String, dynamic> getCardMallGoodsListResponseDataListProductToJson(
    GetCardMallGoodsListResponseDataListProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['id'] = entity.id;
  data['typeCode'] = entity.typeCode;
  return data;
}

getCardMallGoodsListResponseDataListMerchantFromJson(
    GetCardMallGoodsListResponseDataListMerchant data,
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

Map<String, dynamic> getCardMallGoodsListResponseDataListMerchantToJson(
    GetCardMallGoodsListResponseDataListMerchant entity) {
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

getCardMallGoodsListResponseDataListInRewardEventProductFromJson(
    GetCardMallGoodsListResponseDataListInRewardEventProduct data,
    Map<String, dynamic> json) {
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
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
  if (json['discountPrice'] != null) {
    data.discountPrice = json['discountPrice'] is String
        ? int.tryParse(json['discountPrice'])
        : json['discountPrice'].toInt();
  }
  return data;
}

Map<String, dynamic>
    getCardMallGoodsListResponseDataListInRewardEventProductToJson(
        GetCardMallGoodsListResponseDataListInRewardEventProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['skuProperties'] = entity.skuProperties;
  data['bonus'] = entity.bonus;
  data['managerBonus'] = entity.managerBonus;
  data['discountPrice'] = entity.discountPrice;
  return data;
}
