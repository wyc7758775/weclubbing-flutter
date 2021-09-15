import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///  供应商，代理商返回值  代理记录
class DelegateResponse with JsonConvert<DelegateResponse> {
  // dynamic? orderKey;
  // dynamic? orderSort;
  String? condition;
  // dynamic? filterKey;
  // dynamic? filter;
  // dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<DelegateResponseList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  // dynamic? searchValue;
}

class DelegateResponseList with JsonConvert<DelegateResponseList> {
  String? storeCode;
  DelegateResponseListStore? store;
  String? agentCode;
  DelegateResponseListAgent? agent;
  String? productCode;
  DelegateResponseListProduct? product;
  int? waittingNum;
  int? acceptNum;
  int? orderNum;

  ///  在售货源
  int? onshelfProductNum;
  int? agentAll;
}

class DelegateResponseListStore with JsonConvert<DelegateResponseListStore> {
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
  // dynamic? channelType;
  // dynamic? reason;
  // dynamic? reasonUrl;
  String? merchantType;
  // dynamic? merchantTypeAudit;
  // dynamic? merchantTypeAuditTime;
  String? promoterId;
  // dynamic? promoterCT;
  // dynamic? merchantCity;
  // dynamic? merchantProvince;
  // dynamic? merchantArea;
  String? merchantCityId;
  String? name;
  String? shortName;
  String? phone;
  int? hiddenPhone;
  String? addr;
  String? bg;

  ///  供应商头像
  List<String>? bgUrls;
  // dynamic? openingTime;
  ///  定位
  double? lng;

  ///  定位
  double? lat;
  String? intro;
  String? userName;
  String? userNickname;
  String? userPhone;

  ///  热度
  int? hot;
  String? userHeadimg;

  ///  本地排名
  int? hotRankLocal;
  int? hotRankProvince;
  int? hotRankCountry;
  String? tagCode;

  ///  标签
  String? tagName;
  String? tagNameBig;

