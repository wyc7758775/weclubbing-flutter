import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';

///浏览记录接口返回
class BrowseRecordsResponseEntity
    with JsonConvert<BrowseRecordsResponseEntity> {
  // dynamic orderKey;
  // dynamic orderSort;
  String? condition;
  // dynamic filterKey;
  // dynamic filter;
  // dynamic extend;
  int? count;
  @JSONField(name: "list")
  // List<GetProductListResponseDataList> xList;
  List<BrowseRecordsResponseList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  bool? jumpEnable;
  // dynamic searchValue;
}

///浏览记录实体类
class BrowseRecordsResponseList with JsonConvert<BrowseRecordsResponseList> {
  String? id;
  int? createdTime;
  // dynamic modifiedTime;
  int? status;
  String? code;
  // dynamic sortUrl;
  // dynamic httpUrl;
  String? title;
  String? catalog;
  String? catalogName;
  String? userId;
  String? userName;
  // dynamic storeCode;
  // dynamic productCode;
  String? eventCode;
  int? recordType;
  GetGoodsInfoResponseData? orderEvent;
  // BrowseRecordsResponseListOrderEvent orderEvent;
//   dynamic bizUserMerchantNews;
//   dynamic newsId;
//   dynamic industry;
//   dynamic user;
}

class BrowseRecordsResponseListOrderEvent
    with JsonConvert<BrowseRecordsResponseListOrderEvent> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  // dynamic travelEventType;
  // dynamic travelEventTypeName;
  String? storeCode;
  BrowseRecordsResponseListOrderEventMerchant? merchant;
  String? typeCode;
  String? tagCode;
  String? tagName;
  String? title;
  String? description;
  String? address;
  double? lng;
  double? lat;
  String? url;
  String? fileJson;
  int? num;
  int? stock;
  int? startTime;
  int? endTime;
  int? attendNum;
  int? showStorePhone;
  // dynamic phone;
  // dynamic linkman;
  int? isFavorites;
  // dynamic favoritesUserId;
  // dynamic currentAuditEventSub;
  // dynamic provinceName;
  // dynamic provinceCode;
  // dynamic cityName;
  // dynamic cityCode;
  // dynamic areaName;
  // dynamic areaCode;
  // dynamic street;
  int? isTimeoutReaded;
  String? memo;
  // dynamic categoryCodes;
  int? draft;
  int? isDraftReaded;
  String? introduce;
  int? sort;
  int? version;
  int? createdUserId;
  // dynamic eventSales;
  String? productCode;
  // dynamic productTypeCode;
  // dynamic newsInfo;
  // dynamic estateEventCodes;
  int? hot;
  // dynamic distance;
  BrowseRecordsResponseListOrderEventProduct? product;
  String? onshelfCode;
  BrowseRecordsResponseListOrderEventOnshelf? onshelf;
  String? addressType;
  // dynamic estateEventInfo;
  String? originalEventCode;
  int? total;
  List<BrowseRecordsResponseListOrderEventOriginalEventProducts>?
      originalEventProducts;
  int? discountPrice;
  int? discounPriceYuan;
  List<String>? tags;
  String? addressTypeEnum;
  String? addressTypeName;
  String? typeCodeName;
  String? typeCodeEnum;
  String? showStorePhoneEnum;
  String? statusStr;
  BrowseRecordsResponseListOrderEventFileJsonObj? fileJsonObj;
}

class BrowseRecordsResponseListOrderEventMerchant
    with JsonConvert<BrowseRecordsResponseListOrderEventMerchant> {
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
  BrowseRecordsResponseListOrderEventMerchantMerchantCity? merchantCity;
  BrowseRecordsResponseListOrderEventMerchantMerchantProvince? merchantProvince;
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

class BrowseRecordsResponseListOrderEventMerchantMerchantCity
    with JsonConvert<BrowseRecordsResponseListOrderEventMerchantMerchantCity> {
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

class BrowseRecordsResponseListOrderEventMerchantMerchantProvince
    with
        JsonConvert<
            BrowseRecordsResponseListOrderEventMerchantMerchantProvince> {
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

class BrowseRecordsResponseListOrderEventProduct
    with JsonConvert<BrowseRecordsResponseListOrderEventProduct> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? storeCode;
  BrowseRecordsResponseListOrderEventProductStore? store;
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
  List<BrowseRecordsResponseListOrderEventProductSkus>? skus;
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
  // dynamic logistictempCode;
  // dynamic orderLogisticsTemple;
  int? agentUnreaded;
  // dynamic categoryCodes;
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
  String? sourceTypeEnum;
  String? returnAbleEnum;
  String? autoDrawbackEnum;
  String? autoAgentEnum;
  String? statusName;
  String? typeCodeEnum;
  String? sourceTypeName;
  BrowseRecordsResponseListOrderEventProductFileJsonObj? fileJsonObj;
  int? priceYuan;
}

class BrowseRecordsResponseListOrderEventProductStore
    with JsonConvert<BrowseRecordsResponseListOrderEventProductStore> {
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
  BrowseRecordsResponseListOrderEventProductStoreMerchantCity? merchantCity;
  BrowseRecordsResponseListOrderEventProductStoreMerchantProvince?
      merchantProvince;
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

class BrowseRecordsResponseListOrderEventProductStoreMerchantCity
    with
        JsonConvert<
            BrowseRecordsResponseListOrderEventProductStoreMerchantCity> {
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

class BrowseRecordsResponseListOrderEventProductStoreMerchantProvince
    with
        JsonConvert<
            BrowseRecordsResponseListOrderEventProductStoreMerchantProvince> {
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

class BrowseRecordsResponseListOrderEventProductSkus
    with JsonConvert<BrowseRecordsResponseListOrderEventProductSkus> {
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
  String? damagePriceYuan;
  String? suggestedPriceYuan;
  String? priceYuan;
}

class BrowseRecordsResponseListOrderEventProductFileJsonObj
    with JsonConvert<BrowseRecordsResponseListOrderEventProductFileJsonObj> {
  List<String>? illustration;
  List<String>? longPicture;
}

class BrowseRecordsResponseListOrderEventOnshelf
    with JsonConvert<BrowseRecordsResponseListOrderEventOnshelf> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? storeCode;
  String? productCode;
  String? name;
  String? description;
  String? url;
  int? startTime;
  int? endTime;
  List<BrowseRecordsResponseListOrderEventOnshelfOnshelfSkus>? onshelfSkus;
  int? eventType;
  String? statusStr;
  int? priceChanged;
  int? stockChanged;
}

class BrowseRecordsResponseListOrderEventOnshelfOnshelfSkus
    with JsonConvert<BrowseRecordsResponseListOrderEventOnshelfOnshelfSkus> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? onshelfCode;
  String? storeCode;
  String? productCode;
  String? name;
  String? properties;
  int? price;
  String? url;
  int? priceChanged;
  int? priceLastVer;
  int? stockChanged;
  int? stockLastVer;
  int? discountPrice;
  int? maxDiscountedPrice;
  // dynamic newsInfo;
  String? priceYuan;
}

class BrowseRecordsResponseListOrderEventOriginalEventProducts
    with JsonConvert<BrowseRecordsResponseListOrderEventOriginalEventProducts> {
  String? id;
  String? code;
  String? originalEventCode;
  String? onshelfCode;
  String? skuProperties;
  int? discountPrice;
  int? referencePrice;
}

class BrowseRecordsResponseListOrderEventFileJsonObj
    with JsonConvert<BrowseRecordsResponseListOrderEventFileJsonObj> {
  List<String>? illustration;
  List<String>? longPicture;
}
