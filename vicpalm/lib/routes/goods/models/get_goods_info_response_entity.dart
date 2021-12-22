import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///
class GetGoodsInfoResponseData with JsonConvert<GetGoodsInfoResponseData> {
  ///
  int? modifiedTime;

  ///
  String? tagCode;

  ///
  int? bonus;

  ///
  int? num;

  ///
  // dynamic? memo;

  ///
  int? isTimeoutReaded;

  ///
  int? isDraftReaded;

  ///
  List<GetGoodsInfoResponseDataRebateEventProducts>? rebateEventProducts;

  ///
  // dynamic? trackUserInfo;

  ///
  String? areaName;

  ///
  int? draft;

  ///
  int? createdTime;

  ///
  int? isFavorites;

  ///
  String? currentUserIsEventStoreVip;

  ///
  String? id;

  ///
  int? stock;

  ///
  String? allowCoupon;

  ///
  double? lat;

  ///
  String? fileJson;

  ///
  String? typeCodeName;

  ///
  double? lng;

  ///
  GetGoodsInfoResponseDataOnshelf? onshelf;

  ///
  String? addressType;

  ///
  GetGoodsInfoResponseDataMerchant? merchant;

  ///
  String? chargeEnum;

  ///
  int? sort;

  ///
  int? version;

  ///
  String? linkman;

  ///
  List<String>? tags;

  ///
  String? areaCode;

  ///
  // dynamic? estateEventInfo;

  ///
  String? phone;

  ///
  String? typeCodeEnum;

  ///
  String? provinceName;

  ///
  String? productTypeCode;

  ///
  // dynamic? newsInfo;

  ///
  int? status;

  ///
  String? storeCode;

  ///
  String? code;

  ///
  String? statusStr;

  ///
  // dynamic? travelEventType;

  ///
  String? cityCode;

  ///
  int? discountPrice;

  ///
  String? description;

  ///
  // dynamic? travelEventTypeName;

  ///
  String? title;

  ///
  int? total;

  ///
  int? attendNum;

  ///
  String? favoritesUserId;

  ///
  String? cityName;

  ///
  String? rebateEventCode;

  ///
  // dynamic? street;

  ///
  String? isVipStore;

  ///
  int? startTime;

  ///
  GetGoodsInfoResponseDataFileJsonObj? fileJsonObj;

  ///
  int? bonusYuan;

  ///
  GetGoodsInfoResponseDataProduct? product;

  ///
  String? address;

  ///
  int? charge;

  ///
  int? createdUserId;

  ///
  String? addressTypeEnum;

  ///
  String? introduce;

  ///
  String? provinceCode;

  ///
  GetGoodsInfoResponseDataRebateEventSales? eventSales;

  ///
  String? tagName;

  ///
  List<CategoryCodesEntity>? categoryCodes;

  ///
  String? url;

  ///
  String? typeCode;

  ///
  String? productCode;

  ///
  // dynamic? estateEventCodes;

  ///
  int? showStorePhone;

  ///
  // dynamic? currentAuditEventSub;

  ///
  String? onshelfCode;

  ///
  String? showStorePhoneEnum;

  ///
  String? addressTypeName;

  ///
  int? endTime;

  ///
  int? priceYuan;

  ///
  int? discounPriceYuan;

  ///
  List<GetGoodsInfoInRewardEventProduct>? inRewardEventProduct;

  ///
  List<GetGoodsInfoOriginalEventProduct>? originalEventProducts;
}

///
class GetGoodsInfoInRewardEventProduct
    with JsonConvert<GetGoodsInfoInRewardEventProduct> {
  String? skuProperties;
  int? referencePrice;
  String? code;
  int? bonus;
  int? managerBonus;
  String? onshelfCode;
  int? sharePartnerBonus;
  int? causePartnerBonus;
  int? discountPrice;
  String? inRewardEventCode;
  String? id;
}
///
class GetGoodsInfoOriginalEventProduct
    with JsonConvert<GetGoodsInfoOriginalEventProduct> {
  String? skuProperties;
  int? referencePrice;
  String? code;
  String? onshelfCode;
  int? discountPrice;
  String? originalEventCode;
  String? id;
}

