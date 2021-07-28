import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';

companyNewsFromJson(CompanyNews data, Map<String, dynamic> json) {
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
		data.xList = (json['list'] as List).map((v) => CompanyNewsList().fromJson(v)).toList();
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

Map<String, dynamic> companyNewsToJson(CompanyNews entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['orderKey'] = entity.orderKey;
	data['orderSort'] = entity.orderSort;
	data['condition'] = entity.condition;
	data['filterKey'] = entity.filterKey;
	data['filter'] = entity.filter;
	data['extend'] = entity.extend;
	data['count'] = entity.count;
	data['list'] =  entity.xList.map((v) => v.toJson()).toList();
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

companyNewsListFromJson(CompanyNewsList data, Map<String, dynamic> json) {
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
		data.type = json['type'].toString();
	}
	if (json['typeName'] != null) {
		data.typeName = json['typeName'].toString();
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
		data.fileUrls = (json['fileUrls'] as List).map((v) => v.toString()).toList().cast<String>();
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
		data.title = json['title'];
	}
	if (json['action'] != null) {
		data.action = json['action'];
	}
	if (json['params'] != null) {
		data.params = json['params'].toString();
	}
	if (json['eventCodes'] != null) {
		data.eventCodes = json['eventCodes'].toString();
	}
	if (json['eventList'] != null) {
		data.eventList = (json['eventList'] as List).map((v) => CompanyNewsListEventList().fromJson(v)).toList();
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
		data.userId = json['userId'].toString();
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
	return data;
}

Map<String, dynamic> companyNewsListToJson(CompanyNewsList entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['id'] = entity.id;
	data['createdTime'] = entity.createdTime;
	data['modifiedTime'] = entity.modifiedTime;
	data['status'] = entity.status;
	data['merchantCode'] = entity.merchantCode;
	data['merchant'] = entity.merchant.toJson();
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
	data['eventList'] =  entity.eventList.map((v) => v.toJson()).toList();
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
	return data;
}

companyNewsListEventListFromJson(CompanyNewsListEventList data, Map<String, dynamic> json) {
	if (json['id'] != null) {
		data.id = json['id'] is String
				? int.tryParse(json['id'])
				: json['id'].toInt();
	}
	if (json['code'] != null) {
		data.code = json['code'].toString();
	}
	if (json['title'] != null) {
		data.title = json['title'].toString();
	}
	if (json['description'] != null) {
		data.description = json['description'].toString();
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
				? int.tryParse(json['lng'])
				: json['lng'].toInt();
	}
	if (json['lat'] != null) {
		data.lat = json['lat'] is String
				? int.tryParse(json['lat'])
				: json['lat'].toInt();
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
	if (json['status'] != null) {
		data.status = json['status'] is String
				? int.tryParse(json['status'])
				: json['status'].toInt();
	}
	if (json['storeCode'] != null) {
		data.storeCode = json['storeCode'];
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
	if (json['bonus'] != null) {
		data.bonus = json['bonus'] is String
				? int.tryParse(json['bonus'])
				: json['bonus'].toInt();
	}
	if (json['product'] != null) {
		data.product = CompanyNewsListEventListProduct().fromJson(json['product']);
	}
	if (json['merchant'] != null) {
		data.merchant = CompanyNewsListEventListMerchant().fromJson(json['merchant']);
	}
	if (json['onshelf'] != null) {
		data.onshelf = json['onshelf'];
	}
	if (json['modifiedTime'] != null) {
		data.modifiedTime = json['modifiedTime'] is String
				? int.tryParse(json['modifiedTime'])
				: json['modifiedTime'].toInt();
	}
	if (json['introduce'] != null) {
		data.introduce = json['introduce'];
	}
	if (json['weightVideo'] != null) {
		data.weightVideo = json['weightVideo'] is String
				? int.tryParse(json['weightVideo'])
				: json['weightVideo'].toInt();
	}
	if (json['weightMerchantType'] != null) {
		data.weightMerchantType = json['weightMerchantType'] is String
				? int.tryParse(json['weightMerchantType'])
				: json['weightMerchantType'].toInt();
	}
	if (json['weightTypeCode'] != null) {
		data.weightTypeCode = json['weightTypeCode'] is String
				? int.tryParse(json['weightTypeCode'])
				: json['weightTypeCode'].toInt();
	}
	if (json['weightManual'] != null) {
		data.weightManual = json['weightManual'] is String
				? int.tryParse(json['weightManual'])
				: json['weightManual'].toInt();
	}
	if (json['weightBrower'] != null) {
		data.weightBrower = json['weightBrower'] is String
				? int.tryParse(json['weightBrower'])
				: json['weightBrower'].toInt();
	}
	if (json['weightTime'] != null) {
		data.weightTime = json['weightTime'] is String
				? int.tryParse(json['weightTime'])
				: json['weightTime'].toInt();
	}
	if (json['weightSale'] != null) {
		data.weightSale = json['weightSale'] is String
				? int.tryParse(json['weightSale'])
				: json['weightSale'].toInt();
	}
	if (json['weightTimeC'] != null) {
		data.weightTimeC = json['weightTimeC'] is String
				? int.tryParse(json['weightTimeC'])
				: json['weightTimeC'].toInt();
	}
	if (json['weightSaleC'] != null) {
		data.weightSaleC = json['weightSaleC'] is String
				? int.tryParse(json['weightSaleC'])
				: json['weightSaleC'].toInt();
	}
	if (json['numPerUser'] != null) {
		data.numPerUser = json['numPerUser'] is String
				? int.tryParse(json['numPerUser'])
				: json['numPerUser'].toInt();
	}
	if (json['address'] != null) {
		data.address = json['address'];
	}
	if (json['sort'] != null) {
		data.sort = json['sort'] is String
				? int.tryParse(json['sort'])
				: json['sort'].toInt();
	}
	if (json['travelEventType'] != null) {
		data.travelEventType = json['travelEventType'];
	}
	if (json['travelEventTypeName'] != null) {
		data.travelEventTypeName = json['travelEventTypeName'];
	}
	if (json['estateInfo'] != null) {
		data.estateInfo = json['estateInfo'];
	}
	if (json['hot'] != null) {
		data.hot = json['hot'] is String
				? int.tryParse(json['hot'])
				: json['hot'].toInt();
	}
	if (json['distance'] != null) {
		data.distance = json['distance'];
	}
	if (json['hasShareBonus'] != null) {
		data.hasShareBonus = json['hasShareBonus'] is String
				? int.tryParse(json['hasShareBonus'])
				: json['hasShareBonus'].toInt();
	}
	if (json['typeCodeName'] != null) {
		data.typeCodeName = json['typeCodeName'].toString();
	}
	if (json['statusName'] != null) {
		data.statusName = json['statusName'].toString();
	}
	if (json['weightTotal'] != null) {
		data.weightTotal = json['weightTotal'] is String
				? int.tryParse(json['weightTotal'])
				: json['weightTotal'].toInt();
	}
	if (json['maxPriceYuan'] != null) {
		data.maxPriceYuan = json['maxPriceYuan'].toString();
	}
	if (json['minPriceYuan'] != null) {
		data.minPriceYuan = json['minPriceYuan'].toString();
	}
	return data;
}

Map<String, dynamic> companyNewsListEventListToJson(CompanyNewsListEventList entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['id'] = entity.id;
	data['code'] = entity.code;
	data['title'] = entity.title;
	data['description'] = entity.description;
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
	data['status'] = entity.status;
	data['storeCode'] = entity.storeCode;
	data['startTime'] = entity.startTime;
	data['endTime'] = entity.endTime;
	data['bonus'] = entity.bonus;
	data['product'] = entity.product.toJson();
	data['merchant'] = entity.merchant.toJson();
	data['onshelf'] = entity.onshelf;
	data['modifiedTime'] = entity.modifiedTime;
	data['introduce'] = entity.introduce;
	data['weightVideo'] = entity.weightVideo;
	data['weightMerchantType'] = entity.weightMerchantType;
	data['weightTypeCode'] = entity.weightTypeCode;
	data['weightManual'] = entity.weightManual;
	data['weightBrower'] = entity.weightBrower;
	data['weightTime'] = entity.weightTime;
	data['weightSale'] = entity.weightSale;
	data['weightTimeC'] = entity.weightTimeC;
	data['weightSaleC'] = entity.weightSaleC;
	data['numPerUser'] = entity.numPerUser;
	data['address'] = entity.address;
	data['sort'] = entity.sort;
	data['travelEventType'] = entity.travelEventType;
	data['travelEventTypeName'] = entity.travelEventTypeName;
	data['estateInfo'] = entity.estateInfo;
	data['hot'] = entity.hot;
	data['distance'] = entity.distance;
	data['hasShareBonus'] = entity.hasShareBonus;
	data['typeCodeName'] = entity.typeCodeName;
	data['statusName'] = entity.statusName;
	data['weightTotal'] = entity.weightTotal;
	data['maxPriceYuan'] = entity.maxPriceYuan;
	data['minPriceYuan'] = entity.minPriceYuan;
	return data;
}

companyNewsListEventListProductFromJson(CompanyNewsListEventListProduct data, Map<String, dynamic> json) {
	if (json['code'] != null) {
		data.code = json['code'].toString();
	}
	if (json['id'] != null) {
		data.id = json['id'] is String
				? int.tryParse(json['id'])
				: json['id'].toInt();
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

Map<String, dynamic> companyNewsListEventListProductToJson(CompanyNewsListEventListProduct entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['code'] = entity.code;
	data['id'] = entity.id;
	data['typeCode'] = entity.typeCode;
	data['status'] = entity.status;
	return data;
}

companyNewsListEventListMerchantFromJson(CompanyNewsListEventListMerchant data, Map<String, dynamic> json) {
	if (json['code'] != null) {
		data.code = json['code'].toString();
	}
	if (json['lng'] != null) {
		data.lng = json['lng'] is String
				? double.tryParse(json['lng'])
				: json['lng'].toDouble();
	}
	if (json['bgUrls'] != null) {
		data.bgUrls = (json['bgUrls'] as List).map((v) => v.toString()).toList().cast<String>();
	}
	if (json['name'] != null) {
		data.name = json['name'].toString();
	}
	if (json['id'] != null) {
		data.id = json['id'] is String
				? int.tryParse(json['id'])
				: json['id'].toInt();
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

Map<String, dynamic> companyNewsListEventListMerchantToJson(CompanyNewsListEventListMerchant entity) {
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