import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';

liveGetShortVideoListEntityFromJson(
    LiveGetShortVideoListEntity data, Map<String, dynamic> json) {
  if (json['orderKey'] != null) {
    data.orderKey = json['orderKey'].toString();
  }
  if (json['orderSort'] != null) {
    data.orderSort = json['orderSort'].toString();
  }
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['filterKey'] != null) {
    data.filterKey = json['filterKey'].toString();
  }
  if (json['filter'] != null) {
    data.filter = json['filter'].toString();
  }
  if (json['extend'] != null) {
    data.extend = json['extend'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => LiveGetShortVideoListItem().fromJson(v))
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

Map<String, dynamic> liveGetShortVideoListEntityToJson(
    LiveGetShortVideoListEntity entity) {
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

liveGetShortVideoListItemFromJson(
    LiveGetShortVideoListItem data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['newsType'] != null) {
    data.newsType = json['newsType'].toString();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  if (json['eventCodes'] != null) {
    data.eventCodes = json['eventCodes'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['jsonUrl'] != null) {
    data.jsonUrl = json['jsonUrl'].toString();
  }
  if (json['merchantHeadImg'] != null) {
    data.merchantHeadImg = json['merchantHeadImg'].toString();
  }
  if (json['isDraft'] != null) {
    data.isDraft = json['isDraft'] is String
        ? int.tryParse(json['isDraft'])
        : json['isDraft'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['reasonUrl'] != null) {
    data.reasonUrl = json['reasonUrl'].toString();
  }
  if (json['reason'] != null) {
    data.reason = json['reason'].toString();
  }
  if (json['clerk'] != null) {
    data.clerk = json['clerk'] is String
        ? int.tryParse(json['clerk'])
        : json['clerk'].toInt();
  }
  if (json['vsPcPubType'] != null) {
    data.vsPcPubType = json['vsPcPubType'].toString();
  }
  if (json['orderEvent'] != null) {
    data.orderEvent =
        LiveGetShortVideoListItemOrderEvent().fromJson(json['orderEvent']);
  }
  if (json['playVolume'] != null) {
    data.playVolume = json['playVolume'] is String
        ? int.tryParse(json['playVolume'])
        : json['playVolume'].toInt();
  }
  if (json['collect'] != null) {
    data.collect = json['collect'] is String
        ? int.tryParse(json['collect'])
        : json['collect'].toInt();
  }
  return data;
}

Map<String, dynamic> liveGetShortVideoListItemToJson(
    LiveGetShortVideoListItem entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['merchantCode'] = entity.merchantCode;
  data['merchantName'] = entity.merchantName;
  data['type'] = entity.type;
  data['newsType'] = entity.newsType;
  data['typeName'] = entity.typeName;
  data['eventCodes'] = entity.eventCodes;
  data['description'] = entity.description;
  data['title'] = entity.title;
  data['url'] = entity.url;
  data['jsonUrl'] = entity.jsonUrl;
  data['merchantHeadImg'] = entity.merchantHeadImg;
  data['isDraft'] = entity.isDraft;
  data['status'] = entity.status;
  data['coverImg'] = entity.coverImg;
  data['userId'] = entity.userId;
  data['reasonUrl'] = entity.reasonUrl;
  data['reason'] = entity.reason;
  data['clerk'] = entity.clerk;
  data['vsPcPubType'] = entity.vsPcPubType;
  data['orderEvent'] = entity.orderEvent?.toJson();
  data['playVolume'] = entity.playVolume;
  data['collect'] = entity.collect;
  return data;
}

liveGetShortVideoListItemOrderEventFromJson(
    LiveGetShortVideoListItemOrderEvent data, Map<String, dynamic> json) {
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['image'] != null) {
    data.image = json['image'].toString();
  }
  if (json['minPrice'] != null) {
    data.minPrice = json['minPrice'] is String
        ? int.tryParse(json['minPrice'])
        : json['minPrice'].toInt();
  }
  if (json['eventType'] != null) {
    data.eventType = json['eventType'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['eventTypeName'] != null) {
    data.eventTypeName = json['eventTypeName'].toString();
  }
  return data;
}

Map<String, dynamic> liveGetShortVideoListItemOrderEventToJson(
    LiveGetShortVideoListItemOrderEvent entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['name'] = entity.name;
  data['image'] = entity.image;
  data['minPrice'] = entity.minPrice;
  data['eventType'] = entity.eventType;
  data['code'] = entity.code;
  data['typeCode'] = entity.typeCode;
  data['eventTypeName'] = entity.eventTypeName;
  return data;
}
