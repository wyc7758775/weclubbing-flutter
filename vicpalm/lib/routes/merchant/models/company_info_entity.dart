import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 企业详情
class CompanyInfo with JsonConvert<CompanyInfo> {
  CompanyInfoMerchant? merchant;
  late int haveEvents;
  late String role; // role  0 代表合伙人  1 代表事业合伙人 2代表是企业主。-1代表没有身份
  late String userCode;
  late dynamic app;
  late dynamic mainStoreCode;
  List<CompanyInfoConfig>? companyInfoConfig;
  late CompanyStatus companyStatus;
  late List<CompanyNewsType> companyNewsTypes;
  late CompanyGoodsType companyGoodsType;
}

/// 企业商品分类
class CompanyGoodsType with JsonConvert<CompanyGoodsType> {
  late List<CompanyGoodsTypeList> typeList;
  late int otherCount;
  late int allCount;
}

class CompanyGoodsTypeList with JsonConvert<CompanyGoodsTypeList> {
  late String code;
  late String name;
  late int count;
}

///企业动态分类列表
// class CompanyNewsType with JsonConvert<CompanyNewsType>{
// 	late String id;
// 	late String type;
// 	late String typeName;
// 	late int sort;
// 	late dynamic tagCode;
// }

class CompanyNewsType with JsonConvert<CompanyNewsType> {
  late String id;
  late String type;
  late String typeName;
  late int sort;
  late String tagCode;
}

class CompanyStatus with JsonConvert<CompanyStatus> {
  late String password;
  late int official;
  late int officialNewsCount;
  late int staffingCount;
  late int newsCount;
  late int live;
  late int isPrivate;
  late int eventCount;
  late int alltypesEventCount;
  late int productCount;
  late int baseProductCount;
  late int product;
  late int staffing;
  late int news;
  late int alltypesEvent;
  late int event;
}

/// 企业配置
class CompanyInfoConfig with JsonConvert<CompanyInfoConfig> {
  late String id;
  late String type;
  late String code;
  late String name;
  late String value;
}

class CompanyInfoMerchant with JsonConvert<CompanyInfoMerchant> {
  late String id;
  int? followCount;

  /// 关注人数
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late String userId;
  late String checkInType;
  late int checkInFee;
  late int checkInST;
  late int checkInET;
  late dynamic channelType;
  late dynamic reason;
  late dynamic reasonUrl;
  late String merchantType;
  late dynamic merchantTypeAudit;
  late dynamic merchantTypeAuditTime;
  late String promoterId;
  late int promoterCT;
  late CompanyInfoMerchantMerchantCity merchantCity;
  late dynamic merchantProvince;
  late dynamic merchantArea;
  late String merchantCityId;
  late String name;
  late String shortName;
  late String phone;
  late int hiddenPhone;
  late String addr;
  late String bg;
  late List<String> bgUrls;
  late dynamic openingTime;
  late double lng;
  late double lat;
  String? intro;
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
  late dynamic favoritesUserId;
  late int nature;
  late String incharge;
  late String inchargePhone;
  late String headimg;
  late List<String> docs;
  late List<String> albumBg;
  late int certified;
  late CompanyInfoMerchantTemplate template;
  late List<CompanyInfoMerchantTemplates> templates;
  late int offlinePayment;
  late int trial;
  late dynamic trialET;
  late int trialMerchant;
  late int trialChannel;
  late int trialUltimate;
  late int trialDemotionMerchant;
  late int trialDemotionChannel;
  late dynamic isLive;
  late dynamic recordingUrl;
  late int cardNum;
  late dynamic amapGeo;
  late bool eventNews;
  late dynamic vr;
  late String statusName;
  late String natureName;
  late String hiddenPhoneSrc;
  late int ultimate;
  late int merchantTypeStatus;
  late int channelET;
  late int ultimateET;
  late int channel;
}

class CompanyInfoMerchantMerchantCity
    with JsonConvert<CompanyInfoMerchantMerchantCity> {
  late String id;
  late String code;
  late dynamic pcode;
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

class CompanyInfoMerchantTemplate
    with JsonConvert<CompanyInfoMerchantTemplate> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String templateCode;
  late String templateName;
  late dynamic tagCode;
  late int free;
  late dynamic wxmlAppId;
  late dynamic wxmlPage;
  late dynamic h5Url;
}

class CompanyInfoMerchantTemplates
    with JsonConvert<CompanyInfoMerchantTemplates> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String templateCode;
  late String templateName;
  late dynamic tagCode;
  late int free;
  late dynamic wxmlAppId;
  late dynamic wxmlPage;
  late dynamic h5Url;
}
