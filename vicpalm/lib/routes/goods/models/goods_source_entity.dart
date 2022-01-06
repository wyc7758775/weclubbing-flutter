import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///货源详情
class GoodsSourceEntity with JsonConvert<GoodsSourceEntity> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? storeCode;
  GoodsSourceStore? store;
  String? name;
  String? description;
  String? url;
  String? fileJson;
  int? price;
  // dynamic unit;
  int? stock;
  int? numPerUser;
  String? typeCode;
  int? autoFinishTime;
  int? returnAble;
  int? autoDrawback;
  // dynamic skuProperties;
  // dynamic skuName;
  int? delayHours;
  List<GoodsSourceSkus>? skus;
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
  GoodsSourceOrderLogisticsTemple? orderLogisticsTemple;
  int? agentUnreaded;
  List<GoodsSourceCategoryList>? categoryCodes;
  String? introduce;
  int? isLockSku;
  int? isLockInrewardBonus;
  int? createdUserId;
  // dynamic createdUserName;
  int? sellOut;
  // dynamic travelEventType;
  int? houseEventCount;
  // dynamic estateProductInfo;
  // dynamic sourceAgentList;
  // dynamic attachSpec;
  // dynamic attachSpecList;
  GoodsSourceFileJsonObj? fileJsonObj;
  String? sourceTypeEnum;
  String? returnAbleEnum;
  String? autoDrawbackEnum;
  String? autoAgentEnum;
  String? statusName;
  String? typeCodeEnum;
  String? sourceTypeName;
  int? priceYuan;
}

class GoodsSourceStore with JsonConvert<GoodsSourceStore> {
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
  int? promoterCT;
  GoodsSourceStoreMerchantCity? merchantCity;
  GoodsSourceStoreMerchantProvince? merchantProvince;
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
  String? hiddenPhoneSrc;
  int? official;
  String? statusName;
  String? natureName;
  int? channelET;
  int? ultimateET;
  int? ultimate;
  int? merchantTypeStatus;
  int? channel;
}

class GoodsSourceStoreMerchantCity
    with JsonConvert<GoodsSourceStoreMerchantCity> {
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

class GoodsSourceStoreMerchantProvince
    with JsonConvert<GoodsSourceStoreMerchantProvince> {
  String? id;
  String? code;
  // dynamic pcode;
  String? name;
  // dynamic cityCode;
  int? agentUserId;
  // dynamic agentUserName;
  int? sort;
  int? lng;
  int? lat;
  int? tid;
  // dynamic orderCode;
  String? pcodeStr;
}

class GoodsSourceSkus with JsonConvert<GoodsSourceSkus> {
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

class GoodsSourceOrderLogisticsTemple
    with JsonConvert<GoodsSourceOrderLogisticsTemple> {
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
  // dynamic productCode;
  int? chargeType;
  // dynamic freeShippAreaList;
  // dynamic payAreaList;
  // dynamic notlogisticAreaList;
  // dynamic chargerDetailList;
  int? isAllFreeShipp;
}

class GoodsSourceFileJsonObj with JsonConvert<GoodsSourceFileJsonObj> {
  List<String>? illustration;
  List<String>? longPicture;
}

class GoodsSourceCategoryList with JsonConvert<GoodsSourceCategoryList> {
  ///
  String? name;
  ///
  String? typeCode;
}