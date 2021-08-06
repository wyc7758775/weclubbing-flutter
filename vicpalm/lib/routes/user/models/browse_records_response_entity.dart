import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';

///浏览记录接口返回
class BrowseRecordsResponseEntity
    with JsonConvert<BrowseRecordsResponseEntity> {
  // late dynamic orderKey;
  // late dynamic orderSort;
  late String condition;
  // late dynamic filterKey;
  // late dynamic filter;
  // late dynamic extend;
  late int count;
  @JSONField(name: "list")
  // late List<GetProductListResponseDataList> xList;
  late List<BrowseRecordsResponseList> xList;
  late int index;
  late int limit;
  late int page;
  late bool jumpDisable;
  late bool firstDisable;
  late bool prevDisable;
  late bool nextDisable;
  late bool lastDisable;
  late bool jumpEnable;
  // late dynamic searchValue;
}

///浏览记录实体类
class BrowseRecordsResponseList with JsonConvert<BrowseRecordsResponseList> {
  late String id;
  late int createdTime;
  // late dynamic modifiedTime;
  late int status;
  late String code;
  // late dynamic sortUrl;
  // late dynamic httpUrl;
  late String title;
  late String catalog;
  late String catalogName;
  late String userId;
  late String userName;
  // late dynamic storeCode;
  // late dynamic productCode;
  late String eventCode;
  late int recordType;
  late GetGoodsInfoResponseData orderEvent;
  // late BrowseRecordsResponseListOrderEvent orderEvent;
//   late dynamic bizUserMerchantNews;
//   late dynamic newsId;
//   late dynamic industry;
//   late dynamic user;
}

class BrowseRecordsResponseListOrderEvent
    with JsonConvert<BrowseRecordsResponseListOrderEvent> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  // late dynamic travelEventType;
  // late dynamic travelEventTypeName;
  late String storeCode;
  late BrowseRecordsResponseListOrderEventMerchant merchant;
  late String typeCode;
  late String tagCode;
  late String tagName;
  late String title;
  late String description;
  late String address;
  late double lng;
  late double lat;
  late String url;
  late String fileJson;
  late int num;
  late int stock;
  late int startTime;
  late int endTime;
  late int attendNum;
  late int showStorePhone;
  // late dynamic phone;
  // late dynamic linkman;
  late int isFavorites;
  // late dynamic favoritesUserId;
  // late dynamic currentAuditEventSub;
  // late dynamic provinceName;
  // late dynamic provinceCode;
  // late dynamic cityName;
  // late dynamic cityCode;
  // late dynamic areaName;
  // late dynamic areaCode;
  // late dynamic street;
  late int isTimeoutReaded;
  late String memo;
  // late dynamic categoryCodes;
  late int draft;
  late int isDraftReaded;
  late String introduce;
  late int sort;
  late int version;
  late int createdUserId;
  // late dynamic eventSales;
  late String productCode;
  // late dynamic productTypeCode;
  // late dynamic newsInfo;
  // late dynamic estateEventCodes;
  late int hot;
  // late dynamic distance;
  late BrowseRecordsResponseListOrderEventProduct product;
  late String onshelfCode;
  late BrowseRecordsResponseListOrderEventOnshelf onshelf;
  late String addressType;
  // late dynamic estateEventInfo;
  late String originalEventCode;
  late int total;
  late List<BrowseRecordsResponseListOrderEventOriginalEventProducts>
      originalEventProducts;
  late int discountPrice;
  late int discounPriceYuan;
  late List<String> tags;
  late String addressTypeEnum;
  late String addressTypeName;
  late String typeCodeName;
  late String typeCodeEnum;
  late String showStorePhoneEnum;
  late String statusStr;
  late BrowseRecordsResponseListOrderEventFileJsonObj fileJsonObj;
}

