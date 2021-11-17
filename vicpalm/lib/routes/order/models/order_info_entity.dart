import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class OrderInfoEntity with JsonConvert<OrderInfoEntity> {
  String? id;
  String? code;
  String? storeCode;
  String? onshelfStoreCode;
  String? userCode;
  int? status;
  int? totalPrice;
  int? carriage;
  int? count;
  OrderInfoStore? store;
  OrderInfoOnshelfStore? onshelfStore;
  OrderInfoUser? user;
  String? address;
  String? linkman;
  String? phone;
  String? addressType;
  String? customerOrderMemo;
  double? lng;
  double? lat;
  int? dueTime;
  int? beginTime;
  dynamic carriageBatchCode;
  bool? trackingNumberExist;
  int? endPayTime;
  int? createdTime;
  dynamic modifiedTime;
  String? payMode;
  int? startDeliveryTime;
  int? endDeliveryTime;
  List<OrderInfoVariables>? variables;
  List<OrderInfoItems>? items;
  int? isSigned;
  int? payStatus;
  int? startTime;
  String? eventAddress;
  double? eventLng;
  double? eventLat;
  int? payPrice;
  dynamic refUserCode;
  String? productCode;
  OrderInfoProduct? product;
  dynamic activityInfo;
  String? isSignedEnum;
}

class OrderInfoStore with JsonConvert<OrderInfoStore> {
  String? storeAddr;
  String? code;
  List<String>? bgUrls;
  String? storePhone;
  double? storeLat;
  String? name;
  String? storeMerchantType;
  int? id;
  int? userId;
  double? storeLng;
}

class OrderInfoOnshelfStore with JsonConvert<OrderInfoOnshelfStore> {
  String? code;
  String? headimg;
  String? phone;
  List<String>? bgUrls;
  String? name;
  double? onshelfStoreLng;
  int? id;
  double? onshelfStoreLat;
  String? onshelfMerchantType;
  int? userId;
  String? onshelfStoreAddr;
}

class OrderInfoUser with JsonConvert<OrderInfoUser> {
  String? headimg;
  String? phone;
  String? nickname;
  int? id;
}

class OrderInfoVariables with JsonConvert<OrderInfoVariables> {
  String? id;
  String? orderCode;
  String? keyName;
  String? value;
  String? keyNameEnum;
  String? keyNameName;
}

class OrderInfoItems with JsonConvert<OrderInfoItems> {
  String? code;
  String? productCode;
  String? productTypeCode;
  String? productName;
  String? productDescription;
  dynamic productFileUrl;
  List<String>? productFileUrls;
  String? sourceType;
  dynamic infoJson;
  String? supplyPrice;
  String? eventCode;
  String? eventTypeCode;
  String? eventTitle;
  dynamic eventDescription;
  dynamic eventFileUrl;
  List<String>? eventFileUrls;
  int? num;
  int? totalPrice;
  int? discountsAmount;
  String? skuName;
  String? typeCode;
  int? returnAble;
  int? damagePrice;
  int? price;
  OrderInfoItemsAfterSale? afterSale;
  List<OrderInfoItemsCoupons>? coupons;
  dynamic eventAddress;
  dynamic eventLat;
  dynamic eventLng;
  int? status;
  dynamic finishMemo;
  int? balanceAmount;
  int? autoFinishTime;
  dynamic remarks;
  OrderInfoItemsOrderAfter? orderAfter;
  OrderInfoItemsLogisticsInfo? logisticsInfo;
  String? skuProperties;
  String? userProvinceCode;
  int? payPrice;
}

class OrderInfoItemsCoupons with JsonConvert<OrderInfoItemsCoupons> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? userCode;
  dynamic userNickname;
  String? eventCode;
  String? productCode;
  String? storeCode;
  String? customerOrderCode;
  int? isVisible;
  String? name;
  String? typeCode;
  int? startTime;
  int? endTime;
  int? value;
  String? operation;
  int? minPrice;
  int? typeCount;
  String? skuProperties;
  String? onshelfCode;
  dynamic batchCode;
  dynamic cartCode;
  dynamic type;
  String? typeCodeName;
  String? typeCodeEnum;
  String? operationEnum;
  int? valueYuan;
  String? statusStr;
}

class OrderInfoItemsAfterSale with JsonConvert<OrderInfoItemsAfterSale> {
  String? code;
  List<OrderInfoItemsAfterSaleEntity>? replys;
  int? createdTime;
  String? title;
  int? status;
  String? typeCode;
  String? description;
  String? url; // json List<String>
}

class OrderInfoItemsAfterSaleEntity
    with JsonConvert<OrderInfoItemsAfterSaleEntity> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? afterSaleCode;
  String? typeCode;
  String? userCode;
  OrderInfoItemsAfterSaleUser? user;
  String? content;
  dynamic url;
  String? typeCodeEnum;
  String? typeCodeName;
  List<String>? urls;
  List<OrderInfoItemsAfterSaleContentVars>? contentVars;
}