///
class GetGoodsInfoResponseDataRebateEventSales
    with JsonConvert<GetGoodsInfoResponseDataRebateEventSales> {
  int? totalNum;
}

///
class GetGoodsInfoResponseDataRebateEventProducts
    with JsonConvert<GetGoodsInfoResponseDataRebateEventProducts> {
  ///
  String? skuProperties;

  ///
  int? referencePrice;

  ///
  String? code;

  ///
  int? bonus;

  ///
  String? onshelfCode;

  ///
  String? rebateEventCode;

  ///
  int? discountPrice;

  ///
  String? id;
}

///
class GetGoodsInfoResponseDataOnshelf
    with JsonConvert<GetGoodsInfoResponseDataOnshelf> {
  ///
  int? stockChanged;

  ///
  int? modifiedTime;

  ///
  String? code;

  ///
  String? statusStr;

  ///
  String? description;

  ///
  int? eventType;

  ///
  int? priceChanged;

  ///
  String? url;

  ///
  String? productCode;

  ///
  List<GetGoodsInfoResponseDataOnshelfOnshelfSkus>? onshelfSkus;

  ///
  String? name;

  ///
  int? createdTime;

  ///
  int? startTime;

  ///
  int? endTime;

  ///
  String? id;

  ///
  int? status;

  ///
  String? storeCode;
}

///
class GetGoodsInfoResponseDataOnshelfOnshelfSkus
    with JsonConvert<GetGoodsInfoResponseDataOnshelfOnshelfSkus> {
  ///
  int? stockChanged;

  ///
  int? modifiedTime;

  ///
  String? code;

  ///
  int? priceLastVer;

  ///
  int? priceChanged;

  ///
  String? url;

  ///
  int? stockLastVer;

  ///
  String? productCode;

  ///
  String? onshelfCode;

  ///
  int? price;

  ///
  String? name;

  ///
  int? createdTime;

  ///
  String? id;

  ///
  String? priceYuan;

  ///
  String? properties;

  ///
  String? skuProperties;

  ///
  // dynamic? newsInfo;

  ///
  int? status;

  ///
  String? storeCode;
}

