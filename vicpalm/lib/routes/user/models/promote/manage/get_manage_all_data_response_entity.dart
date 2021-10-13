import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 获取推广管理总的数据
class GetManageAllDataResponseEntity
    with JsonConvert<GetManageAllDataResponseEntity> {
  /// 获取我的个人代理信息
  GetAgentPartnerStatusResponseData? agentPartnerStatus;

  /// 获取推广人城市列表
  List<GetPromoterRelationCityListResponseData>? promoterRelationCityList;

  /// 获取用户统计信息
  GetPromoterRelationUserInfoResponseData? promoterRelationUserInfo;

  /// 获取用户推广企业列表
  List<GetPromoterRelationTagListResponseData>? promoterRelationTagList;

  /// 获取用户已推广的分类
  int? promoterRelationMerchantCount;
}

/// 获取我的个人代理信息
class GetAgentPartnerStatusResponseData
    with JsonConvert<GetAgentPartnerStatusResponseData> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? userId;
  dynamic? license;
  dynamic? idCardFront;
  dynamic? idCardBack;
  dynamic? openingPermit;
  dynamic? description;
  int? fixed;
  dynamic? url;
  int? timeModel;
  int? fixedStar;
  int? relationAbleCheck;
  int? userStatus;
  String? userName;
  int? yearCount;
  int? minYearCount;
  int? minYearCountModel;
  int? feeSum;
  int? minFeeSum;
  int? yearCountModel;
  int? feeSumModel;
  int? countPromoter;
  int? countPromoterLower;
  int? countPromoterLowerUnder;
  int? countStarPartner;
  int? minCountStarPartner;
  int? relationAbleCountGold;
  int? relationAbleCountAgent;
  int? relationAbleStatusAgent;
  String? model;
  dynamic? waitST;
  int? promoter;
  String? promoterCode;
  int? promoterTime;
  int? promoterIncomeWaitST;
  bool? relationAble;
  int? star;
  bool? agentSettleAble;
  bool? userEnable;
  bool? incomeWaitAble;
  bool? upgradeAble;
}

/// 获取获取推广人城市列表
class GetPromoterRelationCityListResponseData
    with JsonConvert<GetPromoterRelationCityListResponseData> {
  String? id;
  String? code;
  dynamic? pcode;
  String? name;
  String? cityCode;
  int? agentUserId;
  dynamic? agentUserName;
  int? sort;
  double? lng;
  double? lat;
  int? tid;
  String? orderCode;
  String? pcodeStr;
}

/// 获取用户统计信息
class GetPromoterRelationUserInfoResponseData
    with JsonConvert<GetPromoterRelationUserInfoResponseData> {
  GetPromoterRelationUserInfoResponseDataIncome? income;
  GetPromoterRelationUserInfoResponseDataMerchant? merchant;
}

///
class GetPromoterRelationUserInfoResponseDataIncome
    with JsonConvert<GetPromoterRelationUserInfoResponseDataIncome> {
  int? sum;
  int? sumYear;
  int? sumQuarter;
  int? sumMonth;
  int? sumOther;
  int? sumMine;
  int? sumYearMine;
  int? sumQuarterMine;
  int? sumMonthMine;
  int? sumOtherMine;
}

///
class GetPromoterRelationUserInfoResponseDataMerchant
    with JsonConvert<GetPromoterRelationUserInfoResponseDataMerchant> {
  int? count;
  int? countYear;
  int? countQuarter;
  int? countMonth;
  int? countOther;
  int? countMine;
  int? countYearMine;
  int? countQuarterMine;
  int? countMonthMine;
  int? countOtherMine;
}

/// 获取用户推广企业列表
class GetPromoterRelationTagListResponseData
    with JsonConvert<GetPromoterRelationTagListResponseData> {
  dynamic? id;
  String? code;
  int? status;
  String? name;
  dynamic? fullNames;
  int? sort;
  dynamic? icon;
  dynamic? icons;
  int? needAudited;
  int? isDefault;
  dynamic? template;
  int? income;
  int? outcome;
  dynamic? subs;
  int? level;
}

/// 获取用户已推广的分类
class GetPromoterRelationMerchantCountResponseEntity
    with JsonConvert<GetPromoterRelationMerchantCountResponseEntity> {
  bool? result;
  String? resultCode;
  String? message;
  int? data;
}
