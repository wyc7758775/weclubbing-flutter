import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class MerchantInfoResponseData with JsonConvert<MerchantInfoResponseData> {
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
  MerchantInfoResponseDataMerchantCity? merchantCity;

  // dynamic? merchantProvince;
  // dynamic? merchantArea;
  String? merchantCityId;
  String? name;

  // dynamic? shortName;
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
  List<String>? docs;
  List<String>? albumBg;
  int? certified;

  // dynamic? template;
  List<MerchantInfoResponseDataTemplates>? templates;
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
  int? official;
  int? statusAudit;

  // dynamic? statusReason;
  int? headimgAudit;

  // dynamic? headimgReason;
  int? bgAudit;

  // dynamic? bgReason;
  int? nameAudit;

  // dynamic? nameReason;
  int? shortNameAudit;

  // dynamic? shortNameReason;
  int? tagCodeAudit;

  // dynamic? tagCodeReason;
  int? addrAudit;

  // dynamic? addrReason;
  int? inchargeAudit;

  // dynamic? inchargeReason;
  int? inchargePhoneAudit;

  // dynamic? inchargePhoneReason;
  int? docsAudit;

  // dynamic? docsReason;
  int? phoneAudit;

  // dynamic? phoneReason;
  int? albumBgAudit;

  // dynamic? albumBgReason;
  int? natureAudit;

  // dynamic? natureReason;
  int? introAudit;

  // dynamic? introReason;
  // dynamic? mineBg;
  String? headimgSrc;
  String? nameSrc;

  // dynamic? shortNameSrc;
  String? tagCodeSrc;
  String? addrSrc;
  String? inchargeSrc;
  String? inchargePhoneSrc;

  // dynamic? bgUrlsSrc;
  List<String>? docsSrc;

  // dynamic? phoneSrc;
  List<String>? albumBgSrc;
  int? natureSrc;

  // dynamic? introSrc;
  // dynamic? openingTimeSrc;
  String? tagNameSrc;
  String? tagCodeBigSrc;
  String? tagNameBigSrc;
  double? lngSrc;
  double? latSrc;
  String? merchantCityIdSrc;

  // dynamic? app;
  // List<MerchantInfoResponseDataServices>? services;
  // List<MerchantInfoResponseDataCheckProducts>? checkProducts;
  // List<MerchantInfoResponseDataProducts>? products;

  // dynamic? mainStoreCode;
  int? dataStatus;
  String? natureName;
  String? statusName;
  String? hiddenPhoneSrc;
  int? ultimate;
  int? merchantTypeStatus;
  int? channelET;
  int? ultimateET;
  int? channel;
}

class MerchantInfoResponseDataMerchantCity
    with JsonConvert<MerchantInfoResponseDataMerchantCity> {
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

class MerchantInfoResponseDataTemplates
    with JsonConvert<MerchantInfoResponseDataTemplates> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? templateCode;
  String? templateName;

  // dynamic? tagCode;
  int? free;
// dynamic? wxmlAppId;
// dynamic? wxmlPage;
// dynamic? h5Url;
}

class MerchantInfoResponseDataServices
    with JsonConvert<MerchantInfoResponseDataServices> {
  String? id;
  int? status;
  String? accountType;
  String? account;
  String? serviceCode;
  String? serviceName;
  int? timeST;
  int? timeET;
  int? timeCheck;
  String? timeUnit;
  int? timeSum;
  int? timeUsed;
  int? timeRest;
}

class MerchantInfoResponseDataCheckProducts
    with JsonConvert<MerchantInfoResponseDataCheckProducts> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? type;
  String? code;
  String? name;
  String? description;
  int? checkHas;
  String? checkTips;
}

class MerchantInfoResponseDataProducts
    with JsonConvert<MerchantInfoResponseDataProducts> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? type;
  String? code;
  String? name;
  String? description;
  int? checkHas;
  String? checkTips;
}
