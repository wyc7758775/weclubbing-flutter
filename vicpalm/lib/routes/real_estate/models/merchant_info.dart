import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///  企业详情实体
class MerchantInfo with JsonConvert<MerchantInfo> {
  MerchantInfoMerchant? merchant;
  int? haveEvents;
  String? role;
  String? userCode;
  dynamic? app;
  String? mainStoreCode;
  String? isShowIntegralMall;
}

class MerchantInfoMerchant with JsonConvert<MerchantInfoMerchant> {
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
  dynamic? promoterCT;
  MerchantInfoMerchantMerchantCity? merchantCity;
  dynamic? merchantProvince;
  dynamic? merchantArea;
  String? merchantCityId;

  ///  名字
  String? name;
  String? shortName;
  String? phone;
  int? hiddenPhone;
  String? addr;
  String? bg;

  ///  头像
  List<String>? bgUrls;
  dynamic? openingTime;
  double? lng;
  double? lat;

  ///  企业简介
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

  ///  经营行业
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
  String? favoritesUserId;
  int? nature;
  String? incharge;

  ///  电话
  String? inchargePhone;
  String? headimg;
  List<String>? docs;

  ///  轮播图
  List<String>? albumBg;
  int? certified;
  MerchantInfoMerchantTemplate? template;
  List<MerchantInfoMerchantTemplates>? templates;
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
  String? liveDesc;
  int? cardNum;
  dynamic? amapGeo;
  bool? eventNews;
  String? vr;
  dynamic? userCode;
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

class MerchantInfoMerchantMerchantCity
    with JsonConvert<MerchantInfoMerchantMerchantCity> {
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

class MerchantInfoMerchantTemplate
    with JsonConvert<MerchantInfoMerchantTemplate> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? templateCode;
  String? templateName;
  dynamic? tagCode;
  int? free;
  dynamic? wxmlAppId;
  dynamic? wxmlPage;
  dynamic? h5Url;
}

class MerchantInfoMerchantTemplates
    with JsonConvert<MerchantInfoMerchantTemplates> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? templateCode;
  String? templateName;
  dynamic? tagCode;
  int? free;
  dynamic? wxmlAppId;
  dynamic? wxmlPage;
  dynamic? h5Url;
}
