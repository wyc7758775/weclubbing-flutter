import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';

class CompanyNews with JsonConvert<CompanyNews> {
  // dynamic orderKey;
  // dynamic orderSort;
  String? condition;
  // dynamic filterKey;
  // dynamic filter;
  // dynamic extend;
  int? count;
  @JSONField(name: "list")
  List<CompanyNewsList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  // dynamic searchValue;
}

class CompanyNewsList with JsonConvert<CompanyNewsList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? merchantCode;
  CompanyInfoMerchant? merchant;
  String? type;
  String? typeName;
  // dynamic liveMerchantInfo;
  String? description;
  String? url;
  List<String>? fileUrls;
  String? json;
  String? jsonUrl;
  int? likeCount;
  // dynamic reason;
  // dynamic reasonUrl;
  // dynamic operatorId;
  // dynamic operatorTime;
  // dynamic title;
  String? action;
  String? params;
  String? eventCodes;
  List<CompanyNewsListEventList>? eventList;
  int? platform;
  int? level;
  int? shares;
  bool? isLike;
  String? userId;
  // dynamic app;
  // dynamic userNickname;
  // dynamic userHeadimg;
  // dynamic toMerchantCode;
  int? clerk;
  // dynamic address;
  // dynamic provinceName;
  // dynamic provinceCode;
  // dynamic cityName;
  // dynamic cityCode;
  // dynamic areaName;
  // dynamic areaCode;
  // dynamic lng;
  // dynamic lat;
  // dynamic newsType;
  // dynamic coverImg;
  // dynamic coverImgSize;
  String? isToll;
  // dynamic estateEventCodes;
  // dynamic routeEventCodes;
  // dynamic routeInfo;
  // dynamic estateInfo;
  // dynamic isDraft;
  int? syncId;

  /// 第一张图，可为空，分享专用
  String? poster;

  /// 动态内容
  String? introduce;
}

class CompanyNewsListEventList with JsonConvert<CompanyNewsListEventList> {
  int? id;
  String? code;
  String? title;
  String? description;
  String? tagCode;
  String? tagName;
  String? typeCode;
  String? addressType;
  String? fileJson;
  int? lng;
  int? lat;
  int? maxPrice;
  int? minPrice;
  int? total;
  int? totalNum;
  int? status;
  // dynamic storeCode;
  int? startTime;
  int? endTime;
  int? bonus;
  CompanyNewsListEventListProduct? product;
  CompanyNewsListEventListMerchant? merchant;
  // dynamic onshelf;
  int? modifiedTime;
  String? introduce;
  int? weightVideo;
  int? weightMerchantType;
  int? weightTypeCode;
  int? weightManual;
  int? weightBrower;
  int? weightTime;
  int? weightSale;
  int? weightTimeC;
  int? weightSaleC;
  int? numPerUser;
  // dynamic address;
  int? sort;
  // dynamic travelEventType;
  // dynamic travelEventTypeName;
  // dynamic estateInfo;
  int? hot;
  // dynamic distance;
  int? hasShareBonus;
  String? typeCodeName;
  String? statusName;
  int? weightTotal;
  String? maxPriceYuan;
  String? minPriceYuan;
}

class CompanyNewsListEventListProduct
    with JsonConvert<CompanyNewsListEventListProduct> {
  String? code;
  int? id;
  String? typeCode;
  int? status;
}

class CompanyNewsListEventListMerchant
    with JsonConvert<CompanyNewsListEventListMerchant> {
  String? code;
  double? lng;
  List<String>? bgUrls;
  String? name;
  int? id;
  int? userId;
  double? lat;
}
