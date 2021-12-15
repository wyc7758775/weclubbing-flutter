import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class MerchantInfoResponseData with JsonConvert<MerchantInfoResponseData> {
  int? checkInET;
  String? reason;
  dynamic mineBg;
  String? tagCode;
  String? userPhone;
  int? channel;
  int? hotRankProvince;
  String? mainStoreCode;
  String? inchargePhoneReason;
  int? docsAudit;
  int? inchargeAudit;
  int? hotRankLocal;
  List<String>? docs;
  String? merchantCityId;
  int? merchantTypeStatus;
  int? checkInFee;
  int? createdTime;
  String? id;
  double? latSrc;
  String? addrReason;
  String? app;
  double? lng;
  String? phoneSrc;
  int? tagCodeAudit;
  int? bgAudit;
  dynamic tagTemplate;
  String? tagNameBigSrc;
  String? natureName;
  int? dataStatus;
  String? userNickname;
  String? promoterId;
  dynamic amapGeo;
  int? statusAudit;
  String? phone;
  List<String>? albumBg;
  String? incharge;
  String? shortName;
  int? hiddenPhone;
  int? status;
  dynamic template;
  String? bg;
  String? openingTime;
  int? trialMerchant;
  String? albumBgReason;
  int? trialUltimate;
  int? hot;
  int? lookEachOther;
  String? userCode;
  int? addrAudit;
  bool? eventNews;
  int? cardNum;
  String? statusName;
  int? tagRankCountry;
  int? certified;
  int? headimgAudit;
  String? merchantProvince;
  int? trialDemotionChannel;
  String? introSrc;
  String? userId;
  int? hotRankCountry;
  String? headimgSrc;
  String? nameReason;
  String? merchantTypeAuditTime;
  String? checkInType;
  String? openingTimeSrc;
  int? modifiedTime;
  dynamic merchantArea;
  String? merchantCityIdSrc;
  String? phoneReason;
  String? headimg;
  int? introAudit;
  int? official;
  String? channelType;
  int? trial;
  String? reasonUrl;
  String? inchargePhoneSrc;
  dynamic isLive;
  dynamic statusReason;
  int? natureSrc;
  dynamic trialET;
  String? bgReason;
  String? intro;
  String? tagCodeSrc;
  int? isFavorites;
  String? natureReason;
  int? trialDemotionMerchant;
  double? lat;
  String? addrSrc;
  int? ultimate;
  List<String>? docsSrc;
  int? trialChannel;
  int? shortNameAudit;
  String? shortNameReason;
  int? phoneAudit;
  String? tagCodeBigSrc;
  int? ultimateET;
  String? bgUrlsSrc;
  String? recordingUrl;
  String? name;
  dynamic vr;
  List<String>? albumBgSrc;
  String? code;
  double? distance;
  int? hidden;
  List<String>? bgUrls;
  String? tagCodeReason;
  int? channelET;
  int? checkInST;
  String? tagNameBig;
  dynamic favoritesUserId;
  int? tagRankProvince;
  String? shortNameSrc;
  String? docsReason;
  int? natureAudit;
  String? addr;
  String? merchantType;
  int? albumBgAudit;
  String? hiddenPhoneSrc;
  String? headimgReason;
  int? promoterCT;
  String? liveDesc;
  int? nature;
  String? inchargeSrc;
  dynamic merchantTypeAudit;
  String? tagName;
  String? userName;
  int? inchargePhoneAudit;
  String? tagCodeBig;
  String? userHeadimg;
  String? introReason;
  int? tagRankLocal;
  String? inchargePhone;
  int? nameAudit;
  double? lngSrc;
  String? tagNameSrc;
  int? offlinePayment;
  String? inchargeReason;
  String? nameSrc;

  MerchantInfoResponseDataMerchantCity? merchantCity;
  // List<MerchantInfoResponseDataTemplates>? templates;
  // List<MerchantInfoResponseDataServices>? services;
  // List<MerchantInfoResponseDataCheckProducts>? checkProducts;
  // List<MerchantInfoResponseDataProducts>? products;
}

class MerchantInfoResponseDataMerchantCity
    with JsonConvert<MerchantInfoResponseDataMerchantCity> {
  String? id;
  String? code;

  String? pcode;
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

  String? tagCode;
  int? free;
  String? wxmlAppId;
  String? wxmlPage;
  String? h5Url;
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
