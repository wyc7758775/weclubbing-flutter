import 'package:com_weclubbing_vicpalm/routes/real_estate/models/real_source_info.dart';

realSourceInfoFromJson(RealSourceInfo data, Map<String, dynamic> json) {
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
        .map((v) => RealSourceInfoList().fromJson(v))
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

Map<String, dynamic> realSourceInfoToJson(RealSourceInfo entity) {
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

realSourceInfoListFromJson(RealSourceInfoList data, Map<String, dynamic> json) {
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['store'] != null) {
    data.store = RealSourceInfoListStore().fromJson(json['store']);
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['unit'] != null) {
    data.unit = json['unit'];
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['numPerUser'] != null) {
    data.numPerUser = json['numPerUser'] is String
        ? int.tryParse(json['numPerUser'])
        : json['numPerUser'].toInt();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['autoFinishTime'] != null) {
    data.autoFinishTime = json['autoFinishTime'] is String
        ? int.tryParse(json['autoFinishTime'])
        : json['autoFinishTime'].toInt();
  }
  if (json['returnAble'] != null) {
    data.returnAble = json['returnAble'] is String
        ? int.tryParse(json['returnAble'])
        : json['returnAble'].toInt();
  }
  if (json['autoDrawback'] != null) {
    data.autoDrawback = json['autoDrawback'] is String
        ? int.tryParse(json['autoDrawback'])
        : json['autoDrawback'].toInt();
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'];
  }
  if (json['skuName'] != null) {
    data.skuName = json['skuName'];
  }
  if (json['delayHours'] != null) {
    data.delayHours = json['delayHours'] is String
        ? int.tryParse(json['delayHours'])
        : json['delayHours'].toInt();
  }
  if (json['skus'] != null) {
    data.skus = (json['skus'] as List)
        .map((v) => RealSourceInfoListSkus().fromJson(v))
        .toList();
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
  if (json['sourceType'] != null) {
    data.sourceType = json['sourceType'].toString();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['draft'] != null) {
    data.draft = json['draft'] is String
        ? int.tryParse(json['draft'])
        : json['draft'].toInt();
  }
  if (json['isDraftReaded'] != null) {
    data.isDraftReaded = json['isDraftReaded'] is String
        ? int.tryParse(json['isDraftReaded'])
        : json['isDraftReaded'].toInt();
  }
  if (json['variables'] != null) {
    data.variables =
        (json['variables'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['autoAgent'] != null) {
    data.autoAgent = json['autoAgent'] is String
        ? int.tryParse(json['autoAgent'])
        : json['autoAgent'].toInt();
  }
  if (json['agentNum'] != null) {
    data.agentNum = json['agentNum'] is String
        ? int.tryParse(json['agentNum'])
        : json['agentNum'].toInt();
  }
  if (json['onshelfNum'] != null) {
    data.onshelfNum = json['onshelfNum'] is String
        ? int.tryParse(json['onshelfNum'])
        : json['onshelfNum'].toInt();
  }
  if (json['agented'] != null) {
    data.agented = json['agented'];
  }
  if (json['currentAuditProductSub'] != null) {
    data.currentAuditProductSub = json['currentAuditProductSub'];
  }
  if (json['logistictempCode'] != null) {
    data.logistictempCode = json['logistictempCode'].toString();
  }
  if (json['orderLogisticsTemple'] != null) {
    data.orderLogisticsTemple = RealSourceInfoListOrderLogisticsTemple()
        .fromJson(json['orderLogisticsTemple']);
  }
  if (json['agentUnreaded'] != null) {
    data.agentUnreaded = json['agentUnreaded'] is String
        ? int.tryParse(json['agentUnreaded'])
        : json['agentUnreaded'].toInt();
  }
  if (json['categoryCodes'] != null) {
    data.categoryCodes =
        (json['categoryCodes'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['introduce'] != null) {
    data.introduce = json['introduce'].toString();
  }
  if (json['isLockSku'] != null) {
    data.isLockSku = json['isLockSku'] is String
        ? int.tryParse(json['isLockSku'])
        : json['isLockSku'].toInt();
  }
  if (json['isLockInrewardBonus'] != null) {
    data.isLockInrewardBonus = json['isLockInrewardBonus'] is String
        ? int.tryParse(json['isLockInrewardBonus'])
        : json['isLockInrewardBonus'].toInt();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'] is String
        ? int.tryParse(json['createdUserId'])
        : json['createdUserId'].toInt();
  }
  if (json['createdUserName'] != null) {
    data.createdUserName = json['createdUserName'].toString();
  }
  if (json['sellOut'] != null) {
    data.sellOut = json['sellOut'] is String
        ? int.tryParse(json['sellOut'])
        : json['sellOut'].toInt();
  }
  if (json['travelEventType'] != null) {
    data.travelEventType = json['travelEventType'];
  }
  if (json['houseEventCount'] != null) {
    data.houseEventCount = json['houseEventCount'] is String
        ? int.tryParse(json['houseEventCount'])
        : json['houseEventCount'].toInt();
  }
  if (json['estateProductInfo'] != null) {
    data.estateProductInfo = json['estateProductInfo'];
  }
  if (json['autoPushEventParam'] != null) {
    data.autoPushEventParam = json['autoPushEventParam'];
  }
  if (json['attach'] != null) {
    data.attach = json['attach'];
  }
  if (json['extendInfo'] != null) {
    data.extendInfo = json['extendInfo'];
  }
  if (json['orderRealEstateAttach'] != null) {
    data.orderRealEstateAttach = RealSourceInfoListOrderRealEstateAttach()
        .fromJson(json['orderRealEstateAttach']);
  }
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'];
  }
  if (json['estateProductCode'] != null) {
    data.estateProductCode = json['estateProductCode'];
  }
  if (json['estateMerchantCode'] != null) {
    data.estateMerchantCode = json['estateMerchantCode'];
  }
  if (json['estateTitle'] != null) {
    data.estateTitle = json['estateTitle'];
  }
  if (json['estateStatus'] != null) {
    data.estateStatus = json['estateStatus'] is String
        ? int.tryParse(json['estateStatus'])
        : json['estateStatus'].toInt();
  }
  if (json['estateSellingPriceType'] != null) {
    data.estateSellingPriceType = json['estateSellingPriceType'] is String
        ? int.tryParse(json['estateSellingPriceType'])
        : json['estateSellingPriceType'].toInt();
  }
  if (json['estatePrice'] != null) {
    data.estatePrice = json['estatePrice'];
  }
  if (json['estateIsNegotiable'] != null) {
    data.estateIsNegotiable = json['estateIsNegotiable'] is String
        ? int.tryParse(json['estateIsNegotiable'])
        : json['estateIsNegotiable'].toInt();
  }
  if (json['estateBuildingArea'] != null) {
    data.estateBuildingArea = json['estateBuildingArea'];
  }
  if (json['estatePanoramicUrl'] != null) {
    data.estatePanoramicUrl = json['estatePanoramicUrl'];
  }
  if (json['estateEditAddr'] != null) {
    data.estateEditAddr = json['estateEditAddr'];
  }
  if (json['estateCity'] != null) {
    data.estateCity = json['estateCity'];
  }
  if (json['estateAddress'] != null) {
    data.estateAddress = json['estateAddress'];
  }
  if (json['estateLng'] != null) {
    data.estateLng = json['estateLng'];
  }
  if (json['estateLat'] != null) {
    data.estateLat = json['estateLat'];
  }
  if (json['estateCoverImg'] != null) {
    data.estateCoverImg = json['estateCoverImg'];
  }
  if (json['estateType'] != null) {
    data.estateType = json['estateType'];
  }
  if (json['estateUnitDesc'] != null) {
    data.estateUnitDesc = json['estateUnitDesc'];
  }
  if (json['projectType'] != null) {
    data.projectType = json['projectType'];
  }
  if (json['propertyType'] != null) {
    data.propertyType = json['propertyType'];
  }
  if (json['qualification'] != null) {
    data.qualification = json['qualification'];
  }
  if (json['orderRealEstateExpandModules'] != null) {
    data.orderRealEstateExpandModules = json['orderRealEstateExpandModules'];
  }
  if (json['orderRealEstateSurroundingInfos'] != null) {
    data.orderRealEstateSurroundingInfos =
        json['orderRealEstateSurroundingInfos'];
  }
  if (json['orderRealEstateUnitInfos'] != null) {
    data.orderRealEstateUnitInfos = json['orderRealEstateUnitInfos'];
  }
  if (json['orderRealEstateTags'] != null) {
    data.orderRealEstateTags = json['orderRealEstateTags'];
  }
  if (json['expandModuleJson'] != null) {
    data.expandModuleJson = json['expandModuleJson'];
  }
  if (json['surroundingInfoJson'] != null) {
    data.surroundingInfoJson = json['surroundingInfoJson'];
  }
  if (json['unitInfoJson'] != null) {
    data.unitInfoJson = json['unitInfoJson'];
  }
  if (json['tagJson'] != null) {
    data.tagJson = json['tagJson'];
  }
  if (json['sourceTypeEnum'] != null) {
    data.sourceTypeEnum = json['sourceTypeEnum'].toString();
  }
  if (json['returnAbleEnum'] != null) {
    data.returnAbleEnum = json['returnAbleEnum'].toString();
  }
  if (json['autoDrawbackEnum'] != null) {
    data.autoDrawbackEnum = json['autoDrawbackEnum'].toString();
  }
  if (json['autoAgentEnum'] != null) {
    data.autoAgentEnum = json['autoAgentEnum'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['sourceTypeName'] != null) {
    data.sourceTypeName = json['sourceTypeName'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'] is String
        ? double.tryParse(json['priceYuan'])
        : json['priceYuan'].toDouble();
  }
  if (json['fileJsonObj'] != null) {
    data.fileJsonObj =
        RealSourceInfoListFileJsonObj().fromJson(json['fileJsonObj']);
  }
  if (json['sourceAgentList'] != null) {
    data.sourceAgentList = json['sourceAgentList'];
  }
  if (json['attachSpec'] != null) {
    data.attachSpec = json['attachSpec'];
  }
  if (json['attachSpecList'] != null) {
    data.attachSpecList = json['attachSpecList'];
  }
  return data;
}

Map<String, dynamic> realSourceInfoListToJson(RealSourceInfoList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['storeCode'] = entity.storeCode;
  data['store'] = entity.store?.toJson();
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['url'] = entity.url;
  data['fileJson'] = entity.fileJson;
  data['price'] = entity.price;
  data['unit'] = entity.unit;
  data['stock'] = entity.stock;
  data['numPerUser'] = entity.numPerUser;
  data['typeCode'] = entity.typeCode;
  data['autoFinishTime'] = entity.autoFinishTime;
  data['returnAble'] = entity.returnAble;
  data['autoDrawback'] = entity.autoDrawback;
  data['skuProperties'] = entity.skuProperties;
  data['skuName'] = entity.skuName;
  data['delayHours'] = entity.delayHours;
  data['skus'] = entity.skus?.map((v) => v.toJson())?.toList();
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['sourceType'] = entity.sourceType;
  data['hidden'] = entity.hidden;
  data['draft'] = entity.draft;
  data['isDraftReaded'] = entity.isDraftReaded;
  data['variables'] = entity.variables;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['autoAgent'] = entity.autoAgent;
  data['agentNum'] = entity.agentNum;
  data['onshelfNum'] = entity.onshelfNum;
  data['agented'] = entity.agented;
  data['currentAuditProductSub'] = entity.currentAuditProductSub;
  data['logistictempCode'] = entity.logistictempCode;
  data['orderLogisticsTemple'] = entity.orderLogisticsTemple?.toJson();
  data['agentUnreaded'] = entity.agentUnreaded;
  data['categoryCodes'] = entity.categoryCodes;
  data['introduce'] = entity.introduce;
  data['isLockSku'] = entity.isLockSku;
  data['isLockInrewardBonus'] = entity.isLockInrewardBonus;
  data['createdUserId'] = entity.createdUserId;
  data['createdUserName'] = entity.createdUserName;
  data['sellOut'] = entity.sellOut;
  data['travelEventType'] = entity.travelEventType;
  data['houseEventCount'] = entity.houseEventCount;
  data['estateProductInfo'] = entity.estateProductInfo;
  data['autoPushEventParam'] = entity.autoPushEventParam;
  data['attach'] = entity.attach;
  data['extendInfo'] = entity.extendInfo;
  data['orderRealEstateAttach'] = entity.orderRealEstateAttach?.toJson();
  data['estateCode'] = entity.estateCode;
  data['estateProductCode'] = entity.estateProductCode;
  data['estateMerchantCode'] = entity.estateMerchantCode;
  data['estateTitle'] = entity.estateTitle;
  data['estateStatus'] = entity.estateStatus;
  data['estateSellingPriceType'] = entity.estateSellingPriceType;
  data['estatePrice'] = entity.estatePrice;
  data['estateIsNegotiable'] = entity.estateIsNegotiable;
  data['estateBuildingArea'] = entity.estateBuildingArea;
  data['estatePanoramicUrl'] = entity.estatePanoramicUrl;
  data['estateEditAddr'] = entity.estateEditAddr;
  data['estateCity'] = entity.estateCity;
  data['estateAddress'] = entity.estateAddress;
  data['estateLng'] = entity.estateLng;
  data['estateLat'] = entity.estateLat;
  data['estateCoverImg'] = entity.estateCoverImg;
  data['estateType'] = entity.estateType;
  data['estateUnitDesc'] = entity.estateUnitDesc;
  data['projectType'] = entity.projectType;
  data['propertyType'] = entity.propertyType;
  data['qualification'] = entity.qualification;
  data['orderRealEstateExpandModules'] = entity.orderRealEstateExpandModules;
  data['orderRealEstateSurroundingInfos'] =
      entity.orderRealEstateSurroundingInfos;
  data['orderRealEstateUnitInfos'] = entity.orderRealEstateUnitInfos;
  data['orderRealEstateTags'] = entity.orderRealEstateTags;
  data['expandModuleJson'] = entity.expandModuleJson;
  data['surroundingInfoJson'] = entity.surroundingInfoJson;
  data['unitInfoJson'] = entity.unitInfoJson;
  data['tagJson'] = entity.tagJson;
  data['sourceTypeEnum'] = entity.sourceTypeEnum;
  data['returnAbleEnum'] = entity.returnAbleEnum;
  data['autoDrawbackEnum'] = entity.autoDrawbackEnum;
  data['autoAgentEnum'] = entity.autoAgentEnum;
  data['statusName'] = entity.statusName;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['sourceTypeName'] = entity.sourceTypeName;
  data['priceYuan'] = entity.priceYuan;
  data['fileJsonObj'] = entity.fileJsonObj?.toJson();
  data['sourceAgentList'] = entity.sourceAgentList;
  data['attachSpec'] = entity.attachSpec;
  data['attachSpecList'] = entity.attachSpecList;
  return data;
}

realSourceInfoListStoreFromJson(
    RealSourceInfoListStore data, Map<String, dynamic> json) {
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['checkInType'] != null) {
    data.checkInType = json['checkInType'].toString();
  }
  if (json['checkInFee'] != null) {
    data.checkInFee = json['checkInFee'] is String
        ? int.tryParse(json['checkInFee'])
        : json['checkInFee'].toInt();
  }
  if (json['checkInST'] != null) {
    data.checkInST = json['checkInST'] is String
        ? int.tryParse(json['checkInST'])
        : json['checkInST'].toInt();
  }
  if (json['checkInET'] != null) {
    data.checkInET = json['checkInET'] is String
        ? int.tryParse(json['checkInET'])
        : json['checkInET'].toInt();
  }
  if (json['channelType'] != null) {
    data.channelType = json['channelType'];
  }
  if (json['reason'] != null) {
    data.reason = json['reason'];
  }
  if (json['reasonUrl'] != null) {
    data.reasonUrl = json['reasonUrl'];
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['merchantTypeAuditTime'] != null) {
    data.merchantTypeAuditTime = json['merchantTypeAuditTime'];
  }
  if (json['promoterId'] != null) {
    data.promoterId = json['promoterId'].toString();
  }
  if (json['promoterCT'] != null) {
    data.promoterCT = json['promoterCT'];
  }
  if (json['merchantCity'] != null) {
    data.merchantCity =
        RealSourceInfoListStoreMerchantCity().fromJson(json['merchantCity']);
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince = json['merchantProvince'];
  }
  if (json['merchantArea'] != null) {
    data.merchantArea = json['merchantArea'];
  }
  if (json['merchantCityId'] != null) {
    data.merchantCityId = json['merchantCityId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['hiddenPhone'] != null) {
    data.hiddenPhone = json['hiddenPhone'] is String
        ? int.tryParse(json['hiddenPhone'])
        : json['hiddenPhone'].toInt();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['bg'] != null) {
    data.bg = json['bg'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = (json['bgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['openingTime'] != null) {
    data.openingTime = json['openingTime'];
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
  if (json['intro'] != null) {
    data.intro = json['intro'].toString();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['userNickname'] != null) {
    data.userNickname = json['userNickname'].toString();
  }
  if (json['userPhone'] != null) {
    data.userPhone = json['userPhone'].toString();
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'].toString();
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
  }
  if (json['hotRankProvince'] != null) {
    data.hotRankProvince = json['hotRankProvince'] is String
        ? int.tryParse(json['hotRankProvince'])
        : json['hotRankProvince'].toInt();
  }
  if (json['hotRankCountry'] != null) {
    data.hotRankCountry = json['hotRankCountry'] is String
        ? int.tryParse(json['hotRankCountry'])
        : json['hotRankCountry'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['tagNameBig'] != null) {
    data.tagNameBig = json['tagNameBig'].toString();
  }
  if (json['tagRankLocal'] != null) {
    data.tagRankLocal = json['tagRankLocal'] is String
        ? int.tryParse(json['tagRankLocal'])
        : json['tagRankLocal'].toInt();
  }
  if (json['tagRankProvince'] != null) {
    data.tagRankProvince = json['tagRankProvince'] is String
        ? int.tryParse(json['tagRankProvince'])
        : json['tagRankProvince'].toInt();
  }
  if (json['tagRankCountry'] != null) {
    data.tagRankCountry = json['tagRankCountry'] is String
        ? int.tryParse(json['tagRankCountry'])
        : json['tagRankCountry'].toInt();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? double.tryParse(json['distance'])
        : json['distance'].toDouble();
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? int.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toInt();
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? int.tryParse(json['isFavorites'])
        : json['isFavorites'].toInt();
  }
  if (json['favoritesUserId'] != null) {
    data.favoritesUserId = json['favoritesUserId'];
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['incharge'] != null) {
    data.incharge = json['incharge'].toString();
  }
  if (json['inchargePhone'] != null) {
    data.inchargePhone = json['inchargePhone'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['docs'] != null) {
    data.docs = json['docs'];
  }
  if (json['albumBg'] != null) {
    data.albumBg = json['albumBg'];
  }
  if (json['certified'] != null) {
    data.certified = json['certified'] is String
        ? int.tryParse(json['certified'])
        : json['certified'].toInt();
  }
  if (json['template'] != null) {
    data.template = json['template'];
  }
  if (json['templates'] != null) {
    data.templates = json['templates'];
  }
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? int.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toInt();
  }
  if (json['trial'] != null) {
    data.trial = json['trial'] is String
        ? int.tryParse(json['trial'])
        : json['trial'].toInt();
  }
  if (json['trialET'] != null) {
    data.trialET = json['trialET'];
  }
  if (json['trialMerchant'] != null) {
    data.trialMerchant = json['trialMerchant'] is String
        ? int.tryParse(json['trialMerchant'])
        : json['trialMerchant'].toInt();
  }
  if (json['trialChannel'] != null) {
    data.trialChannel = json['trialChannel'] is String
        ? int.tryParse(json['trialChannel'])
        : json['trialChannel'].toInt();
  }
  if (json['trialUltimate'] != null) {
    data.trialUltimate = json['trialUltimate'] is String
        ? int.tryParse(json['trialUltimate'])
        : json['trialUltimate'].toInt();
  }
  if (json['trialDemotionMerchant'] != null) {
    data.trialDemotionMerchant = json['trialDemotionMerchant'] is String
        ? int.tryParse(json['trialDemotionMerchant'])
        : json['trialDemotionMerchant'].toInt();
  }
  if (json['trialDemotionChannel'] != null) {
    data.trialDemotionChannel = json['trialDemotionChannel'] is String
        ? int.tryParse(json['trialDemotionChannel'])
        : json['trialDemotionChannel'].toInt();
  }
  if (json['isLive'] != null) {
    data.isLive = json['isLive'];
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'];
  }
  if (json['liveDesc'] != null) {
    data.liveDesc = json['liveDesc'].toString();
  }
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? int.tryParse(json['cardNum'])
        : json['cardNum'].toInt();
  }
  if (json['amapGeo'] != null) {
    data.amapGeo = json['amapGeo'];
  }
  if (json['eventNews'] != null) {
    data.eventNews = json['eventNews'];
  }
  if (json['vr'] != null) {
    data.vr = json['vr'].toString();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'];
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['natureName'] != null) {
    data.natureName = json['natureName'].toString();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['hiddenPhoneSrc'] != null) {
    data.hiddenPhoneSrc = json['hiddenPhoneSrc'].toString();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? int.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toInt();
  }
  if (json['channelET'] != null) {
    data.channelET = json['channelET'] is String
        ? int.tryParse(json['channelET'])
        : json['channelET'].toInt();
  }
  if (json['ultimateET'] != null) {
    data.ultimateET = json['ultimateET'] is String
        ? int.tryParse(json['ultimateET'])
        : json['ultimateET'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  return data;
}

Map<String, dynamic> realSourceInfoListStoreToJson(
    RealSourceInfoListStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['userId'] = entity.userId;
  data['checkInType'] = entity.checkInType;
  data['checkInFee'] = entity.checkInFee;
  data['checkInST'] = entity.checkInST;
  data['checkInET'] = entity.checkInET;
  data['channelType'] = entity.channelType;
  data['reason'] = entity.reason;
  data['reasonUrl'] = entity.reasonUrl;
  data['merchantType'] = entity.merchantType;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['merchantTypeAuditTime'] = entity.merchantTypeAuditTime;
  data['promoterId'] = entity.promoterId;
  data['promoterCT'] = entity.promoterCT;
  data['merchantCity'] = entity.merchantCity?.toJson();
  data['merchantProvince'] = entity.merchantProvince;
  data['merchantArea'] = entity.merchantArea;
  data['merchantCityId'] = entity.merchantCityId;
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['phone'] = entity.phone;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['addr'] = entity.addr;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['openingTime'] = entity.openingTime;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['intro'] = entity.intro;
  data['userName'] = entity.userName;
  data['userNickname'] = entity.userNickname;
  data['userPhone'] = entity.userPhone;
  data['hot'] = entity.hot;
  data['userHeadimg'] = entity.userHeadimg;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['tagNameBig'] = entity.tagNameBig;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['hidden'] = entity.hidden;
  data['distance'] = entity.distance;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['lookEachOther'] = entity.lookEachOther;
  data['isFavorites'] = entity.isFavorites;
  data['favoritesUserId'] = entity.favoritesUserId;
  data['nature'] = entity.nature;
  data['incharge'] = entity.incharge;
  data['inchargePhone'] = entity.inchargePhone;
  data['headimg'] = entity.headimg;
  data['docs'] = entity.docs;
  data['albumBg'] = entity.albumBg;
  data['certified'] = entity.certified;
  data['template'] = entity.template;
  data['templates'] = entity.templates;
  data['offlinePayment'] = entity.offlinePayment;
  data['trial'] = entity.trial;
  data['trialET'] = entity.trialET;
  data['trialMerchant'] = entity.trialMerchant;
  data['trialChannel'] = entity.trialChannel;
  data['trialUltimate'] = entity.trialUltimate;
  data['trialDemotionMerchant'] = entity.trialDemotionMerchant;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['isLive'] = entity.isLive;
  data['recordingUrl'] = entity.recordingUrl;
  data['liveDesc'] = entity.liveDesc;
  data['cardNum'] = entity.cardNum;
  data['amapGeo'] = entity.amapGeo;
  data['eventNews'] = entity.eventNews;
  data['vr'] = entity.vr;
  data['userCode'] = entity.userCode;
  data['statusName'] = entity.statusName;
  data['natureName'] = entity.natureName;
  data['official'] = entity.official;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['ultimate'] = entity.ultimate;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['channelET'] = entity.channelET;
  data['ultimateET'] = entity.ultimateET;
  data['channel'] = entity.channel;
  return data;
}

realSourceInfoListStoreMerchantCityFromJson(
    RealSourceInfoListStoreMerchantCity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['pcode'] != null) {
    data.pcode = json['pcode'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'].toString();
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'] is String
        ? int.tryParse(json['agentUserId'])
        : json['agentUserId'].toInt();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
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
  if (json['tid'] != null) {
    data.tid =
        json['tid'] is String ? int.tryParse(json['tid']) : json['tid'].toInt();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> realSourceInfoListStoreMerchantCityToJson(
    RealSourceInfoListStoreMerchantCity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['pcode'] = entity.pcode;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['agentUserId'] = entity.agentUserId;
  data['agentUserName'] = entity.agentUserName;
  data['sort'] = entity.sort;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['tid'] = entity.tid;
  data['orderCode'] = entity.orderCode;
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

realSourceInfoListSkusFromJson(
    RealSourceInfoListSkus data, Map<String, dynamic> json) {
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['suggestedPrice'] != null) {
    data.suggestedPrice = json['suggestedPrice'] is String
        ? int.tryParse(json['suggestedPrice'])
        : json['suggestedPrice'].toInt();
  }
  if (json['damagePrice'] != null) {
    data.damagePrice = json['damagePrice'] is String
        ? int.tryParse(json['damagePrice'])
        : json['damagePrice'].toInt();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['properties'] != null) {
    data.properties = json['properties'].toString();
  }
  if (json['productSpecs'] != null) {
    data.productSpecs = json['productSpecs'];
  }
  if (json['weight'] != null) {
    data.weight = json['weight'] is String
        ? int.tryParse(json['weight'])
        : json['weight'].toInt();
  }
  if (json['newsInfo'] != null) {
    data.newsInfo = json['newsInfo'];
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'];
  }
  if (json['newsId'] != null) {
    data.newsId = json['newsId'];
  }
  if (json['sharePartnerBonus'] != null) {
    data.sharePartnerBonus = json['sharePartnerBonus'] is String
        ? int.tryParse(json['sharePartnerBonus'])
        : json['sharePartnerBonus'].toInt();
  }
  if (json['causePartnerBonus'] != null) {
    data.causePartnerBonus = json['causePartnerBonus'] is String
        ? int.tryParse(json['causePartnerBonus'])
        : json['causePartnerBonus'].toInt();
  }
  if (json['retailPrice'] != null) {
    data.retailPrice = json['retailPrice'] is String
        ? int.tryParse(json['retailPrice'])
        : json['retailPrice'].toInt();
  }
  if (json['suggestedPriceYuan'] != null) {
    data.suggestedPriceYuan = json['suggestedPriceYuan'].toString();
  }
  if (json['damagePriceYuan'] != null) {
    data.damagePriceYuan = json['damagePriceYuan'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'].toString();
  }
  return data;
}

Map<String, dynamic> realSourceInfoListSkusToJson(
    RealSourceInfoListSkus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['name'] = entity.name;
  data['price'] = entity.price;
  data['suggestedPrice'] = entity.suggestedPrice;
  data['damagePrice'] = entity.damagePrice;
  data['stock'] = entity.stock;
  data['url'] = entity.url;
  data['properties'] = entity.properties;
  data['productSpecs'] = entity.productSpecs;
  data['weight'] = entity.weight;
  data['newsInfo'] = entity.newsInfo;
  data['storeCode'] = entity.storeCode;
  data['newsId'] = entity.newsId;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['retailPrice'] = entity.retailPrice;
  data['suggestedPriceYuan'] = entity.suggestedPriceYuan;
  data['damagePriceYuan'] = entity.damagePriceYuan;
  data['priceYuan'] = entity.priceYuan;
  return data;
}

realSourceInfoListOrderLogisticsTempleFromJson(
    RealSourceInfoListOrderLogisticsTemple data, Map<String, dynamic> json) {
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['sourceAddress'] != null) {
    data.sourceAddress = json['sourceAddress'].toString();
  }
  if (json['sourceProvinceCode'] != null) {
    data.sourceProvinceCode = json['sourceProvinceCode'].toString();
  }
  if (json['sourceCityCode'] != null) {
    data.sourceCityCode = json['sourceCityCode'].toString();
  }
  if (json['sourceAreaCode'] != null) {
    data.sourceAreaCode = json['sourceAreaCode'].toString();
  }
  if (json['sourceProvinceName'] != null) {
    data.sourceProvinceName = json['sourceProvinceName'].toString();
  }
  if (json['sourceCityName'] != null) {
    data.sourceCityName = json['sourceCityName'].toString();
  }
  if (json['sourceAreaName'] != null) {
    data.sourceAreaName = json['sourceAreaName'].toString();
  }
  if (json['sourceAllAddress'] != null) {
    data.sourceAllAddress = json['sourceAllAddress'].toString();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'].toString();
  }
  if (json['createdUserName'] != null) {
    data.createdUserName = json['createdUserName'].toString();
  }
  if (json['modifiedUserId'] != null) {
    data.modifiedUserId = json['modifiedUserId'].toString();
  }
  if (json['modifiedUserName'] != null) {
    data.modifiedUserName = json['modifiedUserName'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'];
  }
  if (json['chargeType'] != null) {
    data.chargeType = json['chargeType'] is String
        ? int.tryParse(json['chargeType'])
        : json['chargeType'].toInt();
  }
  if (json['freeShippAreaList'] != null) {
    data.freeShippAreaList = json['freeShippAreaList'];
  }
  if (json['payAreaList'] != null) {
    data.payAreaList = json['payAreaList'];
  }
  if (json['notlogisticAreaList'] != null) {
    data.notlogisticAreaList = json['notlogisticAreaList'];
  }
  if (json['chargerDetailList'] != null) {
    data.chargerDetailList = json['chargerDetailList'];
  }
  if (json['isAllFreeShipp'] != null) {
    data.isAllFreeShipp = json['isAllFreeShipp'] is String
        ? int.tryParse(json['isAllFreeShipp'])
        : json['isAllFreeShipp'].toInt();
  }
  return data;
}

Map<String, dynamic> realSourceInfoListOrderLogisticsTempleToJson(
    RealSourceInfoListOrderLogisticsTemple entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['storeCode'] = entity.storeCode;
  data['sourceAddress'] = entity.sourceAddress;
  data['sourceProvinceCode'] = entity.sourceProvinceCode;
  data['sourceCityCode'] = entity.sourceCityCode;
  data['sourceAreaCode'] = entity.sourceAreaCode;
  data['sourceProvinceName'] = entity.sourceProvinceName;
  data['sourceCityName'] = entity.sourceCityName;
  data['sourceAreaName'] = entity.sourceAreaName;
  data['sourceAllAddress'] = entity.sourceAllAddress;
  data['createdUserId'] = entity.createdUserId;
  data['createdUserName'] = entity.createdUserName;
  data['modifiedUserId'] = entity.modifiedUserId;
  data['modifiedUserName'] = entity.modifiedUserName;
  data['productCode'] = entity.productCode;
  data['chargeType'] = entity.chargeType;
  data['freeShippAreaList'] = entity.freeShippAreaList;
  data['payAreaList'] = entity.payAreaList;
  data['notlogisticAreaList'] = entity.notlogisticAreaList;
  data['chargerDetailList'] = entity.chargerDetailList;
  data['isAllFreeShipp'] = entity.isAllFreeShipp;
  return data;
}

realSourceInfoListOrderRealEstateAttachFromJson(
    RealSourceInfoListOrderRealEstateAttach data, Map<String, dynamic> json) {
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['estateStatus'] != null) {
    data.estateStatus = json['estateStatus'] is String
        ? int.tryParse(json['estateStatus'])
        : json['estateStatus'].toInt();
  }
  if (json['sellingPriceType'] != null) {
    data.sellingPriceType = json['sellingPriceType'] is String
        ? int.tryParse(json['sellingPriceType'])
        : json['sellingPriceType'].toInt();
  }
  if (json['price'] != null) {
    data.price = json['price'].toString();
  }
  if (json['isNegotiable'] != null) {
    data.isNegotiable = json['isNegotiable'] is String
        ? int.tryParse(json['isNegotiable'])
        : json['isNegotiable'].toInt();
  }
  if (json['buildingArea'] != null) {
    data.buildingArea = json['buildingArea'].toString();
  }
  if (json['panoramicUrl'] != null) {
    data.panoramicUrl = json['panoramicUrl'].toString();
  }
  if (json['editAddr'] != null) {
    data.editAddr = json['editAddr'].toString();
  }
  if (json['city'] != null) {
    data.city = json['city'].toString();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'].toString();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'].toString();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'];
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['unitDesc'] != null) {
    data.unitDesc = json['unitDesc'].toString();
  }
  if (json['projectType'] != null) {
    data.projectType = json['projectType'];
  }
  if (json['propertyType'] != null) {
    data.propertyType = json['propertyType'];
  }
  if (json['qualification'] != null) {
    data.qualification = json['qualification'];
  }
  if (json['estateExpandModules'] != null) {
    data.estateExpandModules = (json['estateExpandModules'] as List)
        .map((v) => RealSourceInfoListOrderRealEstateAttachEstateExpandModules()
            .fromJson(v))
        .toList();
  }
  if (json['estateSurroundingInfos'] != null) {
    data.estateSurroundingInfos = (json['estateSurroundingInfos'] as List)
        .map((v) =>
            RealSourceInfoListOrderRealEstateAttachEstateSurroundingInfos()
                .fromJson(v))
        .toList();
  }
  if (json['estateUnitInfos'] != null) {
    data.estateUnitInfos = (json['estateUnitInfos'] as List)
        .map((v) => RealSourceInfoListOrderRealEstateAttachEstateUnitInfos()
            .fromJson(v))
        .toList();
  }
  if (json['estateTags'] != null) {
    data.estateTags = (json['estateTags'] as List)
        .map((v) =>
            RealSourceInfoListOrderRealEstateAttachEstateTags().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> realSourceInfoListOrderRealEstateAttachToJson(
    RealSourceInfoListOrderRealEstateAttach entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['merchantCode'] = entity.merchantCode;
  data['title'] = entity.title;
  data['estateStatus'] = entity.estateStatus;
  data['sellingPriceType'] = entity.sellingPriceType;
  data['price'] = entity.price;
  data['isNegotiable'] = entity.isNegotiable;
  data['buildingArea'] = entity.buildingArea;
  data['panoramicUrl'] = entity.panoramicUrl;
  data['editAddr'] = entity.editAddr;
  data['city'] = entity.city;
  data['address'] = entity.address;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['coverImg'] = entity.coverImg;
  data['type'] = entity.type;
  data['unitDesc'] = entity.unitDesc;
  data['projectType'] = entity.projectType;
  data['propertyType'] = entity.propertyType;
  data['qualification'] = entity.qualification;
  data['estateExpandModules'] =
      entity.estateExpandModules?.map((v) => v.toJson())?.toList();
  data['estateSurroundingInfos'] =
      entity.estateSurroundingInfos?.map((v) => v.toJson())?.toList();
  data['estateUnitInfos'] =
      entity.estateUnitInfos?.map((v) => v.toJson())?.toList();
  data['estateTags'] = entity.estateTags?.map((v) => v.toJson())?.toList();
  return data;
}

realSourceInfoListOrderRealEstateAttachEstateExpandModulesFromJson(
    RealSourceInfoListOrderRealEstateAttachEstateExpandModules data,
    Map<String, dynamic> json) {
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
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['contentJson'] != null) {
    data.contentJson = json['contentJson'];
  }
  if (json['entry'] != null) {
    data.entry = (json['entry'] as List)
        .map((v) =>
            RealSourceInfoListOrderRealEstateAttachEstateExpandModulesEntry()
                .fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic>
    realSourceInfoListOrderRealEstateAttachEstateExpandModulesToJson(
        RealSourceInfoListOrderRealEstateAttachEstateExpandModules entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['title'] = entity.title;
  data['type'] = entity.type;
  data['contentJson'] = entity.contentJson;
  data['entry'] = entity.entry?.map((v) => v.toJson())?.toList();
  return data;
}

realSourceInfoListOrderRealEstateAttachEstateExpandModulesEntryFromJson(
    RealSourceInfoListOrderRealEstateAttachEstateExpandModulesEntry data,
    Map<String, dynamic> json) {
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['details'] != null) {
    data.details = json['details'].toString();
  }
  return data;
}

Map<String, dynamic>
    realSourceInfoListOrderRealEstateAttachEstateExpandModulesEntryToJson(
        RealSourceInfoListOrderRealEstateAttachEstateExpandModulesEntry
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['title'] = entity.title;
  data['details'] = entity.details;
  return data;
}

realSourceInfoListOrderRealEstateAttachEstateSurroundingInfosFromJson(
    RealSourceInfoListOrderRealEstateAttachEstateSurroundingInfos data,
    Map<String, dynamic> json) {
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
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'];
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['description'] != null) {
    data.description = json['description'];
  }
  if (json['lng'] != null) {
    data.lng = json['lng'];
  }
  if (json['lat'] != null) {
    data.lat = json['lat'];
  }
  return data;
}

Map<String, dynamic>
    realSourceInfoListOrderRealEstateAttachEstateSurroundingInfosToJson(
        RealSourceInfoListOrderRealEstateAttachEstateSurroundingInfos entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['estateCode'] = entity.estateCode;
  data['title'] = entity.title;
  data['tag'] = entity.tag;
  data['type'] = entity.type;
  data['description'] = entity.description;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  return data;
}

realSourceInfoListOrderRealEstateAttachEstateUnitInfosFromJson(
    RealSourceInfoListOrderRealEstateAttachEstateUnitInfos data,
    Map<String, dynamic> json) {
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
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['estateCode'] != null) {
    data.estateCode = json['estateCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['sellingPriceType'] != null) {
    data.sellingPriceType = json['sellingPriceType'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'].toString();
  }
  if (json['isNegotiable'] != null) {
    data.isNegotiable = json['isNegotiable'] is String
        ? int.tryParse(json['isNegotiable'])
        : json['isNegotiable'].toInt();
  }
  if (json['unitStructure'] != null) {
    data.unitStructure = json['unitStructure'].toString();
  }
  if (json['usageArea'] != null) {
    data.usageArea = json['usageArea'].toString();
  }
  if (json['panoramicUrl'] != null) {
    data.panoramicUrl = json['panoramicUrl'].toString();
  }
  if (json['mediaJson'] != null) {
    data.mediaJson = json['mediaJson'];
  }
  if (json['medias'] != null) {
    data.medias = (json['medias'] as List)
        .map((v) =>
            RealSourceInfoListOrderRealEstateAttachEstateUnitInfosMedias()
                .fromJson(v))
        .toList();
  }
  if (json['buildingArea'] != null) {
    data.buildingArea = json['buildingArea'].toString();
  }
  if (json['availableArea'] != null) {
    data.availableArea = json['availableArea'].toString();
  }
  if (json['unitType'] != null) {
    data.unitType = json['unitType'].toString();
  }
  if (json['floorHeight'] != null) {
    data.floorHeight = json['floorHeight'].toString();
  }
  if (json['unitDistribution'] != null) {
    data.unitDistribution = json['unitDistribution'].toString();
  }
  if (json['downPaymentRatio'] != null) {
    data.downPaymentRatio = json['downPaymentRatio'].toString();
  }
  if (json['property'] != null) {
    data.property = json['property'].toString();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'].toString();
  }
  if (json['unitTags'] != null) {
    data.unitTags = json['unitTags'];
  }
  if (json['unitModules'] != null) {
    data.unitModules = json['unitModules'];
  }
  if (json['unitExpandModulesList'] != null) {
    data.unitExpandModulesList = (json['unitExpandModulesList'] as List)
        .map((v) => v)
        .toList()
        .cast<dynamic>();
  }
  if (json['unitTagsList'] != null) {
    data.unitTagsList = (json['unitTagsList'] as List)
        .map((v) =>
            RealSourceInfoListOrderRealEstateAttachEstateUnitInfosUnitTagsList()
                .fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic>
    realSourceInfoListOrderRealEstateAttachEstateUnitInfosToJson(
        RealSourceInfoListOrderRealEstateAttachEstateUnitInfos entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['estateCode'] = entity.estateCode;
  data['title'] = entity.title;
  data['sellingPriceType'] = entity.sellingPriceType;
  data['price'] = entity.price;
  data['isNegotiable'] = entity.isNegotiable;
  data['unitStructure'] = entity.unitStructure;
  data['usageArea'] = entity.usageArea;
  data['panoramicUrl'] = entity.panoramicUrl;
  data['mediaJson'] = entity.mediaJson;
  data['medias'] = entity.medias?.map((v) => v.toJson())?.toList();
  data['buildingArea'] = entity.buildingArea;
  data['availableArea'] = entity.availableArea;
  data['unitType'] = entity.unitType;
  data['floorHeight'] = entity.floorHeight;
  data['unitDistribution'] = entity.unitDistribution;
  data['downPaymentRatio'] = entity.downPaymentRatio;
  data['property'] = entity.property;
  data['coverImg'] = entity.coverImg;
  data['unitTags'] = entity.unitTags;
  data['unitModules'] = entity.unitModules;
  data['unitExpandModulesList'] = entity.unitExpandModulesList;
  data['unitTagsList'] = entity.unitTagsList?.map((v) => v.toJson())?.toList();
  return data;
}

realSourceInfoListOrderRealEstateAttachEstateUnitInfosMediasFromJson(
    RealSourceInfoListOrderRealEstateAttachEstateUnitInfosMedias data,
    Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic>
    realSourceInfoListOrderRealEstateAttachEstateUnitInfosMediasToJson(
        RealSourceInfoListOrderRealEstateAttachEstateUnitInfosMedias entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['url'] = entity.url;
  return data;
}

realSourceInfoListOrderRealEstateAttachEstateUnitInfosUnitTagsListFromJson(
    RealSourceInfoListOrderRealEstateAttachEstateUnitInfosUnitTagsList data,
    Map<String, dynamic> json) {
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
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  return data;
}

Map<String, dynamic>
    realSourceInfoListOrderRealEstateAttachEstateUnitInfosUnitTagsListToJson(
        RealSourceInfoListOrderRealEstateAttachEstateUnitInfosUnitTagsList
            entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['type'] = entity.type;
  data['tag'] = entity.tag;
  return data;
}

realSourceInfoListOrderRealEstateAttachEstateTagsFromJson(
    RealSourceInfoListOrderRealEstateAttachEstateTags data,
    Map<String, dynamic> json) {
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
  if (json['relatedCode'] != null) {
    data.relatedCode = json['relatedCode'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  return data;
}

Map<String, dynamic> realSourceInfoListOrderRealEstateAttachEstateTagsToJson(
    RealSourceInfoListOrderRealEstateAttachEstateTags entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['relatedCode'] = entity.relatedCode;
  data['type'] = entity.type;
  data['tag'] = entity.tag;
  return data;
}

realSourceInfoListFileJsonObjFromJson(
    RealSourceInfoListFileJsonObj data, Map<String, dynamic> json) {
  if (json['illustration'] != null) {
    data.illustration = (json['illustration'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> realSourceInfoListFileJsonObjToJson(
    RealSourceInfoListFileJsonObj entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['illustration'] = entity.illustration;
  return data;
}
