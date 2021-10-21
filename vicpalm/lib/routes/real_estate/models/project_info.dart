import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///  项目详情
class ProjectInfo with JsonConvert<ProjectInfo> {
  String? originalEventCode;
  int? modifiedTime;
  dynamic? sharePlay;
  String? tagCode;
  int? num;
  String? memo;
  int? isTimeoutReaded;
  dynamic? isVideoPublish;
  int? isDraftReaded;
  String? allowPay;
  int? minReferencePrice;
  dynamic? trackUserInfo;
  dynamic? areaName;
  int? draft;
  int? createdTime;
  int? isFavorites;
  String? currentUserIsEventStoreVip;
  String? id;
  int? stock;
  String? allowCoupon;
  double? lat;
  String? fileJson;
  String? typeCodeName;
  double? lng;
  ProjectInfoOnshelf? onshelf;
  String? addressType;
  ProjectInfoMerchant? merchant;
  int? sort;
  int? version;
  dynamic? linkman;
  List<String>? tags;
  int? myVipIntegralValue;
  dynamic? areaCode;
  dynamic? estateEventInfo;
  dynamic? phone;
  String? typeCodeEnum;
  dynamic? provinceName;
  dynamic? productTypeCode;
  int? resPurchased;
  dynamic? newsInfo;
  int? status;
  String? storeCode;
  String? code;
  dynamic? distance;
  String? statusStr;
  dynamic? travelEventType;
  dynamic? cityCode;
  List<ProjectInfoOriginalEventProducts>? originalEventProducts;
  int? discountPrice;
  dynamic? description;
  dynamic? travelEventTypeName;
  int? hot;
  String? title;
  int? total;
  int? attendNum;
  String? favoritesUserId;
  dynamic? cityName;
  dynamic? street;
  String? isVipStore;
  int? startTime;
  ProjectInfoFileJsonObj? fileJsonObj;
  dynamic? orderEventActivityVO;
  ProjectInfoProduct? product;
  dynamic? address;
  int? createdUserId;
  String? addressTypeEnum;
  String? introduce;
  dynamic? provinceCode;
  dynamic? eventSales;
  String? tagName;
  List<dynamic>? categoryCodes;
  String? url;
  String? typeCode;
  String? productCode;
  dynamic? estateEventCodes;
  int? showStorePhone;
  dynamic? currentAuditEventSub;
  String? onshelfCode;
  String? showStorePhoneEnum;
  String? addressTypeName;
  int? endTime;
  double? discounPriceYuan;
}

class ProjectInfoOnshelf with JsonConvert<ProjectInfoOnshelf> {
  int? stockChanged;
  int? modifiedTime;
  String? code;
  String? statusStr;
  dynamic? description;
  int? eventType;
  int? priceChanged;
  String? url;
  String? productCode;
  List<ProjectInfoOnshelfOnshelfSkus>? onshelfSkus;
  String? name;
  int? createdTime;
  int? startTime;
  int? endTime;
  String? id;
  int? status;
  String? storeCode;
}

class ProjectInfoOnshelfOnshelfSkus
    with JsonConvert<ProjectInfoOnshelfOnshelfSkus> {
  int? stockChanged;
  int? modifiedTime;
  String? code;
  int? priceLastVer;
  int? priceChanged;
  dynamic? url;
  int? stockLastVer;
  String? productCode;
  String? onshelfCode;
  int? price;
  String? name;
  int? createdTime;
  String? id;
  String? priceYuan;
  String? properties;
  dynamic? newsInfo;
  int? status;
  String? storeCode;
}

