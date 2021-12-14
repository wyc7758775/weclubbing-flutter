import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///货源广场返回数据
class GoodsSourceSquareData with JsonConvert<GoodsSourceSquareData> {
  // dynamic orderKey;
  // dynamic orderSort;
  ///
  String? condition;
  // dynamic filterKey;
  // dynamic filter;
  // dynamic extend;
  ///行数
  int? count;

  ///货源数据
  @JSONField(name: "list")
  List<GoodsSourceSquareRepositoryDataList>? xList;

  ///分页
  int? index;

  ///分页
  int? limit;

  ///分页
  int? page;

  ///跳转使能
  bool? jumpEnable;

  ///跳转禁用
  bool? jumpDisable;

  ///首先禁用
  bool? firstDisable;

  ///上一页 禁用
  bool? prevDisable;

  ///下一页 禁用
  bool? nextDisable;

  ///最后禁用
  bool? lastDisable;
  // dynamic searchValue;
}

///单个货源实体
class GoodsSourceSquareRepositoryDataList
    with JsonConvert<GoodsSourceSquareRepositoryDataList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? storeCode;
  GoodsSourceSquareRepositoryDataListStore? store;
  String? name;
  String? description;
  String? url;
  String? fileJson;
  int? price;
  String? unit;
  int? stock;
  int? numPerUser;
  String? typeCode;
  int? autoFinishTime;
  int? returnAble;
  int? autoDrawback;
  // dynamic skuProperties;
  // dynamic skuName;
  int? delayHours;
  List<GoodsSourceSquareRepositoryDataListSkus>? skus;
  int? startTime;
  int? endTime;
  String? sourceType;
  int? hidden;
  int? draft;
  int? isDraftReaded;
  // List<dynamic> variables;
  String? tagCode;
  String? tagName;
  int? autoAgent;
  int? agentNum;
  int? onshelfNum;
  bool? agented;
  // dynamic currentAuditProductSub;
  String? logistictempCode;
  GoodsSourceSquareRepositoryDataListOrderLogisticsTemple? orderLogisticsTemple;
  int? agentUnreaded;
  List<GoodsSourceSquareRepositoryDataListCategoryCodes>? categoryCodes;
  String? introduce;
  int? isLockSku;
  int? isLockInrewardBonus;
  int? createdUserId;
  String? createdUserName;
  int? sellOut;
  // dynamic travelEventType;
  int? houseEventCount;
  // dynamic estateProductInfo;
  String? productCode;
  int? retailPrice;
  int? sharePartnerBonus;
  int? causePartnerBonus;
  String? formsJson;
  List<GoodsSourceSquareRepositoryDataListHomeFurnishingSkus>?
      homeFurnishingSkus;
  int? isCOD;
  String? returnAbleEnum;
  String? autoDrawbackEnum;
  String? autoAgentEnum;
  String? statusName;
  String? typeCodeEnum;
  String? sourceTypeEnum;
  String? sourceTypeName;
  int? priceYuan;
  GoodsSourceSquareRepositoryDataListFileJsonObj? fileJsonObj;
  GoodsSourceSquareRepositoryDataListOrderRealEstateAttach?
      orderRealEstateAttach;
  // dynamic estateCode;
  // dynamic estateProductCode;
  // dynamic estateMerchantCode;
  // dynamic estateTitle;
  int? estateStatus;
  int? estateSellingPriceType;
  // dynamic estatePrice;
  int? estateIsNegotiable;
  // dynamic estateBuildingArea;
  // dynamic estatePanoramicUrl;
  // dynamic estateEditAddr;
  // dynamic estateCity;
  // dynamic estateAddress;
  // dynamic estateLng;
  // dynamic estateLat;
  // dynamic estateCoverImg;
  // dynamic estateType;
  // dynamic estateUnitDesc;
  // dynamic projectType;
  // dynamic propertyType;
  // dynamic qualification;
  // dynamic orderRealEstateExpandModules;
  // dynamic orderRealEstateSurroundingInfos;
  // dynamic orderRealEstateUnitInfos;
  // dynamic orderRealEstateTags;
  // dynamic expandModuleJson;
  // dynamic surroundingInfoJson;
  // dynamic unitInfoJson;
  // dynamic tagJson;
  // dynamic sourceAgentList;
  // dynamic attachSpec;
  List<GoodsSourceSquareRepositoryDataListAttachSpecList>? attachSpecList;
}