///
class GetGoodsInfoResponseDataMerchant
    with JsonConvert<GetGoodsInfoResponseDataMerchant> {
  ///
  int? checkInET;

  ///
  int? modifiedTime;

  String? role;

  ///
  // dynamic? reason;

  ///
  // dynamic? merchantArea;

  ///
  String? tagCode;

  ///
  String? headimg;

  ///
  String? userPhone;

  ///
  int? channel;

  ///
  // dynamic? channelType;

  ///
  int? hotRankProvince;

  ///
  int? trial;

  ///
  int? hotRankLocal;

  ///
  // dynamic? reasonUrl;

  ///
  // dynamic? isLive;

  ///
  // dynamic? docs;

  ///
  // dynamic? trialET;

  ///
  String? merchantCityId;

  ///
  String? intro;

  ///
  int? merchantTypeStatus;

  ///
  int? checkInFee;

  ///
  int? createdTime;

  ///
  int? isFavorites;

  ///
  String? id;

  ///
  int? trialDemotionMerchant;

  ///
  double? lat;

  ///
  double? lng;

  ///
  GetGoodsInfoResponseDataMerchantMerchantCity? merchantCity;

  ///
  int? ultimate;

  ///
  // dynamic? templates;

  ///
  String? natureName;

  ///
  String? userNickname;

  ///
  int? trialChannel;

  ///
  String? promoterId;

  ///
  // dynamic? amapGeo;

  ///
  int? ultimateET;

  ///
  String? phone;

  ///
  // dynamic? albumBg;

  ///
  // dynamic? recordingUrl;

  ///
  String? name;

  ///
  // dynamic? incharge;

  ///
  String? shortName;

  ///
  // dynamic? vr;

  ///
  int? hiddenPhone;

  ///
  int? status;

  ///
  // dynamic? template;

  ///
  String? code;

  ///
  int? distance;

  ///
  int? hidden;

  ///
  String? bg;

  ///
  List<String>? bgUrls;

  ///
  String? openingTime;

  ///
  int? trialMerchant;

  ///
  int? trialUltimate;

  ///
  int? hot;

  ///
  int? lookEachOther;

  ///
  bool? eventNews;

  ///
  int? cardNum;

  ///
  int? channelET;

  ///
  int? checkInST;

  ///
  String? tagNameBig;

  ///
  // dynamic? favoritesUserId;

  ///
  int? tagRankProvince;

  ///
  String? statusName;

  ///
  int? tagRankCountry;

  ///
  int? certified;

  ///
  String? addr;

  ///
  String? merchantType;

  ///
  String? hiddenPhoneSrc;

  ///
  // dynamic? promoterCT;

  ///
  int? nature;

  ///
  GetGoodsInfoResponseDataMerchantMerchantProvince? merchantProvince;

  ///
  // dynamic? merchantTypeAudit;

  ///
  int? trialDemotionChannel;

  ///
  String? tagName;

  ///
  String? userName;

  ///
  String? userId;

  ///
  int? hotRankCountry;

  ///
  String? tagCodeBig;

  ///
  String? userHeadimg;

  ///
  int? tagRankLocal;

  ///
  // dynamic? inchargePhone;

  ///
  int? offlinePayment;

  ///
  // dynamic? merchantTypeAuditTime;

  ///
  String? checkInType;
}

///
class GetGoodsInfoResponseDataMerchantMerchantCity
    with JsonConvert<GetGoodsInfoResponseDataMerchantMerchantCity> {
  ///
  String? code;

  ///
  String? agentUserName;

  ///
  double? lng;

  ///
  // dynamic? pcode;

  ///
  String? cityCode;

  ///
  int? sort;

  ///
  int? tid;

  ///
  String? pcodeStr;

  ///
  int? agentUserId;

  ///
  String? name;

  ///
  String? orderCode;

  ///
  String? id;

  ///
  double? lat;
}

///
class GetGoodsInfoResponseDataMerchantMerchantProvince
    with JsonConvert<GetGoodsInfoResponseDataMerchantMerchantProvince> {
  ///
  String? code;

  ///
  // dynamic? agentUserName;

  ///
  int? lng;

  ///
  // dynamic? pcode;

  ///
  // dynamic? cityCode;

  ///
  int? sort;

  ///
  int? tid;

  ///
  String? pcodeStr;

  ///
  int? agentUserId;

  ///
  String? name;

  ///
  // dynamic? orderCode;

  ///
  String? id;

  ///
  int? lat;
}

///
class GetGoodsInfoResponseDataFileJsonObj
    with JsonConvert<GetGoodsInfoResponseDataFileJsonObj> {
  ///
  List<String>? illustration;

  ///
  List<String>? longPicture;
}

