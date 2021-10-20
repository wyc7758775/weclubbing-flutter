import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///  房地产货源实体
class RealSourceInfo with JsonConvert<RealSourceInfo> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filterKey;
  dynamic? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<RealSourceInfoList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  bool? jumpEnable;
  dynamic? searchValue;
}

class RealSourceInfoList with JsonConvert<RealSourceInfoList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? storeCode;
  RealSourceInfoListStore? store;
  String? name;
  String? description;
  String? url;
  String? fileJson;
  int? price;
  dynamic? unit;
  int? stock;
  int? numPerUser;
  String? typeCode;
  int? autoFinishTime;
  int? returnAble;
  int? autoDrawback;
  dynamic? skuProperties;
  dynamic? skuName;
  int? delayHours;
  List<RealSourceInfoListSkus>? skus;
  int? startTime;
  int? endTime;
  String? sourceType;
  int? hidden;
  int? draft;
  int? isDraftReaded;
  List<dynamic>? variables;
  String? tagCode;
  String? tagName;
  int? autoAgent;
  int? agentNum;
  int? onshelfNum;
  bool? agented;
  dynamic? currentAuditProductSub;
  String? logistictempCode;
  RealSourceInfoListOrderLogisticsTemple? orderLogisticsTemple;
  int? agentUnreaded;
  List<dynamic>? categoryCodes;
  String? introduce;
  int? isLockSku;
  int? isLockInrewardBonus;
  int? createdUserId;
  String? createdUserName;
  int? sellOut;
  dynamic? travelEventType;
  int? houseEventCount;
  dynamic? estateProductInfo;
  dynamic? autoPushEventParam;
  dynamic? attach;
  dynamic? extendInfo;
  RealSourceInfoListOrderRealEstateAttach? orderRealEstateAttach;
  dynamic? estateCode;
  dynamic? estateProductCode;
  dynamic? estateMerchantCode;
  dynamic? estateTitle;
  int? estateStatus;
  int? estateSellingPriceType;
  dynamic? estatePrice;
  int? estateIsNegotiable;
  dynamic? estateBuildingArea;
  dynamic? estatePanoramicUrl;
  dynamic? estateEditAddr;
  dynamic? estateCity;
  dynamic? estateAddress;
  dynamic? estateLng;
  dynamic? estateLat;
  dynamic? estateCoverImg;
  dynamic? estateType;
  dynamic? estateUnitDesc;
  dynamic? projectType;
  dynamic? propertyType;
  dynamic? qualification;
  dynamic? orderRealEstateExpandModules;
  dynamic? orderRealEstateSurroundingInfos;
  dynamic? orderRealEstateUnitInfos;
  dynamic? orderRealEstateTags;
  dynamic? expandModuleJson;
  dynamic? surroundingInfoJson;
  dynamic? unitInfoJson;
  dynamic? tagJson;
  String? sourceTypeEnum;
  String? returnAbleEnum;
  String? autoDrawbackEnum;
  String? autoAgentEnum;
  String? statusName;
  String? typeCodeEnum;
  String? sourceTypeName;
  double? priceYuan;
  RealSourceInfoListFileJsonObj? fileJsonObj;
  dynamic? sourceAgentList;
  dynamic? attachSpec;
  dynamic? attachSpecList;
}

class RealSourceInfoListStore with JsonConvert<RealSourceInfoListStore> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? userId;
  String? checkInType;
  int? checkInFee;
  int? checkInST;
  int? checkInET;
  dynamic? channelType;
  dynamic? reason;
  dynamic? reasonUrl;
  String? merchantType;
  dynamic? merchantTypeAudit;
  dynamic? merchantTypeAuditTime;
  String? promoterId;
  dynamic? promoterCT;
  RealSourceInfoListStoreMerchantCity? merchantCity;
  dynamic? merchantProvince;
  dynamic? merchantArea;
  String? merchantCityId;
  String? name;
  String? shortName;
  String? phone;
  int? hiddenPhone;
  String? addr;
  String? bg;
  List<String>? bgUrls;
  dynamic? openingTime;
  double? lng;
  double? lat;
  String? intro;
  String? userName;
  String? userNickname;
  String? userPhone;
  int? hot;
  String? userHeadimg;
  int? hotRankLocal;
  int? hotRankProvince;
  int? hotRankCountry;
  String? tagCode;
  String? tagName;
  String? tagNameBig;
  int? tagRankLocal;
  int? tagRankProvince;
  int? tagRankCountry;
  int? hidden;
  double? distance;
  String? tagCodeBig;
  int? lookEachOther;
  int? isFavorites;
  dynamic? favoritesUserId;
  int? nature;
  String? incharge;
  String? inchargePhone;
  String? headimg;
  dynamic? docs;
  dynamic? albumBg;
  int? certified;
  dynamic? template;
  dynamic? templates;
  int? offlinePayment;
  int? trial;
  dynamic? trialET;
  int? trialMerchant;
  int? trialChannel;
  int? trialUltimate;
  int? trialDemotionMerchant;
  int? trialDemotionChannel;
  dynamic? isLive;
  dynamic? recordingUrl;
  String? liveDesc;
  int? cardNum;
  dynamic? amapGeo;
  bool? eventNews;
  String? vr;
  dynamic? userCode;
  String? statusName;
  String? natureName;
  int? official;
  String? hiddenPhoneSrc;
  int? ultimate;
  int? merchantTypeStatus;
  int? channelET;
  int? ultimateET;
  int? channel;
}

