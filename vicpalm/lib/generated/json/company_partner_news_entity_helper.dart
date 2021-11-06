import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_partner_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';

companyPartnerNewsEntityFromJson(
    CompanyPartnerNewsEntity data, Map<String, dynamic> json) {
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
        .map((v) => CompanyPartnerNewsList().fromJson(v))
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
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> companyPartnerNewsEntityToJson(
    CompanyPartnerNewsEntity entity) {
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
  data['searchValue'] = entity.searchValue;
  return data;
}

companyPartnerNewsListFromJson(
    CompanyPartnerNewsList data, Map<String, dynamic> json) {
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
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['merchant'] != null) {
    data.merchant = CompanyInfoMerchant().fromJson(json['merchant']);
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'];
  }
  if (json['liveMerchantInfo'] != null) {
    data.liveMerchantInfo = json['liveMerchantInfo'];
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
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
  if (json['jsonUrl'] != null) {
    data.jsonUrl = json['jsonUrl'].toString();
  }
  if (json['likeCount'] != null) {
    data.likeCount = json['likeCount'] is String
        ? int.tryParse(json['likeCount'])
        : json['likeCount'].toInt();
  }
  if (json['reason'] != null) {
    data.reason = json['reason'];
  }
  if (json['reasonUrl'] != null) {
    data.reasonUrl = json['reasonUrl'];
  }
  if (json['operatorId'] != null) {
    data.operatorId = json['operatorId'];
  }
  if (json['operatorTime'] != null) {
    data.operatorTime = json['operatorTime'];
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['action'] != null) {
    data.action = json['action'].toString();
  }
  if (json['params'] != null) {
    data.params = json['params'].toString();
  }
  if (json['eventCodes'] != null) {
    data.eventCodes = json['eventCodes'];
  }
  if (json['eventList'] != null) {
    data.eventList = json['eventList'];
  }
  if (json['platform'] != null) {
    data.platform = json['platform'] is String
        ? int.tryParse(json['platform'])
        : json['platform'].toInt();
  }
  if (json['level'] != null) {
    data.level = json['level'] is String
        ? int.tryParse(json['level'])
        : json['level'].toInt();
  }
  if (json['shares'] != null) {
    data.shares = json['shares'] is String
        ? int.tryParse(json['shares'])
        : json['shares'].toInt();
  }
  if (json['isLike'] != null) {
    data.isLike = json['isLike'];
  }
  if (json['userId'] != null) {
    data.userId = json['userId'];
  }
  if (json['app'] != null) {
    data.app = json['app'];
  }
  if (json['userNickname'] != null) {
    data.userNickname = json['userNickname'];
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'];
  }
  if (json['toMerchantCode'] != null) {
    data.toMerchantCode = json['toMerchantCode'];
  }
  if (json['clerk'] != null) {
    data.clerk = json['clerk'] is String
        ? int.tryParse(json['clerk'])
        : json['clerk'].toInt();
  }
  if (json['address'] != null) {
    data.address = json['address'];
  }
  if (json['provinceName'] != null) {
    data.provinceName = json['provinceName'];
  }
  if (json['provinceCode'] != null) {
    data.provinceCode = json['provinceCode'];
  }
  if (json['cityName'] != null) {
    data.cityName = json['cityName'];
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'];
  }
  if (json['areaName'] != null) {
    data.areaName = json['areaName'];
  }
  if (json['areaCode'] != null) {
    data.areaCode = json['areaCode'];
  }
  if (json['lng'] != null) {
    data.lng = json['lng'];
  }
  if (json['lat'] != null) {
    data.lat = json['lat'];
  }
  if (json['newsType'] != null) {
    data.newsType = json['newsType'];
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'];
  }
  if (json['coverImgSize'] != null) {
    data.coverImgSize = json['coverImgSize'];
  }
  if (json['isToll'] != null) {
    data.isToll = json['isToll'].toString();
  }
  if (json['estateEventCodes'] != null) {
    data.estateEventCodes = json['estateEventCodes'];
  }
  if (json['routeEventCodes'] != null) {
    data.routeEventCodes = json['routeEventCodes'];
  }
  if (json['routeInfo'] != null) {
    data.routeInfo = json['routeInfo'];
  }
  if (json['estateInfo'] != null) {
    data.estateInfo = json['estateInfo'];
  }
  if (json['isDraft'] != null) {
    data.isDraft = json['isDraft'];
  }
  if (json['syncId'] != null) {
    data.syncId = json['syncId'];
  }
  if (json['syncBranchCodes'] != null) {
    data.syncBranchCodes = (json['syncBranchCodes'] as List)
        .map((v) => v)
        .toList()
        .cast<dynamic>();
  }
  if (json['vsPcPubType'] != null) {
    data.vsPcPubType = json['vsPcPubType'];
  }
  return data;
}

Map<String, dynamic> companyPartnerNewsListToJson(
    CompanyPartnerNewsList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['merchantCode'] = entity.merchantCode;
  data['merchant'] = entity.merchant?.toJson();
  data['type'] = entity.type;
  data['typeName'] = entity.typeName;
  data['liveMerchantInfo'] = entity.liveMerchantInfo;
  data['description'] = entity.description;
  data['url'] = entity.url;
  data['fileUrls'] = entity.fileUrls;
  data['json'] = entity.json;
  data['jsonUrl'] = entity.jsonUrl;
  data['likeCount'] = entity.likeCount;
  data['reason'] = entity.reason;
  data['reasonUrl'] = entity.reasonUrl;
  data['operatorId'] = entity.operatorId;
  data['operatorTime'] = entity.operatorTime;
  data['title'] = entity.title;
  data['action'] = entity.action;
  data['params'] = entity.params;
  data['eventCodes'] = entity.eventCodes;
  data['eventList'] = entity.eventList;
  data['platform'] = entity.platform;
  data['level'] = entity.level;
  data['shares'] = entity.shares;
  data['isLike'] = entity.isLike;
  data['userId'] = entity.userId;
  data['app'] = entity.app;
  data['userNickname'] = entity.userNickname;
  data['userHeadimg'] = entity.userHeadimg;
  data['toMerchantCode'] = entity.toMerchantCode;
  data['clerk'] = entity.clerk;
  data['address'] = entity.address;
  data['provinceName'] = entity.provinceName;
  data['provinceCode'] = entity.provinceCode;
  data['cityName'] = entity.cityName;
  data['cityCode'] = entity.cityCode;
  data['areaName'] = entity.areaName;
  data['areaCode'] = entity.areaCode;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['newsType'] = entity.newsType;
  data['coverImg'] = entity.coverImg;
  data['coverImgSize'] = entity.coverImgSize;
  data['isToll'] = entity.isToll;
  data['estateEventCodes'] = entity.estateEventCodes;
  data['routeEventCodes'] = entity.routeEventCodes;
  data['routeInfo'] = entity.routeInfo;
  data['estateInfo'] = entity.estateInfo;
  data['isDraft'] = entity.isDraft;
  data['syncId'] = entity.syncId;
  data['syncBranchCodes'] = entity.syncBranchCodes;
  data['vsPcPubType'] = entity.vsPcPubType;
  return data;
}
