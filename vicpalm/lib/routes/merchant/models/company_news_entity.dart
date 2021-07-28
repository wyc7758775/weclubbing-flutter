import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';

class CompanyNews with JsonConvert<CompanyNews> {
	late dynamic orderKey;
	late dynamic orderSort;
	late String condition;
	late dynamic filterKey;
	late dynamic filter;
	late dynamic extend;
	late int count;
	@JSONField(name: "list")
	late List<CompanyNewsList> xList;
	late int index;
	late int limit;
	late int page;
	late bool jumpEnable;
	late bool jumpDisable;
	late bool firstDisable;
	late bool prevDisable;
	late bool nextDisable;
	late bool lastDisable;
	late dynamic searchValue;
}

class CompanyNewsList with JsonConvert<CompanyNewsList> {
	late String id;
	late int createdTime;
	late int modifiedTime;
	late int status;
	late String merchantCode;
	late CompanyInfoMerchant merchant;
	late String type;
	late String typeName;
	late dynamic liveMerchantInfo;
	late String description;
	late String url;
	late List<String> fileUrls;
	String? json;
	late String jsonUrl;
	late int likeCount;
	late dynamic reason;
	late dynamic reasonUrl;
	late dynamic operatorId;
	late dynamic operatorTime;
	late dynamic title;
	late dynamic action;
	String? params;
	late String eventCodes;
	late List<CompanyNewsListEventList> eventList;
	late int platform;
	late int level;
	late int shares;
	late bool isLike;
	late String userId;
	late dynamic app;
	late dynamic userNickname;
	late dynamic userHeadimg;
	late dynamic toMerchantCode;
	late int clerk;
	late dynamic address;
	late dynamic provinceName;
	late dynamic provinceCode;
	late dynamic cityName;
	late dynamic cityCode;
	late dynamic areaName;
	late dynamic areaCode;
	late dynamic lng;
	late dynamic lat;
	late dynamic newsType;
	late dynamic coverImg;
	late dynamic coverImgSize;
	late String isToll;
	late dynamic estateEventCodes;
	late dynamic routeEventCodes;
	late dynamic routeInfo;
	late dynamic estateInfo;
	late dynamic isDraft;
}

class CompanyNewsListEventList with JsonConvert<CompanyNewsListEventList> {
	late int id;
	late String code;
	late String title;
	late String description;
	late String tagCode;
	late String tagName;
	late String typeCode;
	late String addressType;
	late String fileJson;
	late int lng;
	late int lat;
	late int maxPrice;
	late int minPrice;
	late int total;
	late int totalNum;
	late int status;
	late dynamic storeCode;
	late int startTime;
	late int endTime;
	late int bonus;
	late CompanyNewsListEventListProduct product;
	late CompanyNewsListEventListMerchant merchant;
	late dynamic onshelf;
	late int modifiedTime;
	late dynamic introduce;
	late int weightVideo;
	late int weightMerchantType;
	late int weightTypeCode;
	late int weightManual;
	late int weightBrower;
	late int weightTime;
	late int weightSale;
	late int weightTimeC;
	late int weightSaleC;
	late int numPerUser;
	late dynamic address;
	late int sort;
	late dynamic travelEventType;
	late dynamic travelEventTypeName;
	late dynamic estateInfo;
	late int hot;
	late dynamic distance;
	late int hasShareBonus;
	late String typeCodeName;
	late String statusName;
	late int weightTotal;
	late String maxPriceYuan;
	late String minPriceYuan;
}

class CompanyNewsListEventListProduct with JsonConvert<CompanyNewsListEventListProduct> {
	late String code;
	late int id;
	late String typeCode;
	late int status;
}

class CompanyNewsListEventListMerchant with JsonConvert<CompanyNewsListEventListMerchant> {
	late String code;
	late double lng;
	late List<String> bgUrls;
	late String name;
	late int id;
	late int userId;
	late double lat;
}