class ProjectInfoMerchant with JsonConvert<ProjectInfoMerchant> {
  int? checkInET;
  int? modifiedTime;
  dynamic? reason;
  dynamic? merchantArea;
  String? tagCode;
  String? headimg;
  String? userPhone;
  int? channel;
  int? official;
  dynamic? channelType;
  int? hotRankProvince;
  int? trial;
  int? hotRankLocal;
  dynamic? reasonUrl;
  dynamic? isLive;
  dynamic? docs;
  dynamic? trialET;
  String? merchantCityId;
  String? intro;
  int? merchantTypeStatus;
  int? checkInFee;
  int? createdTime;
  int? isFavorites;
  String? id;
  int? trialDemotionMerchant;
  double? lat;
  double? lng;
  ProjectInfoMerchantMerchantCity? merchantCity;
  int? ultimate;
  dynamic? templates;
  String? natureName;
  String? userNickname;
  int? trialChannel;
  String? promoterId;
  dynamic? amapGeo;
  int? ultimateET;
  String? phone;
  dynamic? albumBg;
  dynamic? recordingUrl;
  String? name;
  String? incharge;
  String? shortName;
  String? vr;
  int? hiddenPhone;
  int? status;
  dynamic? template;
  String? code;
  double? distance;
  int? hidden;
  String? bg;
  List<String>? bgUrls;
  dynamic? openingTime;
  int? trialMerchant;
  int? trialUltimate;
  int? hot;
  int? lookEachOther;
  dynamic? userCode;
  bool? eventNews;
  int? cardNum;
  int? channelET;
  int? checkInST;
  String? tagNameBig;
  dynamic? favoritesUserId;
  int? tagRankProvince;
  String? statusName;
  int? tagRankCountry;
  int? certified;
  String? addr;
  String? merchantType;
  String? hiddenPhoneSrc;
  dynamic? promoterCT;
  String? liveDesc;
  int? nature;
  ProjectInfoMerchantMerchantProvince? merchantProvince;
  dynamic? merchantTypeAudit;
  int? trialDemotionChannel;
  String? tagName;
  String? userName;
  String? userId;
  int? hotRankCountry;
  String? tagCodeBig;
  String? userHeadimg;
  int? tagRankLocal;
  String? inchargePhone;
  int? offlinePayment;
  dynamic? merchantTypeAuditTime;
  String? checkInType;
}

class ProjectInfoMerchantMerchantCity
    with JsonConvert<ProjectInfoMerchantMerchantCity> {
  String? code;
  String? agentUserName;
  double? lng;
  dynamic? pcode;
  String? cityCode;
  int? sort;
  int? tid;
  String? pcodeStr;
  int? agentUserId;
  String? name;
  String? orderCode;
  String? id;
  double? lat;
}

class ProjectInfoMerchantMerchantProvince
    with JsonConvert<ProjectInfoMerchantMerchantProvince> {
  String? code;
  dynamic? agentUserName;
  double? lng;
  dynamic? pcode;
  dynamic? cityCode;
  int? sort;
  int? tid;
  String? pcodeStr;
  int? agentUserId;
  String? name;
  dynamic? orderCode;
  String? id;
  double? lat;
}

class ProjectInfoOriginalEventProducts
    with JsonConvert<ProjectInfoOriginalEventProducts> {
  String? originalEventCode;
  String? skuProperties;
  int? referencePrice;
  String? code;
  String? onshelfCode;
  int? discountPrice;
  String? id;
}

class ProjectInfoFileJsonObj with JsonConvert<ProjectInfoFileJsonObj> {
  List<String>? illustration;
}

class ProjectInfoProduct with JsonConvert<ProjectInfoProduct> {
  dynamic? expandModuleJson;
  int? modifiedTime;
  dynamic? orderLogisticsTemple;
  int? returnAble;
  dynamic? estateType;
  String? tagCode;
  int? estateSellingPriceType;
  dynamic? tagJson;
  int? autoFinishTime;
  dynamic? estatePrice;
  dynamic? projectType;
  dynamic? estateUnitDesc;
  int? isDraftReaded;
  dynamic? currentAuditProductSub;
  dynamic? logistictempCode;
  dynamic? createdUserName;
  dynamic? estateAddress;
  int? price;
  int? draft;
  int? createdTime;
  int? autoDrawback;
  String? id;
  int? stock;
  dynamic? estateEditAddr;
  String? fileJson;
  dynamic? estateLat;
  dynamic? estateProductInfo;
  bool? agented;
  dynamic? estateLng;
  ProjectInfoProductOrderRealEstateAttach? orderRealEstateAttach;
  String? returnAbleEnum;
  dynamic? extendInfo;
  dynamic? estateBuildingArea;
  dynamic? qualification;
  int? onshelfNum;
  dynamic? unit;
  String? sourceType;
  String? name;
  String? typeCodeEnum;
  int? isLockInrewardBonus;
  int? status;
  String? storeCode;
  String? code;
  dynamic? orderRealEstateTags;
  List<ProjectInfoProductSkus>? skus;
  dynamic? estateCode;
  int? hidden;
  dynamic? travelEventType;
  int? estateIsNegotiable;
  int? estateStatus;
  String? sourceTypeName;
  dynamic? description;
  int? isLockSku;
  dynamic? estateCity;
  dynamic? estateMerchantCode;
  int? autoAgent;
  dynamic? orderRealEstateSurroundingInfos;
  int? agentNum;
  dynamic? skuName;
  int? agentUnreaded;
  int? numPerUser;
  dynamic? unitInfoJson;
  dynamic? estateCoverImg;
  dynamic? propertyType;
  String? statusName;
  dynamic? orderRealEstateUnitInfos;
  int? startTime;
  dynamic? attach;
  int? delayHours;
  dynamic? estatePanoramicUrl;
  ProjectInfoProductFileJsonObj? fileJsonObj;
  String? autoAgentEnum;
  dynamic? orderRealEstateExpandModules;
  List<dynamic>? variables;
  int? createdUserId;
  dynamic? estateTitle;
  String? introduce;
  ProjectInfoProductStore? store;
  String? tagName;
  dynamic? categoryCodes;
  dynamic? surroundingInfoJson;
  String? url;
  String? typeCode;
  String? autoDrawbackEnum;
  dynamic? autoPushEventParam;
  dynamic? skuProperties;
  String? sourceTypeEnum;
  int? sellOut;
  int? endTime;
  double? priceYuan;
  int? houseEventCount;
  dynamic? estateProductCode;
}