class GoodsSourceSquareRepositoryDataListStore
    with JsonConvert<GoodsSourceSquareRepositoryDataListStore> {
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
  // dynamic channelType;
  // dynamic reason;
  // dynamic reasonUrl;
  String? merchantType;
  // dynamic merchantTypeAudit;
  // dynamic merchantTypeAuditTime;
  String? promoterId;
  // dynamic promoterCT;
  GoodsSourceSquareRepositoryDataListStoreMerchantCity? merchantCity;
  // dynamic merchantProvince;
  // dynamic merchantArea;
  String? merchantCityId;
  String? name;
  String? shortName;
  String? phone;
  int? hiddenPhone;
  String? addr;
  String? bg;
  List<String>? bgUrls;
  // dynamic openingTime;
  double? lng;
  double? lat;
  // dynamic intro;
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
  int? distance;
  String? tagCodeBig;
  int? lookEachOther;
  int? isFavorites;
  // dynamic favoritesUserId;
  int? nature;
  String? incharge;
  String? inchargePhone;
  String? headimg;
  // dynamic docs;
  // dynamic albumBg;
  int? certified;
  // dynamic template;
  // dynamic templates;
  int? offlinePayment;
  int? trial;
  // dynamic trialET;
  int? trialMerchant;
  int? trialChannel;
  int? trialUltimate;
  int? trialDemotionMerchant;
  int? trialDemotionChannel;
  // dynamic isLive;
  // dynamic recordingUrl;
  int? cardNum;
  // dynamic amapGeo;
  bool? eventNews;
  // dynamic vr;
  String? statusName;
  String? natureName;
  String? hiddenPhoneSrc;
  int? official;
  int? ultimate;
  int? merchantTypeStatus;
  int? channelET;
  int? ultimateET;
  int? channel;
}

class GoodsSourceSquareRepositoryDataListStoreMerchantCity
    with JsonConvert<GoodsSourceSquareRepositoryDataListStoreMerchantCity> {
  String? id;
  String? code;
  // dynamic pcode;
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

class GoodsSourceSquareRepositoryDataListSkus
    with JsonConvert<GoodsSourceSquareRepositoryDataListSkus> {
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
  // dynamic productSpecs;
  int? weight;
  // dynamic newsInfo;
  // dynamic storeCode;
  // dynamic newsId;
  int? sharePartnerBonus;
  int? causePartnerBonus;
  // dynamic retailPrice;
  String? suggestedPriceYuan;
  String? damagePriceYuan;
  String? priceYuan;
}

class GoodsSourceSquareRepositoryDataListOrderLogisticsTemple
    with JsonConvert<GoodsSourceSquareRepositoryDataListOrderLogisticsTemple> {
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
  // dynamic modifiedUserId;
  // dynamic modifiedUserName;
  // dynamic productCode;
  int? chargeType;
  // dynamic freeShippAreaList;
  // dynamic payAreaList;
  // dynamic notlogisticAreaList;
  // dynamic chargerDetailList;
  int? isAllFreeShipp;
}

class GoodsSourceSquareRepositoryDataListCategoryCodes
    with JsonConvert<GoodsSourceSquareRepositoryDataListCategoryCodes> {
  String? name;
  String? typeCode;
}

class GoodsSourceSquareRepositoryDataListHomeFurnishingSkus
    with JsonConvert<GoodsSourceSquareRepositoryDataListHomeFurnishingSkus> {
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
  // dynamic productSpecs;
  int? weight;
  // dynamic newsInfo;
  // dynamic storeCode;
  // dynamic newsId;
  int? sharePartnerBonus;
  int? causePartnerBonus;
  int? retailPrice;
  String? suggestedPriceYuan;
  String? damagePriceYuan;
  String? priceYuan;
}

class GoodsSourceSquareRepositoryDataListFileJsonObj
    with JsonConvert<GoodsSourceSquareRepositoryDataListFileJsonObj> {
  List<String>? illustration;
  List<String>? longPicture;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttach
    with JsonConvert<GoodsSourceSquareRepositoryDataListOrderRealEstateAttach> {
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
  // dynamic panoramicUrl;
  String? editAddr;
  String? city;
  String? address;
  String? lng;
  String? lat;
  // dynamic coverImg;
  String? type;
  String? unitDesc;
  // dynamic projectType;
  // dynamic propertyType;
  // dynamic qualification;
  List<GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModules>?
      estateExpandModules;
  List<GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfos>?
      estateSurroundingInfos;
  List<GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfos>?
      estateUnitInfos;
  List<GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTags>?
      estateTags;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModules
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModules> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? relatedCode;
  String? title;
  String? type;
  // dynamic contentJson;
  List<GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntry>?
      entry;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntry
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntry> {
  String? title;
  String? details;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfos
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfos> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? estateCode;
  String? title;
  dynamic tag;
  dynamic type;
  dynamic description;
  dynamic lng;
  dynamic lat;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfos
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfos> {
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
  dynamic mediaJson;
  List<GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMedias>?
      medias;
  String? buildingArea;
  String? availableArea;
  String? unitType;
  String? floorHeight;
  String? unitDistribution;
  String? downPaymentRatio;
  String? property;
  String? coverImg;
  // dynamic unitTags;
  // dynamic unitModules;
  // List<dynamic> unitExpandModulesList;
  List<GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsList>?
      unitTagsList;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMedias
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMedias> {
  String? type;
  String? url;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsList
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? relatedCode;
  String? type;
  String? tag;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTags
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTags> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? relatedCode;
  String? type;
  String? tag;
}

class GoodsSourceSquareRepositoryDataListAttachSpecList
    with JsonConvert<GoodsSourceSquareRepositoryDataListAttachSpecList> {
  String? text;
  List<String>? values;
}
