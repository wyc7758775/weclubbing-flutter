import 'package:com_weclubbing_vicpalm/routes/message_center/models/message_list_entity.dart';

messageListEntityFromJson(MessageListEntity data, Map<String, dynamic> json) {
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
        .map((v) => MessageCenterList().fromJson(v))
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
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> messageListEntityToJson(MessageListEntity entity) {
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
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['firstDisable'] = entity.firstDisable;
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  data['searchValue'] = entity.searchValue;
  return data;
}

messageCenterListFromJson(MessageCenterList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['msgType'] != null) {
    data.msgType = json['msgType'].toString();
  }
  if (json['msgName'] != null) {
    data.msgName = json['msgName'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['content'] != null) {
    data.content = json['content'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['json'] != null) {
    data.json = json['json'].toString();
  }
  if (json['permission'] != null) {
    data.permission = json['permission'] is String
        ? int.tryParse(json['permission'])
        : json['permission'].toInt();
  }
  if (json['roleSaleClerk'] != null) {
    data.roleSaleClerk = json['roleSaleClerk'] is String
        ? int.tryParse(json['roleSaleClerk'])
        : json['roleSaleClerk'].toInt();
  }
  if (json['roleSaleManager'] != null) {
    data.roleSaleManager = json['roleSaleManager'] is String
        ? int.tryParse(json['roleSaleManager'])
        : json['roleSaleManager'].toInt();
  }
  if (json['roleMerchantType'] != null) {
    data.roleMerchantType = json['roleMerchantType'];
  }
  if (json['isRead'] != null) {
    data.isRead = json['isRead'] is String
        ? int.tryParse(json['isRead'])
        : json['isRead'].toInt();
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
  if (json['roleMerchant'] != null) {
    data.roleMerchant = json['roleMerchant'] is String
        ? int.tryParse(json['roleMerchant'])
        : json['roleMerchant'].toInt();
  }
  if (json['roleChannel'] != null) {
    data.roleChannel = json['roleChannel'] is String
        ? int.tryParse(json['roleChannel'])
        : json['roleChannel'].toInt();
  }
  if (json['roleUltimate'] != null) {
    data.roleUltimate = json['roleUltimate'] is String
        ? int.tryParse(json['roleUltimate'])
        : json['roleUltimate'].toInt();
  }
  if (json['tableIndex'] != null) {
    data.tableIndex = json['tableIndex'].toString();
  }
  return data;
}

Map<String, dynamic> messageCenterListToJson(MessageCenterList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  data['msgType'] = entity.msgType;
  data['msgName'] = entity.msgName;
  data['title'] = entity.title;
  data['content'] = entity.content;
  data['type'] = entity.type;
  data['json'] = entity.json;
  data['permission'] = entity.permission;
  data['roleSaleClerk'] = entity.roleSaleClerk;
  data['roleSaleManager'] = entity.roleSaleManager;
  data['roleMerchantType'] = entity.roleMerchantType;
  data['isRead'] = entity.isRead;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['roleMerchant'] = entity.roleMerchant;
  data['roleChannel'] = entity.roleChannel;
  data['roleUltimate'] = entity.roleUltimate;
  data['tableIndex'] = entity.tableIndex;
  return data;
}