class RealSourceInfoListStoreMerchantCity
    with JsonConvert<RealSourceInfoListStoreMerchantCity> {
  String? id;
  String? code;
  dynamic? pcode;
  String? name;
  String? cityCode;
  int? agentUserId;
  String? agentUserName;
  int? sort;
  double? lng;
  double? lat;
  int? tid;
  String? orderCode;
  String? pcodeStr;
}

class RealSourceInfoListSkus with JsonConvert<RealSourceInfoListSkus> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? productCode;
  String? name;
  int? price;
  int? suggestedPrice;
  int? damagePrice;
  int? stock;
  String? url;
  String? properties;
  dynamic? productSpecs;
  int? weight;
  dynamic? newsInfo;
  dynamic? storeCode;
  dynamic? newsId;
  int? sharePartnerBonus;
  int? causePartnerBonus;
  int? retailPrice;
  String? suggestedPriceYuan;
  String? damagePriceYuan;
  String? priceYuan;
}

class RealSourceInfoListOrderLogisticsTemple
    with JsonConvert<RealSourceInfoListOrderLogisticsTemple> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? name;
  String? storeCode;
  String? sourceAddress;
  String? sourceProvinceCode;
  String? sourceCityCode;
  String? sourceAreaCode;
  String? sourceProvinceName;
  String? sourceCityName;
  String? sourceAreaName;
  String? sourceAllAddress;
  String? createdUserId;
  String? createdUserName;
  String? modifiedUserId;
  String? modifiedUserName;
  dynamic? productCode;
  int? chargeType;
  dynamic? freeShippAreaList;
  dynamic? payAreaList;
  dynamic? notlogisticAreaList;
  dynamic? chargerDetailList;
  int? isAllFreeShipp;
}

class RealSourceInfoListOrderRealEstateAttach
    with JsonConvert<RealSourceInfoListOrderRealEstateAttach> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? code;
  String? productCode;
  String? merchantCode;
  String? title;
  int? estateStatus;
  int? sellingPriceType;
  String? price;
  int? isNegotiable;
  String? buildingArea;
  String? panoramicUrl;
  String? editAddr;
  String? city;
  String? address;
  String? lng;
  String? lat;
  dynamic? coverImg;
  String? type;
  String? unitDesc;
  dynamic? projectType;
  dynamic? propertyType;
  dynamic? qualification;
  List<RealSourceInfoListOrderRealEstateAttachEstateExpandModules>?
      estateExpandModules;
  List<RealSourceInfoListOrderRealEstateAttachEstateSurroundingInfos>?
      estateSurroundingInfos;
  List<RealSourceInfoListOrderRealEstateAttachEstateUnitInfos>? estateUnitInfos;
  List<RealSourceInfoListOrderRealEstateAttachEstateTags>? estateTags;
}

class RealSourceInfoListOrderRealEstateAttachEstateExpandModules
    with
        JsonConvert<
            RealSourceInfoListOrderRealEstateAttachEstateExpandModules> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? relatedCode;
  String? title;
  String? type;
  dynamic? contentJson;
  List<RealSourceInfoListOrderRealEstateAttachEstateExpandModulesEntry>? entry;
}

class RealSourceInfoListOrderRealEstateAttachEstateExpandModulesEntry
    with
        JsonConvert<
            RealSourceInfoListOrderRealEstateAttachEstateExpandModulesEntry> {
  String? title;
  String? details;
}

class RealSourceInfoListOrderRealEstateAttachEstateSurroundingInfos
    with
        JsonConvert<
            RealSourceInfoListOrderRealEstateAttachEstateSurroundingInfos> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? estateCode;
  String? title;
  dynamic? tag;
  dynamic? type;
  dynamic? description;
  dynamic? lng;
  dynamic? lat;
}

class RealSourceInfoListOrderRealEstateAttachEstateUnitInfos
    with JsonConvert<RealSourceInfoListOrderRealEstateAttachEstateUnitInfos> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? code;
  String? estateCode;
  String? title;
  String? sellingPriceType;
  String? price;
  int? isNegotiable;
  String? unitStructure;
  String? usageArea;
  String? panoramicUrl;
  dynamic? mediaJson;
  List<RealSourceInfoListOrderRealEstateAttachEstateUnitInfosMedias>? medias;
  String? buildingArea;
  String? availableArea;
  String? unitType;
  String? floorHeight;
  String? unitDistribution;
  String? downPaymentRatio;
  String? property;
  String? coverImg;
  dynamic? unitTags;
  dynamic? unitModules;
  List<dynamic>? unitExpandModulesList;
  List<RealSourceInfoListOrderRealEstateAttachEstateUnitInfosUnitTagsList>?
      unitTagsList;
}

class RealSourceInfoListOrderRealEstateAttachEstateUnitInfosMedias
    with
        JsonConvert<
            RealSourceInfoListOrderRealEstateAttachEstateUnitInfosMedias> {
  String? type;
  String? url;
}

class RealSourceInfoListOrderRealEstateAttachEstateUnitInfosUnitTagsList
    with
        JsonConvert<
            RealSourceInfoListOrderRealEstateAttachEstateUnitInfosUnitTagsList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? relatedCode;
  String? type;
  String? tag;
}

class RealSourceInfoListOrderRealEstateAttachEstateTags
    with JsonConvert<RealSourceInfoListOrderRealEstateAttachEstateTags> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? relatedCode;
  String? type;
  String? tag;
}

class RealSourceInfoListFileJsonObj
    with JsonConvert<RealSourceInfoListFileJsonObj> {
  List<String>? illustration;
}