class OrderInfoItemsAfterSaleUser
    with JsonConvert<OrderInfoItemsAfterSaleUser> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? name;
  String? sex;
  String? phone;
  String? headimg;
  dynamic email;
  int? birthday;
  String? username;
  String? credentials;
  dynamic creatorId;
  String? sno;
  String? nickname;
  String? code;
  int? cityId;
  dynamic cityName;
  String? vip;
  String? creditD;
  String? creditS;
  String? lvD;
  String? lvS;
  int? ratio;
  int? sort;
  String? inviteCode;
  String? intro;
  String? locationName;
  String? locationAddr;
  double? lng;
  double? lat;
  int? dis;
  dynamic certList;
  dynamic bgUrl;
  dynamic bgFileUrls;
  int? score;
  dynamic commentTags;
  String? unionid;
  String? wxmlOpenId;
  String? appOpenId;
  String? jsapiOpenId;
  String? merchantType;
  int? smsRemind;
  int? promoter;
  String? promoterCode;
  String? principalId;
  String? nameWithNicknameWithPhone;
  String? nameWithPhone;
  String? mobile;
  String? nameWithNickname;
  String? principal;
  bool? disable;
  bool? enable;
  bool? locked;
}

class OrderInfoItemsAfterSaleContentVars
    with JsonConvert<OrderInfoItemsAfterSaleContentVars> {
  String? name;
  String? value;
  String? key;
}

class OrderInfoItemsOrderAfter with JsonConvert<OrderInfoItemsOrderAfter> {
  String? id;
  String? orderCode;
  int? isOfflinePay;
  int? retailPrice;
  int? sharePartnerBonus;
  int? causePartnerBonus;
  int? channelProductPrice;
  int? shareholderBonusPrice;
  int? consignorBonusPrice;
}

class OrderInfoItemsLogisticsInfo
    with JsonConvert<OrderInfoItemsLogisticsInfo> {
  String? isArrival;
  int? carriagePrice;
  String? tag;
  String? type;
  String? tips;
}

class OrderInfoProduct with JsonConvert<OrderInfoProduct> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? storeCode;
  OrderInfoProductStore? store;
  String? name;
  String? description;
  String? url;
  String? fileJson;
  int? price;
  dynamic unit;
  int? stock;
  int? numPerUser;
  String? typeCode;
  int? autoFinishTime;
  int? returnAble;
  int? autoDrawback;
  dynamic skuProperties;
  dynamic skuName;
  int? delayHours;
  List<OrderInfoProductSkus>? skus;
  int? startTime;
  int? endTime;
  String? sourceType;
  int? hidden;
  int? draft;
  int? isDraftReaded;
  List<dynamic>? variables;
  String? tagCode;
  dynamic tagName;
  int? autoAgent;
  int? agentNum;
  int? onshelfNum;
  bool? agented;
  dynamic currentAuditProductSub;
  dynamic logistictempCode;
  dynamic orderLogisticsTemple;
  int? agentUnreaded;
  List<dynamic>? categoryCodes;
  String? introduce;
  int? isLockSku;
  int? isLockInrewardBonus;
  int? createdUserId;
  dynamic createdUserName;
  int? sellOut;
  dynamic travelEventType;
  int? houseEventCount;
  dynamic estateProductInfo;
  dynamic autoPushEventParam;
  dynamic attach;
  dynamic extendInfo;
  int? sort;
  dynamic sourceAgentList;
  dynamic attachSpec;
  dynamic attachSpecList;
  String? sourceTypeName;
  String? sourceTypeEnum;
  String? returnAbleEnum;
  String? autoDrawbackEnum;
  String? autoAgentEnum;
  String? statusName;
  String? typeCodeEnum;
  int? priceYuan;
  OrderInfoProductFileJsonObj? fileJsonObj;
}

class OrderInfoProductStore with JsonConvert<OrderInfoProductStore> {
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
  dynamic channelType;
  dynamic reason;
  dynamic reasonUrl;
  String? merchantType;
  dynamic merchantTypeAudit;
  dynamic merchantTypeAuditTime;
  String? promoterId;
  dynamic promoterCT;
  OrderInfoProductStoreMerchantCity? merchantCity;
  dynamic merchantProvince;
  dynamic merchantArea;
  String? merchantCityId;
  String? name;
  String? shortName;
  String? phone;
  int? hiddenPhone;
  String? addr;
  String? bg;
  List<String>? bgUrls;
  dynamic openingTime;
  double? lng;
  double? lat;
  dynamic intro;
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
  dynamic favoritesUserId;
  int? nature;
  String? incharge;
  String? inchargePhone;
  String? headimg;
  dynamic docs;
  dynamic albumBg;
  int? certified;
  dynamic template;
  dynamic templates;
  int? offlinePayment;
  int? trial;
  dynamic trialET;
  int? trialMerchant;
  int? trialChannel;
  int? trialUltimate;
  int? trialDemotionMerchant;
  int? trialDemotionChannel;
  dynamic isLive;
  dynamic recordingUrl;
  String? liveDesc;
  int? cardNum;
  dynamic amapGeo;
  bool? eventNews;
  dynamic vr;
  dynamic userCode;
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

class OrderInfoProductStoreMerchantCity
    with JsonConvert<OrderInfoProductStoreMerchantCity> {
  String? id;
  String? code;
  dynamic pcode;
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

class OrderInfoProductSkus with JsonConvert<OrderInfoProductSkus> {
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
  dynamic productSpecs;
  int? weight;
  dynamic newsInfo;
  dynamic storeCode;
  dynamic newsId;
  int? sharePartnerBonus;
  int? causePartnerBonus;
  int? retailPrice;
  dynamic model;
  dynamic unit;
  dynamic material;
  dynamic otherJson;
  String? suggestedPriceYuan;
  String? damagePriceYuan;
  String? priceYuan;
}

class OrderInfoProductFileJsonObj
    with JsonConvert<OrderInfoProductFileJsonObj> {
  List<String>? illustration;
  List<String>? longPicture;
}