class ProjectInfoProductOrderRealEstateAttach
    with JsonConvert<ProjectInfoProductOrderRealEstateAttach> {
  int? modifiedTime;
  String? code;
  List<ProjectInfoProductOrderRealEstateAttachEstateExpandModules>?
      estateExpandModules;
  String? coverImg;
  String? city;
  int? estateStatus;
  dynamic? projectType;
  String? buildingArea;
  String? title;
  String? type;
  String? price;
  dynamic? propertyType;
  int? createdTime;
  dynamic? panoramicUrl;
  String? id;
  String? lat;
  List<ProjectInfoProductOrderRealEstateAttachEstateTags>? estateTags;
  String? merchantCode;
  String? address;
  String? lng;
  List<ProjectInfoProductOrderRealEstateAttachEstateSurroundingInfos>?
      estateSurroundingInfos;
  int? sellingPriceType;
  String? editAddr;
  dynamic? qualification;
  String? productCode;
  String? unitDesc;
  int? isNegotiable;
  List<ProjectInfoProductOrderRealEstateAttachEstateUnitInfos>? estateUnitInfos;
}

class ProjectInfoProductOrderRealEstateAttachEstateExpandModules
    with
        JsonConvert<
            ProjectInfoProductOrderRealEstateAttachEstateExpandModules> {
  List<ProjectInfoProductOrderRealEstateAttachEstateExpandModulesEntry>? entry;
  int? modifiedTime;
  String? relatedCode;
  dynamic? contentJson;
  int? createdTime;
  String? id;
  String? title;
  String? type;
}

class ProjectInfoProductOrderRealEstateAttachEstateExpandModulesEntry
    with
        JsonConvert<
            ProjectInfoProductOrderRealEstateAttachEstateExpandModulesEntry> {
  String? details;
  String? title;
}

class ProjectInfoProductOrderRealEstateAttachEstateTags
    with JsonConvert<ProjectInfoProductOrderRealEstateAttachEstateTags> {
  int? modifiedTime;
  String? relatedCode;
  int? createdTime;
  String? id;
  String? tag;
  String? type;
}

class ProjectInfoProductOrderRealEstateAttachEstateSurroundingInfos
    with
        JsonConvert<
            ProjectInfoProductOrderRealEstateAttachEstateSurroundingInfos> {
  int? modifiedTime;
  String? estateCode;
  dynamic? lng;
  int? createdTime;
  dynamic? description;
  String? id;
  dynamic? tag;
  String? title;
  dynamic? type;
  dynamic? lat;
}

class ProjectInfoProductOrderRealEstateAttachEstateUnitInfos
    with JsonConvert<ProjectInfoProductOrderRealEstateAttachEstateUnitInfos> {
  int? modifiedTime;
  String? code;
  String? coverImg;
  String? estateCode;
  String? buildingArea;
  List<ProjectInfoProductOrderRealEstateAttachEstateUnitInfosUnitTagsList>?
      unitTagsList;
  String? title;
  String? unitType;
  String? usageArea;
  String? unitStructure;
  String? price;
  String? downPaymentRatio;
  String? property;
  int? createdTime;
  String? panoramicUrl;
  String? id;
  String? floorHeight;
  String? sellingPriceType;
  String? availableArea;
  dynamic? unitModules;
  List<dynamic>? unitExpandModulesList;
  List<ProjectInfoProductOrderRealEstateAttachEstateUnitInfosMedias>? medias;
  dynamic? unitTags;
  String? unitDistribution;
  int? isNegotiable;
  dynamic? mediaJson;
}

