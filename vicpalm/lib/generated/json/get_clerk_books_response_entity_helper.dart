import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_clerk_books_response_entity.dart';

getClerkBooksResponseDataFromJson(
    GetClerkBooksResponseData data, Map<String, dynamic> json) {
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
        .map((v) => GetClerkBooksResponseDataList().fromJson(v))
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

Map<String, dynamic> getClerkBooksResponseDataToJson(
    GetClerkBooksResponseData entity) {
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

getClerkBooksResponseDataListFromJson(
    GetClerkBooksResponseDataList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'];
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['focus'] != null) {
    data.focus = json['focus'];
  }
  if (json['parentUserId'] != null) {
    data.parentUserId = json['parentUserId'];
  }
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  if (json['styleType'] != null) {
    data.styleType = json['styleType'].toString();
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? int.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toInt();
  }
  if (json['toOthersMerchantCode'] != null) {
    data.toOthersMerchantCode = json['toOthersMerchantCode'].toString();
  }
  if (json['toOthersClerkId'] != null) {
    data.toOthersClerkId = json['toOthersClerkId'].toString();
  }
  if (json['position'] != null) {
    data.position = json['position'];
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'];
  }
  if (json['memberCount'] != null) {
    data.memberCount = json['memberCount'] is String
        ? int.tryParse(json['memberCount'])
        : json['memberCount'].toInt();
  }
  if (json['optLimits'] != null) {
    data.optLimits = json['optLimits'];
  }
  if (json['recordLabel'] != null) {
    data.recordLabel = json['recordLabel'];
  }
  return data;
}

Map<String, dynamic> getClerkBooksResponseDataListToJson(
    GetClerkBooksResponseDataList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['userId'] = entity.userId;
  data['clerkId'] = entity.clerkId;
  data['name'] = entity.name;
  data['headimg'] = entity.headimg;
  data['phone'] = entity.phone;
  data['merchantCode'] = entity.merchantCode;
  data['role'] = entity.role;
  data['tagName'] = entity.tagName;
  data['focus'] = entity.focus;
  data['parentUserId'] = entity.parentUserId;
  data['status'] = entity.status;
  data['styleType'] = entity.styleType;
  data['lookEachOther'] = entity.lookEachOther;
  data['toOthersMerchantCode'] = entity.toOthersMerchantCode;
  data['toOthersClerkId'] = entity.toOthersClerkId;
  data['position'] = entity.position;
  data['merchantName'] = entity.merchantName;
  data['memberCount'] = entity.memberCount;
  data['optLimits'] = entity.optLimits;
  data['recordLabel'] = entity.recordLabel;
  return data;
}
