import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';


///货源详情
class GoodsSourceEntity with JsonConvert<GoodsSourceEntity> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String storeCode;
  late GoodsSourceStore store;
  late String name;
  // late dynamic description;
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
  late List<GoodsSourceSkus> skus;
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
  late GoodsSourceOrderLogisticsTemple orderLogisticsTemple;
  late int agentUnreaded;
  // late List<dynamic> categoryCodes;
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
  late GoodsSourceFileJsonObj fileJsonObj;
  late String sourceTypeEnum;
  late String returnAbleEnum;
  late String autoDrawbackEnum;
  late String autoAgentEnum;
  late String statusName;
  late String typeCodeEnum;
  late String sourceTypeName;
  late int priceYuan;
}

class GoodsSourceStore with JsonConvert<GoodsSourceStore> {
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
  late GoodsSourceStoreMerchantCity merchantCity;
  late GoodsSourceStoreMerchantProvince merchantProvince;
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
  late String hiddenPhoneSrc;
  late int official;
  late String statusName;
  late String natureName;
  late int channelET;
  late int ultimateET;
  late int ultimate;
  late int merchantTypeStatus;
  late int channel;
}

class GoodsSourceStoreMerchantCity
    with JsonConvert<GoodsSourceStoreMerchantCity> {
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

class GoodsSourceStoreMerchantProvince
    with JsonConvert<GoodsSourceStoreMerchantProvince> {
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

class GoodsSourceSkus with JsonConvert<GoodsSourceSkus> {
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

class GoodsSourceOrderLogisticsTemple
    with JsonConvert<GoodsSourceOrderLogisticsTemple> {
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
  late String modifiedUserId;
  late String modifiedUserName;
  // late dynamic productCode;
  late int chargeType;
  // late dynamic freeShippAreaList;
  // late dynamic payAreaList;
  // late dynamic notlogisticAreaList;
  // late dynamic chargerDetailList;
  late int isAllFreeShipp;
}

class GoodsSourceFileJsonObj with JsonConvert<GoodsSourceFileJsonObj> {
  late List<String> illustration;
  late List<String> longPicture;
}
