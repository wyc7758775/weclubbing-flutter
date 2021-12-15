import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 企业详情
class CompanyInfo with JsonConvert<CompanyInfo> {
  CompanyInfoMerchant? merchant;
  int? haveEvents;
  String? role; // role  0 代表合伙人  1 代表事业合伙人 2代表是企业主。-1代表没有身份
  String? userCode;
  dynamic app;
  String? mainStoreCode;
  List<CompanyInfoConfig>? companyInfoConfig;
  CompanyStatus? companyStatus;
  List<CompanyNewsType>? companyNewsTypes;
  CompanyGoodsType? companyGoodsType;
}

/// 企业商品分类
class CompanyGoodsType with JsonConvert<CompanyGoodsType> {
  List<CompanyGoodsTypeList> typeList = [];
  int? otherCount;
  int? allCount;
}

class CompanyGoodsTypeList with JsonConvert<CompanyGoodsTypeList> {
  String? code;
  String? name;
  int? count;
}

///企业动态分类列表
// class CompanyNewsType with JsonConvert<CompanyNewsType>{
// 	String? id;
// 	String? type;
// 	String? typeName;
// 	int? sort;
// 	dynamic tagCode;
// }

class CompanyNewsType with JsonConvert<CompanyNewsType> {
  String? id;
  String? type;
  String? typeName;
  int? sort;
  String? tagCode;
}

class CompanyStatus with JsonConvert<CompanyStatus> {
  String? password;
  int? official;
  int? officialNewsCount;
  int? staffingCount;
  int? newsCount;
  int? live;
  int? isPrivate;
  int? eventCount;
  int? alltypesEventCount;
  int? productCount;
  int? baseProductCount;
  int? product;
  int? staffing;
  int? news;
  int? alltypesEvent;
  int? event;
}

/// 企业配置
class CompanyInfoConfig with JsonConvert<CompanyInfoConfig> {
  String? id;
  String? type;
  String? code;
  String? name;
  String? value;
}

class CompanyInfoMerchant with JsonConvert<CompanyInfoMerchant> {
  String? id;
  int? followCount;

  /// 关注人数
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
  int? promoterCT;
  CompanyInfoMerchantMerchantCity? merchantCity;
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
  dynamic favoritesUserId;
  int? nature;
  String? incharge;
  String? inchargePhone;
  String? headimg;
  List<String>? docs;
  List<String>? albumBg;
  int? certified;
  CompanyInfoMerchantTemplates? template;
  List<CompanyInfoMerchantTemplates>? templates;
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
  int? cardNum;
  dynamic amapGeo;
  bool? eventNews;
  dynamic vr;
  String? statusName;
  String? natureName;
  String? hiddenPhoneSrc;
  int? ultimate;
  int? merchantTypeStatus;
  int? channelET;
  int? ultimateET;
  int? channel;
}

class CompanyInfoMerchantMerchantCity
    with JsonConvert<CompanyInfoMerchantMerchantCity> {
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

class CompanyInfoMerchantTemplate
    with JsonConvert<CompanyInfoMerchantTemplate> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? templateCode;
  String? templateName;
  dynamic tagCode;
  int? free;
  dynamic wxmlAppId;
  dynamic wxmlPage;
  dynamic h5Url;
}

class CompanyInfoMerchantTemplates
    with JsonConvert<CompanyInfoMerchantTemplates> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? templateCode;
  String? templateName;
  dynamic tagCode;
  int? free;
  dynamic wxmlAppId;
  dynamic wxmlPage;
  dynamic h5Url;
}