class BrowseRecordsResponseListOrderEventMerchant
    with JsonConvert<BrowseRecordsResponseListOrderEventMerchant> {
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
  late int promoterCT;
  late BrowseRecordsResponseListOrderEventMerchantMerchantCity merchantCity;
  late BrowseRecordsResponseListOrderEventMerchantMerchantProvince
      merchantProvince;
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
  late String intro;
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

class BrowseRecordsResponseListOrderEventMerchantMerchantCity
    with JsonConvert<BrowseRecordsResponseListOrderEventMerchantMerchantCity> {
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

class BrowseRecordsResponseListOrderEventMerchantMerchantProvince
    with
        JsonConvert<
            BrowseRecordsResponseListOrderEventMerchantMerchantProvince> {
  late String id;
  late String code;
  // late dynamic pcode;
  late String name;
  // late dynamic cityCode;
  late int agentUserId;
  // late dynamic agentUserName;
  late int sort;
  late int lng;
  late int lat;
  late int tid;
  // late dynamic orderCode;
  late String pcodeStr;
}

class BrowseRecordsResponseListOrderEventProduct
    with JsonConvert<BrowseRecordsResponseListOrderEventProduct> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String storeCode;
  late BrowseRecordsResponseListOrderEventProductStore store;
  late String name;
  late String description;
  late String url;
  late String fileJson;
  late int price;
  // late dynamic unit;
  late int stock;
  late int numPerUser;
  late String typeCode;
  late int autoFinishTime;
  late int returnAble;
  late int autoDrawback;
  // late dynamic skuProperties;
  // late dynamic skuName;
  late int delayHours;
  late List<BrowseRecordsResponseListOrderEventProductSkus> skus;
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
  // late dynamic logistictempCode;
  // late dynamic orderLogisticsTemple;
  late int agentUnreaded;
  // late dynamic categoryCodes;
  late String introduce;
  late int isLockSku;
  late int isLockInrewardBonus;
  late int createdUserId;
  // late dynamic createdUserName;
  late int sellOut;
  // late dynamic travelEventType;
  late int houseEventCount;
  // late dynamic estateProductInfo;
  // late dynamic sourceAgentList;
  // late dynamic attachSpec;
  // late dynamic attachSpecList;
  late String sourceTypeEnum;
  late String returnAbleEnum;
  late String autoDrawbackEnum;
  late String autoAgentEnum;
  late String statusName;
  late String typeCodeEnum;
  late String sourceTypeName;
  late BrowseRecordsResponseListOrderEventProductFileJsonObj fileJsonObj;
  late int priceYuan;
}

class BrowseRecordsResponseListOrderEventProductStore
    with JsonConvert<BrowseRecordsResponseListOrderEventProductStore> {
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
  late BrowseRecordsResponseListOrderEventProductStoreMerchantCity merchantCity;
  late BrowseRecordsResponseListOrderEventProductStoreMerchantProvince
      merchantProvince;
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

class BrowseRecordsResponseListOrderEventProductStoreMerchantCity
    with
        JsonConvert<
            BrowseRecordsResponseListOrderEventProductStoreMerchantCity> {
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

class BrowseRecordsResponseListOrderEventProductStoreMerchantProvince
    with
        JsonConvert<
            BrowseRecordsResponseListOrderEventProductStoreMerchantProvince> {
  late String id;
  late String code;
  // late dynamic pcode;
  late String name;
  // late dynamic cityCode;
  late int agentUserId;
  // late dynamic agentUserName;
  late int sort;
  late int lng;
  late int lat;
  late int tid;
  // late dynamic orderCode;
  late String pcodeStr;
}

class BrowseRecordsResponseListOrderEventProductSkus
    with JsonConvert<BrowseRecordsResponseListOrderEventProductSkus> {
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
  late String damagePriceYuan;
  late String suggestedPriceYuan;
  late String priceYuan;
}

class BrowseRecordsResponseListOrderEventProductFileJsonObj
    with JsonConvert<BrowseRecordsResponseListOrderEventProductFileJsonObj> {
  late List<String> illustration;
  late List<String> longPicture;
}

class BrowseRecordsResponseListOrderEventOnshelf
    with JsonConvert<BrowseRecordsResponseListOrderEventOnshelf> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String storeCode;
  late String productCode;
  late String name;
  late String description;
  late String url;
  late int startTime;
  late int endTime;
  late List<BrowseRecordsResponseListOrderEventOnshelfOnshelfSkus> onshelfSkus;
  late int eventType;
  late String statusStr;
  late int priceChanged;
  late int stockChanged;
}

class BrowseRecordsResponseListOrderEventOnshelfOnshelfSkus
    with JsonConvert<BrowseRecordsResponseListOrderEventOnshelfOnshelfSkus> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String onshelfCode;
  late String storeCode;
  late String productCode;
  late String name;
  late String properties;
  late int price;
  late String url;
  late int priceChanged;
  late int priceLastVer;
  late int stockChanged;
  late int stockLastVer;
  late int discountPrice;
  late int maxDiscountedPrice;
  // late dynamic newsInfo;
  late String priceYuan;
}

class BrowseRecordsResponseListOrderEventOriginalEventProducts
    with JsonConvert<BrowseRecordsResponseListOrderEventOriginalEventProducts> {
  late String id;
  late String code;
  late String originalEventCode;
  late String onshelfCode;
  late String skuProperties;
  late int discountPrice;
  late int referencePrice;
}

class BrowseRecordsResponseListOrderEventFileJsonObj
    with JsonConvert<BrowseRecordsResponseListOrderEventFileJsonObj> {
  late List<String> illustration;
  late List<String> longPicture;
}
