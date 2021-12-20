import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_goods_list_entity.dart';

liveGetShortVideoGoodsListEntityFromJson(
    LiveGetShortVideoGoodsListEntity data, Map<String, dynamic> json) {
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
        .map((v) => LiveGetShortVideoGoodsListItem().fromJson(v))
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

Map<String, dynamic> liveGetShortVideoGoodsListEntityToJson(
    LiveGetShortVideoGoodsListEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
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
  return data;
}

liveGetShortVideoGoodsListItemFromJson(
    LiveGetShortVideoGoodsListItem data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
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
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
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
  if (json['draft'] != null) {
    data.draft = json['draft'] is String
        ? int.tryParse(json['draft'])
        : json['draft'].toInt();
  }
  if (json['priceChanged'] != null) {
    data.priceChanged = json['priceChanged'] is String
        ? int.tryParse(json['priceChanged'])
        : json['priceChanged'].toInt();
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
  if (json['maxProfit'] != null) {
    data.maxProfit = json['maxProfit'] is String
        ? int.tryParse(json['maxProfit'])
        : json['maxProfit'].toInt();
  }
  if (json['minProfit'] != null) {
    data.minProfit = json['minProfit'] is String
        ? int.tryParse(json['minProfit'])
        : json['minProfit'].toInt();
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
  if (json['product'] != null) {
    data.product =
        LiveGetShortVideoGoodsListItemProduct().fromJson(json['product']);
  }
  if (json['merchant'] != null) {
    data.merchant =
        LiveGetShortVideoGoodsListItemMerchant().fromJson(json['merchant']);
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'] is String
        ? int.tryParse(json['createdUserId'])
        : json['createdUserId'].toInt();
  }
  if (json['createdUserName'] != null) {
    data.createdUserName = json['createdUserName'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? int.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toInt();
  }
  if (json['houseEventCount'] != null) {
    data.houseEventCount = json['houseEventCount'] is String
        ? int.tryParse(json['houseEventCount'])
        : json['houseEventCount'].toInt();
  }
  if (json['minRetailPrice'] != null) {
    data.minRetailPrice = json['minRetailPrice'] is String
        ? int.tryParse(json['minRetailPrice'])
        : json['minRetailPrice'].toInt();
  }
  if (json['maxRetailPrice'] != null) {
    data.maxRetailPrice = json['maxRetailPrice'] is String
        ? int.tryParse(json['maxRetailPrice'])
        : json['maxRetailPrice'].toInt();
  }
  if (json['minRetailProfit'] != null) {
    data.minRetailProfit = json['minRetailProfit'] is String
        ? int.tryParse(json['minRetailProfit'])
        : json['minRetailProfit'].toInt();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['channelStatus'] != null) {
    data.channelStatus = json['channelStatus'] is String
        ? int.tryParse(json['channelStatus'])
        : json['channelStatus'].toInt();
  }
  if (json['minPriceYuan'] != null) {
    data.minPriceYuan = json['minPriceYuan'].toString();
  }
  if (json['maxPriceYuan'] != null) {
    data.maxPriceYuan = json['maxPriceYuan'].toString();
  }
  return data;
}

Map<String, dynamic> liveGetShortVideoGoodsListItemToJson(
    LiveGetShortVideoGoodsListItem entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['onshelfCode'] = entity.onshelfCode;
  data['title'] = entity.title;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['typeCode'] = entity.typeCode;
  data['addressType'] = entity.addressType;
  data['fileJson'] = entity.fileJson;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['total'] = entity.total;
  data['totalNum'] = entity.totalNum;
  data['status'] = entity.status;
  data['draft'] = entity.draft;
  data['priceChanged'] = entity.priceChanged;
  data['maxPrice'] = entity.maxPrice;
  data['minPrice'] = entity.minPrice;
  data['maxProfit'] = entity.maxProfit;
  data['minProfit'] = entity.minProfit;
  data['stock'] = entity.stock;
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['product'] = entity.product?.toJson();
  data['merchant'] = entity.merchant?.toJson();
  data['createdUserId'] = entity.createdUserId;
  data['createdUserName'] = entity.createdUserName;
  data['sort'] = entity.sort;
  data['merchantType'] = entity.merchantType;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['houseEventCount'] = entity.houseEventCount;
  data['minRetailPrice'] = entity.minRetailPrice;
  data['maxRetailPrice'] = entity.maxRetailPrice;
  data['minRetailProfit'] = entity.minRetailProfit;
  data['statusName'] = entity.statusName;
  data['typeCodeName'] = entity.typeCodeName;
  data['channelStatus'] = entity.channelStatus;
  data['minPriceYuan'] = entity.minPriceYuan;
  data['maxPriceYuan'] = entity.maxPriceYuan;
  return data;
}

liveGetShortVideoGoodsListItemProductFromJson(
    LiveGetShortVideoGoodsListItemProduct data, Map<String, dynamic> json) {
  if (json['returnAble'] != null) {
    data.returnAble = json['returnAble'] is String
        ? int.tryParse(json['returnAble'])
        : json['returnAble'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['sourceType'] != null) {
    data.sourceType = json['sourceType'].toString();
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

Map<String, dynamic> liveGetShortVideoGoodsListItemProductToJson(
    LiveGetShortVideoGoodsListItemProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['returnAble'] = entity.returnAble;
  data['code'] = entity.code;
  data['sourceType'] = entity.sourceType;
  data['id'] = entity.id;
  data['typeCode'] = entity.typeCode;
  data['status'] = entity.status;
  return data;
}

liveGetShortVideoGoodsListItemMerchantFromJson(
    LiveGetShortVideoGoodsListItemMerchant data, Map<String, dynamic> json) {
  if (json['isRecommend'] != null) {
    data.isRecommend = json['isRecommend'] is String
        ? int.tryParse(json['isRecommend'])
        : json['isRecommend'].toInt();
  }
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

Map<String, dynamic> liveGetShortVideoGoodsListItemMerchantToJson(
    LiveGetShortVideoGoodsListItemMerchant entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['isRecommend'] = entity.isRecommend;
  data['code'] = entity.code;
  data['lng'] = entity.lng;
  data['bgUrls'] = entity.bgUrls;
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  data['lat'] = entity.lat;
  return data;
}