///
class GetGoodsInfoResponseDataProduct
    with JsonConvert<GetGoodsInfoResponseDataProduct> {
  ///
  int? modifiedTime;

  ///
  // dynamic? orderLogisticsTemple;

  ///
  int? returnAble;

  ///
  // dynamic? tagCode;

  ///
  int? autoFinishTime;

  ///
  int? isDraftReaded;

  ///
  // dynamic? currentAuditProductSub;

  ///
  String? logistictempCode;

  ///
  // dynamic? createdUserName;

  ///
  int? price;

  ///
  int? draft;

  ///
  int? createdTime;

  ///
  int? autoDrawback;

  ///
  String? id;

  ///
  int? stock;

  ///
  String? fileJson;

  ///
  // dynamic? estateProductInfo;

  ///
  bool? agented;

  ///
  String? returnAbleEnum;

  ///
  int? onshelfNum;

  ///
  // dynamic? unit;

  ///
  String? sourceType;

  ///
  String? name;

  ///
  String? typeCodeEnum;

  ///
  int? isLockInrewardBonus;

  ///
  int? status;

  ///
  String? storeCode;

  ///
  String? code;

  ///
  List<GetGoodsInfoResponseDataProductSkus>? skus;

  ///
  int? hidden;

  ///
  // dynamic? travelEventType;

  ///
  String? sourceTypeName;

  ///
  String? description;

  ///
  int? isLockSku;

  ///
  int? autoAgent;

  ///
  int? agentNum;

  ///
  String? skuName;

  ///
  int? agentUnreaded;

  ///
  int? numPerUser;

  ///
  String? statusName;

  ///
  int? startTime;

  ///
  int? delayHours;

  ///
  GetGoodsInfoResponseDataProductFileJsonObj? fileJsonObj;

  ///
  String? autoAgentEnum;

  ///
  // List<dynamic>? variables;

  ///
  int? createdUserId;

  ///
  String? introduce;

  ///
  GetGoodsInfoResponseDataProductStore? store;

  ///
  // dynamic? tagName;

  ///
  // dynamic? categoryCodes;

  ///
  String? url;

  ///
  String? typeCode;

  ///
  String? autoDrawbackEnum;

  ///
  String? skuProperties;

  ///
  String? sourceTypeEnum;

  ///
  int? sellOut;

  ///
  int? endTime;

  ///
  int? priceYuan;

  ///
  int? houseEventCount;

  ///
  GetGoodsInfoResponseDataProductOrderRealEstateAttach? orderRealEstateAttach;
}

///
class GetGoodsInfoResponseDataProductOrderRealEstateAttach
    with JsonConvert<GetGoodsInfoResponseDataProductOrderRealEstateAttach> {
  String? panoramicUrl;
  String? coverImg;
}

///
class GetGoodsInfoResponseDataProductSkus
    with JsonConvert<GetGoodsInfoResponseDataProductSkus> {
  ///
  int? modifiedTime;

  ///
  String? code;

  ///
  String? suggestedPriceYuan;

  ///
  // dynamic? productSpecs;

  ///
  int? causePartnerBonus;

  ///
  int? weight;

  ///
  int? damagePrice;

  ///
  // dynamic? url;

  ///
  // dynamic? suggestedPrice;

  ///
  // dynamic? newsId;

  ///
  String? productCode;

  ///
  String? damagePriceYuan;

  ///
  int? price;

  ///
  int? sharePartnerBonus;

  ///
  String? name;

  ///
  int? createdTime;

  ///
  String? id;

  ///
  String? priceYuan;

  ///
  int? stock;

  ///
  String? properties;

  ///
  String? skuProperties;

  ///
  // dynamic? newsInfo;

  ///
  int? status;

  ///
// dynamic? storeCode;
}

///
class GetGoodsInfoResponseDataProductFileJsonObj
    with JsonConvert<GetGoodsInfoResponseDataProductFileJsonObj> {
  ///
  List<String>? illustration;

  ///
  List<String>? longPicture;
}