  ///  本地行业排名
  int? tagRankLocal;
  int? tagRankProvince;
  int? tagRankCountry;
  int? hidden;
  int? distance;
  String? tagCodeBig;
  int? lookEachOther;
  int? isFavorites;
  // dynamic? favoritesUserId;
  int? nature;
  String? incharge;
  String? inchargePhone;
  String? headimg;
  // dynamic? docs;
  // dynamic? albumBg;
  int? certified;
  // dynamic? template;
  // dynamic? templates;
  int? offlinePayment;
  int? trial;
  // dynamic? trialET;
  int? trialMerchant;
  int? trialChannel;
  int? trialUltimate;
  int? trialDemotionMerchant;
  int? trialDemotionChannel;
  // dynamic? isLive;
  // dynamic? recordingUrl;
  int? cardNum;
  // dynamic? amapGeo;
  bool? eventNews;
  // dynamic? vr;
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

class DelegateResponseListAgent with JsonConvert<DelegateResponseListAgent> {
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
  // dynamic? channelType;
  // dynamic? reason;
  // dynamic? reasonUrl;
  String? merchantType;
  // dynamic? merchantTypeAudit;
  // dynamic? merchantTypeAuditTime;
  String? promoterId;
  // dynamic? promoterCT;
  // dynamic? merchantCity;
  // dynamic? merchantProvince;
  // dynamic? merchantArea;
  String? merchantCityId;
  String? name;
  String? shortName;
  String? phone;
  int? hiddenPhone;
  String? addr;
  String? bg;
  List<String>? bgUrls;
  // dynamic? openingTime;
  double? lng;
  double? lat;
  // dynamic? intro;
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
  // dynamic? favoritesUserId;
  int? nature;
  String? incharge;
  String? inchargePhone;
  String? headimg;
  // dynamic? docs;
  // dynamic? albumBg;
  int? certified;
  // dynamic? template;
  // dynamic? templates;
  int? offlinePayment;
  int? trial;
  // dynamic? trialET;
  int? trialMerchant;
  int? trialChannel;
  int? trialUltimate;
  int? trialDemotionMerchant;
  int? trialDemotionChannel;
  // dynamic? isLive;
  // dynamic? recordingUrl;
  int? cardNum;
  // dynamic? amapGeo;
  bool? eventNews;
  // dynamic? vr;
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

class DelegateResponseListProduct
    with JsonConvert<DelegateResponseListProduct> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? storeCode;
  DelegateResponseListProductStore? store;
  String? name;
  String? description;
  String? url;
  String? fileJson;
  int? price;
  // dynamic? unit;
  int? stock;
  int? numPerUser;
  String? typeCode;
  int? autoFinishTime;
  int? returnAble;
  int? autoDrawback;
  // dynamic? skuProperties;
  // dynamic? skuName;
  int? delayHours;
  List<DelegateResponseListProductSkus>? skus;
  int? startTime;
  int? endTime;
  String? sourceType;
  int? hidden;
  int? draft;
  int? isDraftReaded;
  // List<dynamic>? variables;
  String? tagCode;
  String? tagName;
  int? autoAgent;
  int? agentNum;
  int? onshelfNum;
  bool? agented;
  // dynamic? currentAuditProductSub;
  // dynamic? logistictempCode;
  // dynamic? orderLogisticsTemple;
  int? agentUnreaded;
  // List<dynamic>? categoryCodes;
  String? introduce;
  int? isLockSku;
  int? isLockInrewardBonus;
  int? createdUserId;
  // dynamic? createdUserName;
  int? sellOut;
  // dynamic? travelEventType;
  int? houseEventCount;
  // dynamic? estateProductInfo;
  // dynamic? sourceAgentList;
  // dynamic? attachSpec;
  // dynamic? attachSpecList;
  DelegateResponseListProductFileJsonObj? fileJsonObj;
  int? priceYuan;
  String? sourceTypeEnum;
  String? statusName;
  String? returnAbleEnum;
  String? autoDrawbackEnum;
  String? autoAgentEnum;
  String? typeCodeEnum;
  String? sourceTypeName;
}

class DelegateResponseListProductStore
    with JsonConvert<DelegateResponseListProductStore> {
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
  // dynamic? channelType;
  // dynamic? reason;
  // dynamic? reasonUrl;
  String? merchantType;
  // dynamic? merchantTypeAudit;
  // dynamic? merchantTypeAuditTime;
  String? promoterId;
  // dynamic? promoterCT;
  DelegateResponseListProductStoreMerchantCity? merchantCity;
  // dynamic? merchantProvince;
  // dynamic? merchantArea;
  String? merchantCityId;
  String? name;
  String? shortName;
  String? phone;
  int? hiddenPhone;
  String? addr;
  String? bg;
  List<String>? bgUrls;
  // dynamic? openingTime;
  double? lng;
  double? lat;
  // dynamic? intro;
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
  // dynamic? favoritesUserId;
  int? nature;
  String? incharge;
  String? inchargePhone;
  String? headimg;
  // dynamic? docs;
  // dynamic? albumBg;
  int? certified;
  // dynamic? template;
  // dynamic? templates;
  int? offlinePayment;
  int? trial;
  // dynamic? trialET;
  int? trialMerchant;
  int? trialChannel;
  int? trialUltimate;
  int? trialDemotionMerchant;
  int? trialDemotionChannel;
  // dynamic? isLive;
  // dynamic? recordingUrl;
  int? cardNum;
  // dynamic? amapGeo;
  bool? eventNews;
  // dynamic? vr;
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

class DelegateResponseListProductStoreMerchantCity
    with JsonConvert<DelegateResponseListProductStoreMerchantCity> {
  String? id;
  String? code;
  // dynamic? pcode;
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

class DelegateResponseListProductSkus
    with JsonConvert<DelegateResponseListProductSkus> {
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
  // dynamic? productSpecs;
  int? weight;
  // dynamic? newsInfo;
  // dynamic? storeCode;
  // dynamic? newsId;
  int? sharePartnerBonus;
  int? causePartnerBonus;
  int? retailPrice;
  String? priceYuan;
  String? suggestedPriceYuan;
  String? damagePriceYuan;
}

class DelegateResponseListProductFileJsonObj
    with JsonConvert<DelegateResponseListProductFileJsonObj> {
  List<String>? illustration;
  List<String>? longPicture;
}
