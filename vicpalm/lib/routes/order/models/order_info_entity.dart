import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///订单详情实体
class OrderInfoEntity with JsonConvert<OrderInfoEntity> {
  ///id
  String? id;

  ///订单编号
  String? code;

  ///商家code
  String? storeCode;

  ///上架商家code
  String? onshelfStoreCode;

  ///订单用户code
  String? userCode;

  ///订单状态
  int? status;

  ///总价
  int? totalPrice;

  ///运费
  int? carriage;

  ///总数
  int? count;

  ///商家信息
  OrderInfoStore? store;

  ///商家商家信息
  OrderInfoOnshelfStore? onshelfStore;

  ///用户信息
  OrderInfoUser? user;

  ///地址
  String address = '?';

  ///联系人
  String? linkman;

  ///联系电话
  String phone = '?';

  ///地址类型
  String? addressType;

  ///订单备注
  String? customerOrderMemo;

  ///经度
  int? lng;

  ///纬度
  int? lat;

  ///发货时间
  int? dueTime;

  ///下单时间
  int? beginTime;
  // dynamic? carriageBatchCode;
  ///跟踪号码存在?
  bool? trackingNumberExist;

  ///结束支付时间
  int? endPayTime;

  ///创建时间
  int? createdTime;

  // dynamic? modifiedTime;

  ///支付类型
  String? payMode;

  ///开始交货时间
  int? startDeliveryTime;

  ///结束交货时间
  int? endDeliveryTime;

  ///订单变量
  List<OrderInfoVariables>? variables;

  ///items
  List<OrderInfoItems>? items;

  ///？？？ 是否已经牵手？
  int? isSigned;

  ///支付状态
  int? payStatus;

  ///开始时间
  int? startTime;

  ///活动地址
  String? eventAddress;

  ///经纬度
  double? eventLng;

  ///经纬度
  double? eventLat;

  ///支付价格
  int? payPrice;
  // dynamic? refUserCode;

  ///产品code
  String? productCode;

  ///产品
  OrderInfoProduct? product;

  ///？？？
  String? isSignedEnum;
}

///商家信息
class OrderInfoStore with JsonConvert<OrderInfoStore> {
  ///商家地址
  String? storeAddr;

  ///商家编号
  String? code;

  ///商家图片
  List<String>? bgUrls;

  ///商家号码
  String? storePhone;

  ///经纬度
  double? storeLat;

  ///商家名称
  String? name;

  ///商家id
  int? id;

  ///商户用户id
  int? userId;

  ///经纬度
  double? storeLng;
}

///上架商家信息
class OrderInfoOnshelfStore with JsonConvert<OrderInfoOnshelfStore> {
  ///商家编号
  String? code;

  ///商家号码
  String phone = '?';

  ///商家图片
  List<String>? bgUrls;

  ///商家名称
  String? name;

  ///经纬度
  double? onshelfStoreLng;

  ///商家id
  int? id;

  ///经纬度
  double? onshelfStoreLat;

  ///商户用户id
  int? userId;

  ///上架店铺地址
  String? onshelfStoreAddr;
}

///用户信息
class OrderInfoUser with JsonConvert<OrderInfoUser> {
  ///用户头像
  String headimg = '?';

  ///用户电话
  String phone = '?';

  ///用户昵称
  String nickname = '?';

  ///用户Id
  int? id;
}

///订单关系人（谁分享出来的）
class OrderInfoVariables with JsonConvert<OrderInfoVariables> {
  ///ID
  String? id;

  ///订单code
  String? orderCode;

  ///关系人名
  String? keyName;

  ///值
  String? value;

  ///关系code
  String? keyNameEnum;

  ///关系名
  String? keyNameName;
}

///
class OrderInfoItems with JsonConvert<OrderInfoItems> {
  ///子订单号
  String? code;

  ///货源类型
  String? productCode;

  ///货源类型
  String? productTypeCode;

  ///货源名称
  String? productName;
  // dynamic? productDescription;
  // dynamic? productFileUrl;
  ///货源图片
  List<String>? productFileUrls;

  ///货源类型
  String? sourceType;
  // dynamic? infoJson;

  ///
  String? supplyPrice;

  ///活动code
  String? eventCode;

  ///活动类型
  String? eventTypeCode;

  ///活动标题
  String? eventTitle;
  // dynamic? eventDescription;
  // dynamic? eventFileUrl;

  ///活动图片
  List<String>? eventFileUrls;

  ///数量
  int? num;

  ///价格
  int? totalPrice;

  ///折扣金额
  int? discountsAmount;

  ///SKU名
  String? skuName;

  ///类型
  String? typeCode;

  ///
  int? returnAble;

  ///
  int? damagePrice;

  ///
  int? price;
  dynamic? afterSale;

  ///
  List<OrderInfoItemsCoupons>? coupons;
  // dynamic? eventAddress;
  // dynamic? eventLat;
  // dynamic? eventLng;
  ///
  int? status;
  // dynamic? finishMemo;
  ///
  int? balanceAmount;

  ///
  int? autoFinishTime;

  ///
  int? payPrice;

  /// 用在房地产地址
  String? eventAddress;

  /// 用在房地产地址经度
  int? eventLng;

  /// 房地产纬度
  int? eventLat;
}

///
class OrderInfoItemsCoupons with JsonConvert<OrderInfoItemsCoupons> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? userCode;
  // dynamic? userNickname;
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
  // dynamic? batchCode;
  // dynamic? cartCode;
  String? typeCodeName;
  String? typeCodeEnum;
  String? operationEnum;
  String? statusStr;
  int? valueYuan;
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
  // dynamic? description;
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
  List<OrderInfoProductSkus>? skus;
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
  String? sourceTypeEnum;
  String? returnAbleEnum;
  String? autoDrawbackEnum;
  String? autoAgentEnum;
  String? typeCodeEnum;
  String? sourceTypeName;
  String? statusName;
  OrderInfoProductFileJsonObj? fileJsonObj;
  int? priceYuan;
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
  // dynamic? channelType;
  // dynamic? reason;
  // dynamic? reasonUrl;
  String? merchantType;
  // dynamic? merchantTypeAudit;
  // dynamic? merchantTypeAuditTime;
  String? promoterId;
  int? promoterCT;
  OrderInfoProductStoreMerchantCity? merchantCity;
  // dynamic? merchantProvince;
  // dynamic? merchantArea;
  String? merchantCityId;
  String? name;
  String? shortName;
  String phone = '?';
  int? hiddenPhone;
  String? addr;
  String? bg;
  List<String>? bgUrls;
  // dynamic? openingTime;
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
  String? natureName;
  String? statusName;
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
  // dynamic? productSpecs;
  int? weight;
  // dynamic? newsInfo;
  // dynamic? storeCode;
  // dynamic? newsId;
  int? sharePartnerBonus;
  int? causePartnerBonus;
  String? priceYuan;
  String? suggestedPriceYuan;
  String? damagePriceYuan;
}

class OrderInfoProductFileJsonObj
    with JsonConvert<OrderInfoProductFileJsonObj> {
  List<String>? illustration;
  List<String>? longPicture;
}