///
class GetGoodsInfoResponseDataProductStore
    with JsonConvert<GetGoodsInfoResponseDataProductStore> {
  ///
  int? checkInET;

  ///
  int? modifiedTime;

  ///
  // dynamic? reason;

  ///
  // dynamic? merchantArea;

  ///
  String? tagCode;

  ///
  String? headimg;

  ///
  String? userPhone;

  ///
  int? channel;

  ///
  // dynamic? channelType;

  ///
  int? hotRankProvince;

  ///
  int? trial;

  ///
  int? hotRankLocal;

  ///
  // dynamic? reasonUrl;

  ///
  // dynamic? isLive;

  ///
  // dynamic? docs;

  ///
  // dynamic? trialET;

  ///
  String? merchantCityId;

  ///
  String? intro;

  ///
  int? merchantTypeStatus;

  ///
  int? checkInFee;

  ///
  int? createdTime;

  ///
  int? isFavorites;

  ///
  String? id;

  ///
  int? trialDemotionMerchant;

  ///
  double? lat;

  ///
  double? lng;

  ///
  GetGoodsInfoResponseDataProductStoreMerchantCity? merchantCity;

  ///
  int? ultimate;

  ///
  // dynamic? templates;

  ///
  String? natureName;

  ///
  String? userNickname;

  ///
  int? trialChannel;

  ///
  String? promoterId;

  ///
  // dynamic? amapGeo;

  ///
  int? ultimateET;

  ///
  String? phone;

  ///
  // dynamic? albumBg;

  ///
  // dynamic? recordingUrl;

  ///
  String? name;

  ///
  // dynamic? incharge;

  ///
  String? shortName;

  ///
  // dynamic? vr;

  ///
  int? hiddenPhone;

  ///
  int? status;

  ///
  // dynamic? template;

  ///
  String? code;

  ///
  int? distance;

  ///
  int? hidden;

  ///
  String? bg;

  ///
  List<String>? bgUrls;

  ///
  String? openingTime;

  ///
  int? trialMerchant;

  ///
  int? trialUltimate;

  ///
  int? hot;

  ///
  int? lookEachOther;

  ///
  bool? eventNews;

  ///
  int? cardNum;

  ///
  int? channelET;

  ///
  int? checkInST;

  ///
  String? tagNameBig;

  ///
  // dynamic? favoritesUserId;

  ///
  int? tagRankProvince;

  ///
  String? statusName;

  ///
  int? tagRankCountry;

  ///
  int? certified;

  ///
  String? addr;

  ///
  String? merchantType;

  ///
  String? hiddenPhoneSrc;

  ///
  // dynamic? promoterCT;

  ///
  int? nature;

  ///
  GetGoodsInfoResponseDataProductStoreMerchantProvince? merchantProvince;

  ///
  // dynamic? merchantTypeAudit;

  ///
  int? trialDemotionChannel;

  ///
  String? tagName;

  ///
  String? userName;

  ///
  String? userId;

  ///
  int? hotRankCountry;

  ///
  String? tagCodeBig;

  ///
  String? userHeadimg;

  ///
  int? tagRankLocal;

  ///
  // dynamic? inchargePhone;

  ///
  int? offlinePayment;

  ///
  // dynamic? merchantTypeAuditTime;

  ///
  String? checkInType;
}

///
class GetGoodsInfoResponseDataProductStoreMerchantCity
    with JsonConvert<GetGoodsInfoResponseDataProductStoreMerchantCity> {
  ///
  String? code;

  ///
  String? agentUserName;

  ///
  double? lng;

  ///
  // dynamic? pcode;

  ///
  String? cityCode;

  ///
  int? sort;

  ///
  int? tid;

  ///
  String? pcodeStr;

  ///
  int? agentUserId;

  ///
  String? name;

  ///
  String? orderCode;

  ///
  String? id;

  ///
  double? lat;
}

///
class GetGoodsInfoResponseDataProductStoreMerchantProvince
    with JsonConvert<GetGoodsInfoResponseDataProductStoreMerchantProvince> {
  ///
  String? code;

  ///
  // dynamic? agentUserName;

  ///
  int? lng;

  ///
  // dynamic? pcode;

  ///
  // dynamic? cityCode;

  ///
  int? sort;

  ///
  int? tid;

  ///
  String? pcodeStr;

  ///
  int? agentUserId;

  ///
  String? name;

  ///
  // dynamic? orderCode;

  ///
  String? id;

  ///
  int? lat;
}

///货源/商品分类实体
class CategoryCodesEntity with JsonConvert<CategoryCodesEntity> {
  ///
  String? code;
  ///
  String? name;
  ///
  int? count;
}