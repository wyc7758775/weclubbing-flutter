import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///货源广场返回数据
class GoodsSourceSquareData with JsonConvert<GoodsSourceSquareData> {
  // late dynamic orderKey;
  // late dynamic orderSort;
  ///
  late String condition;
  // late dynamic filterKey;
  // late dynamic filter;
  // late dynamic extend;
  ///行数
  late int count;

  ///货源数据
  @JSONField(name: "list")
  late List<GoodsSourceSquareRepositoryDataList> xList;

  ///分页
  late int index;

  ///分页
  late int limit;

  ///分页
  late int page;

  ///跳转使能
  late bool jumpEnable;

  ///跳转禁用
  late bool jumpDisable;

  ///首先禁用
  late bool firstDisable;

  ///上一页 禁用
  late bool prevDisable;

  ///下一页 禁用
  late bool nextDisable;

  ///最后禁用
  late bool lastDisable;
  // late dynamic searchValue;
}

///单个货源实体
class GoodsSourceSquareRepositoryDataList
    with JsonConvert<GoodsSourceSquareRepositoryDataList> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String storeCode;
  late GoodsSourceSquareRepositoryDataListStore store;
  late String name;
  late String description;
  late String url;
  late String fileJson;
  late int price;
  late String unit;
  late int stock;
  late int numPerUser;
  late String typeCode;
  late int autoFinishTime;
  late int returnAble;
  late int autoDrawback;
  // late dynamic skuProperties;
  // late dynamic skuName;
  late int delayHours;
  late List<GoodsSourceSquareRepositoryDataListSkus> skus;
  late int startTime;
  late int endTime;
  late String sourceType;
  late int hidden;
  late int draft;
  late int isDraftReaded;
  // late List<dynamic> variables;
  late String tagCode;
  late String tagName;
  late int autoAgent;
  late int agentNum;
  late int onshelfNum;
  late bool agented;
  // late dynamic currentAuditProductSub;
  late String logistictempCode;
  late GoodsSourceSquareRepositoryDataListOrderLogisticsTemple
      orderLogisticsTemple;
  late int agentUnreaded;
  late List<GoodsSourceSquareRepositoryDataListCategoryCodes> categoryCodes;
  late String introduce;
  late int isLockSku;
  late int isLockInrewardBonus;
  late int createdUserId;
  late String createdUserName;
  late int sellOut;
  late dynamic travelEventType;
  late int houseEventCount;
  late dynamic estateProductInfo;
  late dynamic productCode;
  late int retailPrice;
  late int sharePartnerBonus;
  late int causePartnerBonus;
  late String formsJson;
  late List<GoodsSourceSquareRepositoryDataListHomeFurnishingSkus>
      homeFurnishingSkus;
  late int isCOD;
  late String returnAbleEnum;
  late String autoDrawbackEnum;
  late String autoAgentEnum;
  late String statusName;
  late String typeCodeEnum;
  late String sourceTypeEnum;
  late String sourceTypeName;
  late int priceYuan;
  late GoodsSourceSquareRepositoryDataListFileJsonObj fileJsonObj;
  late GoodsSourceSquareRepositoryDataListOrderRealEstateAttach
      orderRealEstateAttach;
  // late dynamic estateCode;
  // late dynamic estateProductCode;
  // late dynamic estateMerchantCode;
  // late dynamic estateTitle;
  late int estateStatus;
  late int estateSellingPriceType;
  // late dynamic estatePrice;
  late int estateIsNegotiable;
  // late dynamic estateBuildingArea;
  // late dynamic estatePanoramicUrl;
  // late dynamic estateEditAddr;
  // late dynamic estateCity;
  // late dynamic estateAddress;
  // late dynamic estateLng;
  // late dynamic estateLat;
  // late dynamic estateCoverImg;
  // late dynamic estateType;
  // late dynamic estateUnitDesc;
  // late dynamic projectType;
  // late dynamic propertyType;
  // late dynamic qualification;
  // late dynamic orderRealEstateExpandModules;
  // late dynamic orderRealEstateSurroundingInfos;
  // late dynamic orderRealEstateUnitInfos;
  // late dynamic orderRealEstateTags;
  // late dynamic expandModuleJson;
  // late dynamic surroundingInfoJson;
  // late dynamic unitInfoJson;
  // late dynamic tagJson;
  // late dynamic sourceAgentList;
  // late dynamic attachSpec;
  late List<GoodsSourceSquareRepositoryDataListAttachSpecList> attachSpecList;
}

