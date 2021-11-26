import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class ProductManageReponseEntity with JsonConvert<ProductManageReponseEntity> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filterKey;
  dynamic? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<ProductManageReponseList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  dynamic? searchValue;
}

class ProductManageReponseList with JsonConvert<ProductManageReponseList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? storeCode;
  ProductManageReponseListStore? store;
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
  List<ProductManageReponseListSkus>? skus;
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
  ProductManageAuditEventSub? currentAuditProductSub;
  String? logistictempCode;
  ProductManageReponseListOrderLogisticsTemple? orderLogisticsTemple;
  int? agentUnreaded;
  List<ProductManageReponseListCategoryCodes>? categoryCodes;
  String? introduce;
  int? isLockSku;
  int? isLockInrewardBonus;
  int? createdUserId;
  String? createdUserName;
  int? sellOut;
  dynamic? travelEventType;
  int? houseEventCount;
  dynamic? estateProductInfo;
  dynamic? sourceAgentList;
  dynamic? attachSpec;
  dynamic? attachSpecList;
  String? sourceTypeEnum;
  String? returnAbleEnum;
  String? autoDrawbackEnum;
  String? autoAgentEnum;
  String? statusName;
  String? typeCodeEnum;
  String? sourceTypeName;
  ProductManageReponseListFileJsonObj? fileJsonObj;
  int? priceYuan;
}

class ProductManageReponseListStore
    with JsonConvert<ProductManageReponseListStore> {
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
  int? promoterCT;
  ProductManageReponseListStoreMerchantCity? merchantCity;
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
  String? openingTime;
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
  int? cardNum;
  dynamic? amapGeo;
  bool? eventNews;
  dynamic? vr;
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

class ProductManageReponseListStoreMerchantCity
    with JsonConvert<ProductManageReponseListStoreMerchantCity> {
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

class ProductManageReponseListSkus
    with JsonConvert<ProductManageReponseListSkus> {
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
  String? priceYuan;
  String? suggestedPriceYuan;
  String? damagePriceYuan;
}

class ProductManageReponseListOrderLogisticsTemple
    with JsonConvert<ProductManageReponseListOrderLogisticsTemple> {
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

class ProductManageReponseListCategoryCodes
    with JsonConvert<ProductManageReponseListCategoryCodes> {
  String? name;
  String? typeCode;
}

class ProductManageReponseListFileJsonObj
    with JsonConvert<ProductManageReponseListFileJsonObj> {
  List<String>? illustration;
  List<String>? longPicture;
}

class ProductManageAuditEventSub
    with JsonConvert<ProductManageAuditEventSub> {
  String? resultName;
  String? reasonName;
  String? suggestion;
  int? status;
}