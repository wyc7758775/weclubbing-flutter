import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';

getTemporaryClerkResponseDataFromJson(
    GetTemporaryClerkResponseData data, Map<String, dynamic> json) {
  if (json['orderKey'] != null) {
    data.orderKey = json['orderKey'];
  }
  if (json['orderSort'] != null) {
    data.orderSort = json['orderSort'];
  }
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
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
        .map((v) => GetTemporaryClerkResponseDataList().fromJson(v))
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
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> getTemporaryClerkResponseDataToJson(
    GetTemporaryClerkResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['orderSort'] = entity.orderSort;
  data['condition'] = entity.condition;
  data['filter'] = entity.filter;
  data['extend'] = entity.extend;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpDisable'] = entity.jumpDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['prevDisable'] = entity.prevDisable;
  data['firstDisable'] = entity.firstDisable;
  data['jumpEnable'] = entity.jumpEnable;
  data['searchValue'] = entity.searchValue;
  return data;
}

getTemporaryClerkResponseDataListFromJson(
    GetTemporaryClerkResponseDataList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['existCount'] != null) {
    data.existCount = json['existCount'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  if (json['operatorUserId'] != null) {
    data.operatorUserId = json['operatorUserId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['company'] != null) {
    data.company = json['company'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['email'] != null) {
    data.email = json['email'];
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['position'] != null) {
    data.position = json['position'].toString();
  }
  if (json['qq'] != null) {
    data.qq = json['qq'];
  }
  if (json['wx'] != null) {
    data.wx = json['wx'].toString();
  }
  if (json['hot'] != null) {
    data.hot = json['hot'];
  }
  if (json['shares'] != null) {
    data.shares = json['shares'];
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['operatorClerkMerchantCode'] != null) {
    data.operatorClerkMerchantCode = json['operatorClerkMerchantCode'];
  }
  if (json['clerkskinUrl'] != null) {
    data.clerkskinUrl = json['clerkskinUrl'];
  }
  if (json['styleType'] != null) {
    data.styleType = json['styleType'];
  }
  if (json['styleId'] != null) {
    data.styleId = json['styleId'];
  }
  if (json['bgskinUrl'] != null) {
    data.bgskinUrl = json['bgskinUrl'];
  }
  if (json['relevance_userId'] != null) {
    data.relevanceUserid = json['relevance_userId'];
  }
  if (json['relevance_merchantCode'] != null) {
    data.relevanceMerchantcode = json['relevance_merchantCode'];
  }
  return data;
}

Map<String, dynamic> getTemporaryClerkResponseDataListToJson(
    GetTemporaryClerkResponseDataList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['existCount'] = entity.existCount;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['operatorUserId'] = entity.operatorUserId;
  data['name'] = entity.name;
  data['company'] = entity.company;
  data['phone'] = entity.phone;
  data['email'] = entity.email;
  data['addr'] = entity.addr;
  data['position'] = entity.position;
  data['qq'] = entity.qq;
  data['wx'] = entity.wx;
  data['hot'] = entity.hot;
  data['shares'] = entity.shares;
  data['headimg'] = entity.headimg;
  data['type'] = entity.type;
  data['operatorClerkMerchantCode'] = entity.operatorClerkMerchantCode;
  data['clerkskinUrl'] = entity.clerkskinUrl;
  data['styleType'] = entity.styleType;
  data['styleId'] = entity.styleId;
  data['bgskinUrl'] = entity.bgskinUrl;
  data['relevance_userId'] = entity.relevanceUserid;
  data['relevance_merchantCode'] = entity.relevanceMerchantcode;
  return data;
}