class GoodsSourceSquareRepositoryDataListStore
    with JsonConvert<GoodsSourceSquareRepositoryDataListStore> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String userId;
  late String checkInType;
  late int checkInFee;
  late int checkInST;
  late int checkInET;
  // late dynamic channelType;
  // late dynamic reason;
  // late dynamic reasonUrl;
  late String merchantType;
  // late dynamic merchantTypeAudit;
  // late dynamic merchantTypeAuditTime;
  late String promoterId;
  // late dynamic promoterCT;
  late GoodsSourceSquareRepositoryDataListStoreMerchantCity merchantCity;
  // late dynamic merchantProvince;
  // late dynamic merchantArea;
  late String merchantCityId;
  late String name;
  late String shortName;
  late String phone;
  late int hiddenPhone;
  late String addr;
  late String bg;
  late List<String> bgUrls;
  // late dynamic openingTime;
  late double lng;
  late double lat;
  // late dynamic intro;
  late String userName;
  late String userNickname;
  late String userPhone;
  late int hot;
  late String userHeadimg;
  late int hotRankLocal;
  late int hotRankProvince;
  late int hotRankCountry;
  late String tagCode;
  late String tagName;
  late String tagNameBig;
  late int tagRankLocal;
  late int tagRankProvince;
  late int tagRankCountry;
  late int hidden;
  late int distance;
  late String tagCodeBig;
  late int lookEachOther;
  late int isFavorites;
  // late dynamic favoritesUserId;
  late int nature;
  late String incharge;
  late String inchargePhone;
  late String headimg;
  // late dynamic docs;
  // late dynamic albumBg;
  late int certified;
  // late dynamic template;
  // late dynamic templates;
  late int offlinePayment;
  late int trial;
  // late dynamic trialET;
  late int trialMerchant;
  late int trialChannel;
  late int trialUltimate;
  late int trialDemotionMerchant;
  late int trialDemotionChannel;
  // late dynamic isLive;
  // late dynamic recordingUrl;
  late int cardNum;
  // late dynamic amapGeo;
  late bool eventNews;
  // late dynamic vr;
  late String statusName;
  late String natureName;
  late String hiddenPhoneSrc;
  late int official;
  late int ultimate;
  late int merchantTypeStatus;
  late int channelET;
  late int ultimateET;
  late int channel;
}

class GoodsSourceSquareRepositoryDataListStoreMerchantCity
    with JsonConvert<GoodsSourceSquareRepositoryDataListStoreMerchantCity> {
  late String id;
  late String code;
  // late dynamic pcode;
  late String name;
  late String cityCode;
  late int agentUserId;
  late String agentUserName;
  late int sort;
  late double lng;
  late double lat;
  late int tid;
  late String orderCode;
  late String pcodeStr;
}

class GoodsSourceSquareRepositoryDataListSkus
    with JsonConvert<GoodsSourceSquareRepositoryDataListSkus> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String productCode;
  late String name;
  late int price;
  late int suggestedPrice;
  late int damagePrice;
  late int stock;
  late String url;
  late String properties;
  // late dynamic productSpecs;
  late int weight;
  // late dynamic newsInfo;
  // late dynamic storeCode;
  // late dynamic newsId;
  late int sharePartnerBonus;
  late int causePartnerBonus;
  // late dynamic retailPrice;
  late String suggestedPriceYuan;
  late String damagePriceYuan;
  late String priceYuan;
}