class ProjectInfoProductOrderRealEstateAttachEstateUnitInfosUnitTagsList
    with
        JsonConvert<
            ProjectInfoProductOrderRealEstateAttachEstateUnitInfosUnitTagsList> {
  int? modifiedTime;
  String? relatedCode;
  int? createdTime;
  String? id;
  String? tag;
  String? type;
}

class ProjectInfoProductOrderRealEstateAttachEstateUnitInfosMedias
    with
        JsonConvert<
            ProjectInfoProductOrderRealEstateAttachEstateUnitInfosMedias> {
  String? type;
  String? url;
}

class ProjectInfoProductSkus with JsonConvert<ProjectInfoProductSkus> {
  int? modifiedTime;
  String? code;
  String? damagePriceYuan;
  int? price;
  int? createdTime;
  dynamic? model;
  String? id;
  int? stock;
  String? suggestedPriceYuan;
  dynamic? otherJson;
  dynamic? productSpecs;
  int? causePartnerBonus;
  int? weight;
  int? damagePrice;
  String? url;
  int? suggestedPrice;
  dynamic? newsId;
  dynamic? unit;
  String? productCode;
  dynamic? material;
  int? sharePartnerBonus;
  String? name;
  String? priceYuan;
  int? retailPrice;
  String? properties;
  dynamic? newsInfo;
  int? status;
  dynamic? storeCode;
}

class ProjectInfoProductFileJsonObj
    with JsonConvert<ProjectInfoProductFileJsonObj> {
  List<String>? illustration;
}

class ProjectInfoProductStore with JsonConvert<ProjectInfoProductStore> {
  int? checkInET;
  int? modifiedTime;
  dynamic? reason;
  dynamic? merchantArea;
  String? tagCode;
  String? headimg;
  String? userPhone;
  int? channel;
  int? official;
  dynamic? channelType;
  int? hotRankProvince;
  int? trial;
  int? hotRankLocal;
  dynamic? reasonUrl;
  dynamic? isLive;
  dynamic? docs;
  dynamic? trialET;
  String? merchantCityId;
  String? intro;
  int? merchantTypeStatus;
  int? checkInFee;
  int? createdTime;
  int? isFavorites;
  String? id;
  int? trialDemotionMerchant;
  double? lat;
  double? lng;
  ProjectInfoProductStoreMerchantCity? merchantCity;
  int? ultimate;
  dynamic? templates;
  String? natureName;
  String? userNickname;
  int? trialChannel;
  String? promoterId;
  dynamic? amapGeo;
  int? ultimateET;
  String? phone;
  dynamic? albumBg;
  dynamic? recordingUrl;
  String? name;
  String? incharge;
  String? shortName;
  String? vr;
  int? hiddenPhone;
  int? status;
  dynamic? template;
  String? code;
  double? distance;
  int? hidden;
  String? bg;
  List<String>? bgUrls;
  dynamic? openingTime;
  int? trialMerchant;
  int? trialUltimate;
  int? hot;
  int? lookEachOther;
  dynamic? userCode;
  bool? eventNews;
  int? cardNum;
  int? channelET;
  int? checkInST;
  String? tagNameBig;
  dynamic? favoritesUserId;
  int? tagRankProvince;
  String? statusName;
  int? tagRankCountry;
  int? certified;
  String? addr;
  String? merchantType;
  String? hiddenPhoneSrc;
  dynamic? promoterCT;
  String? liveDesc;
  int? nature;
  ProjectInfoProductStoreMerchantProvince? merchantProvince;
  dynamic? merchantTypeAudit;
  int? trialDemotionChannel;
  String? tagName;
  String? userName;
  String? userId;
  int? hotRankCountry;
  String? tagCodeBig;
  String? userHeadimg;
  int? tagRankLocal;
  String? inchargePhone;
  int? offlinePayment;
  dynamic? merchantTypeAuditTime;
  String? checkInType;
}

class ProjectInfoProductStoreMerchantCity
    with JsonConvert<ProjectInfoProductStoreMerchantCity> {
  String? code;
  String? agentUserName;
  double? lng;
  dynamic? pcode;
  String? cityCode;
  int? sort;
  int? tid;
  String? pcodeStr;
  int? agentUserId;
  String? name;
  String? orderCode;
  String? id;
  double? lat;
}

class ProjectInfoProductStoreMerchantProvince
    with JsonConvert<ProjectInfoProductStoreMerchantProvince> {
  String? code;
  dynamic? agentUserName;
  double? lng;
  dynamic? pcode;
  dynamic? cityCode;
  int? sort;
  int? tid;
  String? pcodeStr;
  int? agentUserId;
  String? name;
  dynamic? orderCode;
  String? id;
  double? lat;
}
