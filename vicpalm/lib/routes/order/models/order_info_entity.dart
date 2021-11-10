import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///订单详情实体
class OrderInfoEntity with JsonConvert<OrderInfoEntity> {
  ///id
  late String id;

  ///订单编号
  late String code;

  ///商家code
  late String storeCode;

  ///上架商家code
  late String? onshelfStoreCode;

  ///订单用户code
  late String userCode;

  ///订单状态
  late int status;

  ///总价
  late int totalPrice;

  ///运费
  late int carriage;

  ///总数
  late int count;

  ///商家信息
  late OrderInfoStore? store;

  ///商家商家信息
  late OrderInfoOnshelfStore? onshelfStore;

  ///用户信息
  late OrderInfoUser user;

  ///地址
  late String address = '';

  ///联系人
  late String linkman;

  ///联系电话
  late String phone = '';

  ///地址类型
  late String addressType;

  ///订单备注
  late String customerOrderMemo;

  ///经度
  late int lng;

  ///纬度
  late int lat;

  ///发货时间
  late int dueTime;

  ///下单时间
  late int beginTime;
  // late dynamic carriageBatchCode;
  ///跟踪号码存在???
  late bool trackingNumberExist;

  ///结束支付时间
  late int endPayTime;

  ///创建时间
  late int createdTime;

  // late dynamic modifiedTime;

  ///支付类型
  late String payMode;

  ///开始交货时间
  late int startDeliveryTime;

  ///结束交货时间
  late int endDeliveryTime;

  ///订单变量
  late List<OrderInfoVariables> variables;

  ///items
  late List<OrderInfoItems> items;

  ///？？？ 是否已经牵手？
  late int isSigned;

  ///支付状态
  late int payStatus;

  ///开始时间
  late int startTime;

  ///活动地址
  late String eventAddress;

  ///经纬度
  late double eventLng;

  ///经纬度
  late double eventLat;

  ///支付价格
  late int payPrice;
  // late dynamic refUserCode;

  ///产品code
  late String productCode;

  ///产品
  late OrderInfoProduct product;

  ///？？？
  late String isSignedEnum;
}

///商家信息
class OrderInfoStore with JsonConvert<OrderInfoStore> {
  ///商家地址
  late String storeAddr;

  ///商家编号
  late String code;

  ///商家图片
  late List<String> bgUrls;

  ///商家号码
  late String storePhone;

  ///经纬度
  late double storeLat;

  ///商家名称
  late String name;

  ///商家id
  late int id;

  ///商户用户id
  late int userId;

  ///经纬度
  late double storeLng;
}

///上架商家信息
class OrderInfoOnshelfStore with JsonConvert<OrderInfoOnshelfStore> {
  ///商家编号
  late String code;

  ///商家号码
  late String phone = '';

  ///商家图片
  late List<String> bgUrls;

  ///商家名称
  late String name;

  ///经纬度
  late double onshelfStoreLng;

  ///商家id
  late int id;

  ///经纬度
  late double onshelfStoreLat;

  ///商户用户id
  late int userId;

  ///上架店铺地址
  late String onshelfStoreAddr;
}

///用户信息
class OrderInfoUser with JsonConvert<OrderInfoUser> {
  ///用户头像
  late String headimg = '';

  ///用户电话
  late String phone = '';

  ///用户昵称
  late String nickname = '';

  ///用户Id
  late int id;
}

///订单关系人（谁分享出来的）
class OrderInfoVariables with JsonConvert<OrderInfoVariables> {
  ///ID
  late String id;

  ///订单code
  late String orderCode;

  ///关系人名
  late String keyName;

  ///值
  late String value;

  ///关系code
  late String keyNameEnum;

  ///关系名
  late String keyNameName;
}

///
class OrderInfoItems with JsonConvert<OrderInfoItems> {
  ///子订单号
  late String code;

  ///货源类型
  late String productCode;

  ///货源类型
  late String productTypeCode;

  ///货源名称
  late String productName;
  // late dynamic productDescription;
  // late dynamic productFileUrl;
  ///货源图片
  late List<String> productFileUrls;

  ///货源类型
  late String sourceType;
  // late dynamic infoJson;

  ///
  late String supplyPrice;

  ///活动code
  late String eventCode;

  ///活动类型
  late String eventTypeCode;

  ///活动标题
  late String eventTitle;
  // late dynamic eventDescription;
  // late dynamic eventFileUrl;

  ///活动图片
  late List<String> eventFileUrls;

  ///数量
  late int num;

  ///价格
  late int totalPrice;

  ///折扣金额
  late int discountsAmount;

  ///SKU名
  late String skuName;

  ///类型
  late String typeCode;

  ///
  late int returnAble;

  ///
  late int damagePrice;

  ///
  late int price;
  late dynamic afterSale;

  ///
  late List<OrderInfoItemsCoupons> coupons;
  // late dynamic eventAddress;
  // late dynamic eventLat;
  // late dynamic eventLng;
  ///
  late int status;
  // late dynamic finishMemo;
  ///
  late int balanceAmount;

  ///
  late int autoFinishTime;

  ///
  late int payPrice;

  /// 用在房地产地址
  late String? eventAddress;

  /// 用在房地产地址经度
  late int? eventLng;

  /// 房地产纬度
  late int? eventLat;
}

///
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
  late String phone = '';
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