class GoodsSourceSquareRepositoryDataListOrderLogisticsTemple
    with JsonConvert<GoodsSourceSquareRepositoryDataListOrderLogisticsTemple> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String name;
  late String storeCode;
  late String sourceAddress;
  late String sourceProvinceCode;
  late String sourceCityCode;
  late String sourceAreaCode;
  late String sourceProvinceName;
  late String sourceCityName;
  late String sourceAreaName;
  late String sourceAllAddress;
  late String createdUserId;
  late String createdUserName;
  // late dynamic modifiedUserId;
  // late dynamic modifiedUserName;
  // late dynamic productCode;
  late int chargeType;
  // late dynamic freeShippAreaList;
  // late dynamic payAreaList;
  // late dynamic notlogisticAreaList;
  // late dynamic chargerDetailList;
  late int isAllFreeShipp;
}

class GoodsSourceSquareRepositoryDataListCategoryCodes
    with JsonConvert<GoodsSourceSquareRepositoryDataListCategoryCodes> {
  late String name;
  late String typeCode;
}

class GoodsSourceSquareRepositoryDataListHomeFurnishingSkus
    with JsonConvert<GoodsSourceSquareRepositoryDataListHomeFurnishingSkus> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String productCode;
  late String name;
  late int price;
  late int suggestedPrice;
  late int damagePrice;
  late int stock;
  late String url;
  late String properties;
  // late dynamic productSpecs;
  late int weight;
  // late dynamic newsInfo;
  // late dynamic storeCode;
  // late dynamic newsId;
  late int sharePartnerBonus;
  late int causePartnerBonus;
  late int retailPrice;
  late String suggestedPriceYuan;
  late String damagePriceYuan;
  late String priceYuan;
}

class GoodsSourceSquareRepositoryDataListFileJsonObj
    with JsonConvert<GoodsSourceSquareRepositoryDataListFileJsonObj> {
  late List<String> illustration;
  late List<String> longPicture;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttach
    with JsonConvert<GoodsSourceSquareRepositoryDataListOrderRealEstateAttach> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late String code;
  late String productCode;
  late String merchantCode;
  late String title;
  late int estateStatus;
  late int sellingPriceType;
  late String price;
  late int isNegotiable;
  late String buildingArea;
  // late dynamic panoramicUrl;
  late String editAddr;
  late String city;
  late String address;
  late String lng;
  late String lat;
  // late dynamic coverImg;
  late String type;
  late String unitDesc;
  // late dynamic projectType;
  // late dynamic propertyType;
  // late dynamic qualification;
  late List<
          GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModules>
      estateExpandModules;
  late List<
          GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfos>
      estateSurroundingInfos;
  late List<
          GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfos>
      estateUnitInfos;
  late List<GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTags>
      estateTags;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModules
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModules> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late String relatedCode;
  late String title;
  late String type;
  // late dynamic contentJson;
  late List<
          GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntry>
      entry;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntry
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateExpandModulesEntry> {
  late String title;
  late String details;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfos
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateSurroundingInfos> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late String estateCode;
  late String title;
  late dynamic tag;
  late dynamic type;
  late dynamic description;
  late dynamic lng;
  late dynamic lat;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfos
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfos> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late String code;
  late String estateCode;
  late String title;
  late String sellingPriceType;
  late String price;
  late int isNegotiable;
  late String unitStructure;
  late String usageArea;
  late String panoramicUrl;
  late dynamic mediaJson;
  late List<
          GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMedias>
      medias;
  late String buildingArea;
  late String availableArea;
  late String unitType;
  late String floorHeight;
  late String unitDistribution;
  late String downPaymentRatio;
  late String property;
  late String coverImg;
  // late dynamic unitTags;
  // late dynamic unitModules;
  // late List<dynamic> unitExpandModulesList;
  late List<
          GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsList>
      unitTagsList;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMedias
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosMedias> {
  late String type;
  late String url;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsList
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateUnitInfosUnitTagsList> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late String relatedCode;
  late String type;
  late String tag;
}

class GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTags
    with
        JsonConvert<
            GoodsSourceSquareRepositoryDataListOrderRealEstateAttachEstateTags> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late String relatedCode;
  late String type;
  late String tag;
}

class GoodsSourceSquareRepositoryDataListAttachSpecList
    with JsonConvert<GoodsSourceSquareRepositoryDataListAttachSpecList> {
  late String text;
  late List<String> values;
}
