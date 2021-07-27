import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///订单详情实体
class OrderInfoEntity with JsonConvert<OrderInfoEntity> {
  ///id
  late String id;

  ///code
  late String code;

  ///商品code
  late String storeCode;
  //
  late String onshelfStoreCode;
  late String userCode;
  late int status;
  late int totalPrice;
  late int carriage;
  late int count;
  late OrderInfoStore store;
  late OrderInfoOnshelfStore onshelfStore;
  late OrderInfoUser user;
  late String address;
  late String linkman;
  late String phone;
  late String addressType;
  late String customerOrderMemo;
  late int lng;
  late int lat;
  late int dueTime;
  late int beginTime;
  // late dynamic carriageBatchCode;
  late bool trackingNumberExist;
  late int endPayTime;
  late int createdTime;
  // late dynamic modifiedTime;
  late String payMode;
  late int startDeliveryTime;
  late int endDeliveryTime;
  late List<OrderInfoVariables> variables;
  late List<OrderInfoItems> items;
  late int isSigned;
  late int payStatus;
  late int startTime;
  late String eventAddress;
  late double eventLng;
  late double eventLat;
  late int payPrice;
  // late dynamic refUserCode;
  late String productCode;
  late OrderInfoProduct product;
  late String isSignedEnum;
}

class OrderInfoStore with JsonConvert<OrderInfoStore> {
  late String storeAddr;
  late String code;
  late List<String> bgUrls;
  late String storePhone;
  late double storeLat;
  late String name;
  late int id;
  late int userId;
  late double storeLng;
}

class OrderInfoOnshelfStore with JsonConvert<OrderInfoOnshelfStore> {
  late String code;
  late String phone;
  late List<String> bgUrls;
  late String name;
  late double onshelfStoreLng;
  late int id;
  late double onshelfStoreLat;
  late int userId;
  late String onshelfStoreAddr;
}

class OrderInfoUser with JsonConvert<OrderInfoUser> {
  late String headimg;
  late String phone;
  late String nickname;
  late int id;
}

class OrderInfoVariables with JsonConvert<OrderInfoVariables> {
  late String id;
  late String orderCode;
  late String keyName;
  late String value;
  late String keyNameEnum;
  late String keyNameName;
}

class OrderInfoItems with JsonConvert<OrderInfoItems> {
  late String code;
  late String productCode;
  late String productTypeCode;
  late String productName;
  // late dynamic productDescription;
  // late dynamic productFileUrl;
  late List<String> productFileUrls;
  late String sourceType;
  // late dynamic infoJson;
  late String supplyPrice;
  late String eventCode;
  late String eventTypeCode;
  late String eventTitle;
  // late dynamic eventDescription;
  // late dynamic eventFileUrl;
  late List<String> eventFileUrls;
  late int num;
  late int totalPrice;
  late int discountsAmount;
  late String skuName;
  late String typeCode;
  late int returnAble;
  late int damagePrice;
  late int price;
  // late dynamic afterSale;
  late List<OrderInfoItemsCoupons> coupons;
  // late dynamic eventAddress;
  // late dynamic eventLat;
  // late dynamic eventLng;
  late int status;
  // late dynamic finishMemo;
  late int balanceAmount;
  late int autoFinishTime;
  late int payPrice;
}

class OrderInfoItemsCoupons with JsonConvert<OrderInfoItemsCoupons> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String userCode;
  // late dynamic userNickname;
  late String eventCode;
  late String productCode;
  late String storeCode;
  late String customerOrderCode;
  late int isVisible;
  late String name;
  late String typeCode;
  late int startTime;
  late int endTime;
  late int value;
  late String operation;
  late int minPrice;
  late int typeCount;
  late String skuProperties;
  late String onshelfCode;
  // late dynamic batchCode;
  // late dynamic cartCode;
  late String typeCodeName;
  late String typeCodeEnum;
  late String operationEnum;
  late String statusStr;
  late int valueYuan;
}

class OrderInfoProduct with JsonConvert<OrderInfoProduct> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String storeCode;
  late OrderInfoProductStore store;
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
  late List<OrderInfoProductSkus> skus;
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
  late String sourceTypeEnum;
  late String returnAbleEnum;
  late String autoDrawbackEnum;
  late String autoAgentEnum;
  late String typeCodeEnum;
  late String sourceTypeName;
  late String statusName;
  late OrderInfoProductFileJsonObj fileJsonObj;
  late int priceYuan;
}

class OrderInfoProductStore with JsonConvert<OrderInfoProductStore> {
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
  late OrderInfoProductStoreMerchantCity merchantCity;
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
  late String natureName;
  late String statusName;
  late String hiddenPhoneSrc;
  late int official;
  late int ultimate;
  late int merchantTypeStatus;
  late int channelET;
  late int ultimateET;
  late int channel;
}

class OrderInfoProductStoreMerchantCity
    with JsonConvert<OrderInfoProductStoreMerchantCity> {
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

class OrderInfoProductSkus with JsonConvert<OrderInfoProductSkus> {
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
  late String priceYuan;
  late String suggestedPriceYuan;
  late String damagePriceYuan;
}

class OrderInfoProductFileJsonObj
    with JsonConvert<OrderInfoProductFileJsonObj> {
  late List<String> illustration;
  late List<String> longPicture;
}
