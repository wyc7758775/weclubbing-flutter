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

Map<String, dynamic> myCollectionResponseEntityToJson(
    MyCollectionResponseEntity entity) {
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

myCollectionResponseListFromJson(
    MyCollectionResponseList data, Map<String, dynamic> json) {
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
  data['code'] = entity.code;
  data['type'] = entity.type;
  data['storeCode'] = entity.storeCode;
  data['storeName'] = entity.storeName;
  data['storeImg'] = entity.storeImg;
  data['bg'] = entity.bg;
  data['createdTime'] = entity.createdTime;
  data['contentCode'] = entity.contentCode;
  data['info'] = entity.info.toJson();
  data['typeName'] = entity.typeName;
  return data;
}

myCollectionResponseListInfoFromJson(
    MyCollectionResponseListInfo data, Map<String, dynamic> json) {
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
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> myCollectionResponseListInfoToJson(
    MyCollectionResponseListInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['description'] = entity.description;
  data['fileUrls'] = entity.fileUrls;
  data['json'] = entity.json;
  data['id'] = entity.id;
  data['status'] = entity.status;
  return data;
}
