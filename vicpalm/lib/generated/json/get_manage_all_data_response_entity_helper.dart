import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_manage_all_data_response_entity.dart';

getManageAllDataResponseEntityFromJson(
    GetManageAllDataResponseEntity data, Map<String, dynamic> json) {
  if (json['agentPartnerStatus'] != null) {
    data.agentPartnerStatus = GetAgentPartnerStatusResponseData()
        .fromJson(json['agentPartnerStatus']);
  }
  if (json['promoterRelationCityList'] != null) {
    data.promoterRelationCityList = (json['promoterRelationCityList'] as List)
        .map((v) => GetPromoterRelationCityListResponseData().fromJson(v))
        .toList();
  }
  if (json['promoterRelationUserInfo'] != null) {
    data.promoterRelationUserInfo = GetPromoterRelationUserInfoResponseData()
        .fromJson(json['promoterRelationUserInfo']);
  }
  if (json['promoterRelationTagList'] != null) {
    data.promoterRelationTagList = (json['promoterRelationTagList'] as List)
        .map((v) => GetPromoterRelationTagListResponseData().fromJson(v))
        .toList();
  }
  if (json['promoterRelationMerchantCount'] != null) {
    data.promoterRelationMerchantCount =
        json['promoterRelationMerchantCount'] is String
            ? int.tryParse(json['promoterRelationMerchantCount'])
            : json['promoterRelationMerchantCount'].toInt();
  }
  return data;
}

Map<String, dynamic> getManageAllDataResponseEntityToJson(
    GetManageAllDataResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['agentPartnerStatus'] = entity.agentPartnerStatus?.toJson();
  data['promoterRelationCityList'] =
      entity.promoterRelationCityList?.map((v) => v.toJson())?.toList();
  data['promoterRelationUserInfo'] = entity.promoterRelationUserInfo?.toJson();
  data['promoterRelationTagList'] =
      entity.promoterRelationTagList?.map((v) => v.toJson())?.toList();
  data['promoterRelationMerchantCount'] = entity.promoterRelationMerchantCount;
  return data;
}

getAgentPartnerStatusResponseDataFromJson(
    GetAgentPartnerStatusResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['license'] != null) {
    data.license = json['license'];
  }
  if (json['idCardFront'] != null) {
    data.idCardFront = json['idCardFront'];
  }
  if (json['idCardBack'] != null) {
    data.idCardBack = json['idCardBack'];
  }
  if (json['openingPermit'] != null) {
    data.openingPermit = json['openingPermit'];
  }
  if (json['description'] != null) {
    data.description = json['description'];
  }
  if (json['fixed'] != null) {
    data.fixed = json['fixed'] is String
        ? int.tryParse(json['fixed'])
        : json['fixed'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'];
  }
  if (json['timeModel'] != null) {
    data.timeModel = json['timeModel'] is String
        ? int.tryParse(json['timeModel'])
        : json['timeModel'].toInt();
  }
  if (json['fixedStar'] != null) {
    data.fixedStar = json['fixedStar'] is String
        ? int.tryParse(json['fixedStar'])
        : json['fixedStar'].toInt();
  }
  if (json['relationAbleCheck'] != null) {
    data.relationAbleCheck = json['relationAbleCheck'] is String
        ? int.tryParse(json['relationAbleCheck'])
        : json['relationAbleCheck'].toInt();
  }
  if (json['userStatus'] != null) {
    data.userStatus = json['userStatus'] is String
        ? int.tryParse(json['userStatus'])
        : json['userStatus'].toInt();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['yearCount'] != null) {
    data.yearCount = json['yearCount'] is String
        ? int.tryParse(json['yearCount'])
        : json['yearCount'].toInt();
  }
  if (json['minYearCount'] != null) {
    data.minYearCount = json['minYearCount'] is String
        ? int.tryParse(json['minYearCount'])
        : json['minYearCount'].toInt();
  }
  if (json['minYearCountModel'] != null) {
    data.minYearCountModel = json['minYearCountModel'] is String
        ? int.tryParse(json['minYearCountModel'])
        : json['minYearCountModel'].toInt();
  }
  if (json['feeSum'] != null) {
    data.feeSum = json['feeSum'] is String
        ? int.tryParse(json['feeSum'])
        : json['feeSum'].toInt();
  }
  if (json['minFeeSum'] != null) {
    data.minFeeSum = json['minFeeSum'] is String
        ? int.tryParse(json['minFeeSum'])
        : json['minFeeSum'].toInt();
  }
  if (json['yearCountModel'] != null) {
    data.yearCountModel = json['yearCountModel'] is String
        ? int.tryParse(json['yearCountModel'])
        : json['yearCountModel'].toInt();
  }
  if (json['feeSumModel'] != null) {
    data.feeSumModel = json['feeSumModel'] is String
        ? int.tryParse(json['feeSumModel'])
        : json['feeSumModel'].toInt();
  }
  if (json['countPromoter'] != null) {
    data.countPromoter = json['countPromoter'] is String
        ? int.tryParse(json['countPromoter'])
        : json['countPromoter'].toInt();
  }
  if (json['countPromoterLower'] != null) {
    data.countPromoterLower = json['countPromoterLower'] is String
        ? int.tryParse(json['countPromoterLower'])
        : json['countPromoterLower'].toInt();
  }
  if (json['countPromoterLowerUnder'] != null) {
    data.countPromoterLowerUnder = json['countPromoterLowerUnder'] is String
        ? int.tryParse(json['countPromoterLowerUnder'])
        : json['countPromoterLowerUnder'].toInt();
  }
  if (json['countStarPartner'] != null) {
    data.countStarPartner = json['countStarPartner'] is String
        ? int.tryParse(json['countStarPartner'])
        : json['countStarPartner'].toInt();
  }
  if (json['minCountStarPartner'] != null) {
    data.minCountStarPartner = json['minCountStarPartner'] is String
        ? int.tryParse(json['minCountStarPartner'])
        : json['minCountStarPartner'].toInt();
  }
  if (json['relationAbleCountGold'] != null) {
    data.relationAbleCountGold = json['relationAbleCountGold'] is String
        ? int.tryParse(json['relationAbleCountGold'])
        : json['relationAbleCountGold'].toInt();
  }
  if (json['relationAbleCountAgent'] != null) {
    data.relationAbleCountAgent = json['relationAbleCountAgent'] is String
        ? int.tryParse(json['relationAbleCountAgent'])
        : json['relationAbleCountAgent'].toInt();
  }
  if (json['relationAbleStatusAgent'] != null) {
    data.relationAbleStatusAgent = json['relationAbleStatusAgent'] is String
        ? int.tryParse(json['relationAbleStatusAgent'])
        : json['relationAbleStatusAgent'].toInt();
  }
  if (json['model'] != null) {
    data.model = json['model'].toString();
  }
  if (json['waitST'] != null) {
    data.waitST = json['waitST'];
  }
  if (json['promoter'] != null) {
    data.promoter = json['promoter'] is String
        ? int.tryParse(json['promoter'])
        : json['promoter'].toInt();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['promoterTime'] != null) {
    data.promoterTime = json['promoterTime'] is String
        ? int.tryParse(json['promoterTime'])
        : json['promoterTime'].toInt();
  }
  if (json['promoterIncomeWaitST'] != null) {
    data.promoterIncomeWaitST = json['promoterIncomeWaitST'] is String
        ? int.tryParse(json['promoterIncomeWaitST'])
        : json['promoterIncomeWaitST'].toInt();
  }
  if (json['relationAble'] != null) {
    data.relationAble = json['relationAble'];
  }
  if (json['star'] != null) {
    data.star = json['star'] is String
        ? int.tryParse(json['star'])
        : json['star'].toInt();
  }
  if (json['agentSettleAble'] != null) {
    data.agentSettleAble = json['agentSettleAble'];
  }
  if (json['userEnable'] != null) {
    data.userEnable = json['userEnable'];
  }
  if (json['incomeWaitAble'] != null) {
    data.incomeWaitAble = json['incomeWaitAble'];
  }
  if (json['upgradeAble'] != null) {
    data.upgradeAble = json['upgradeAble'];
  }
  return data;
}

Map<String, dynamic> getAgentPartnerStatusResponseDataToJson(
    GetAgentPartnerStatusResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['userId'] = entity.userId;
  data['license'] = entity.license;
  data['idCardFront'] = entity.idCardFront;
  data['idCardBack'] = entity.idCardBack;
  data['openingPermit'] = entity.openingPermit;
  data['description'] = entity.description;
  data['fixed'] = entity.fixed;
  data['url'] = entity.url;
  data['timeModel'] = entity.timeModel;
  data['fixedStar'] = entity.fixedStar;
  data['relationAbleCheck'] = entity.relationAbleCheck;
  data['userStatus'] = entity.userStatus;
  data['userName'] = entity.userName;
  data['yearCount'] = entity.yearCount;
  data['minYearCount'] = entity.minYearCount;
  data['minYearCountModel'] = entity.minYearCountModel;
  data['feeSum'] = entity.feeSum;
  data['minFeeSum'] = entity.minFeeSum;
  data['yearCountModel'] = entity.yearCountModel;
  data['feeSumModel'] = entity.feeSumModel;
  data['countPromoter'] = entity.countPromoter;
  data['countPromoterLower'] = entity.countPromoterLower;
  data['countPromoterLowerUnder'] = entity.countPromoterLowerUnder;
  data['countStarPartner'] = entity.countStarPartner;
  data['minCountStarPartner'] = entity.minCountStarPartner;
  data['relationAbleCountGold'] = entity.relationAbleCountGold;
  data['relationAbleCountAgent'] = entity.relationAbleCountAgent;
  data['relationAbleStatusAgent'] = entity.relationAbleStatusAgent;
  data['model'] = entity.model;
  data['waitST'] = entity.waitST;
  data['promoter'] = entity.promoter;
  data['promoterCode'] = entity.promoterCode;
  data['promoterTime'] = entity.promoterTime;
  data['promoterIncomeWaitST'] = entity.promoterIncomeWaitST;
  data['relationAble'] = entity.relationAble;
  data['star'] = entity.star;
  data['agentSettleAble'] = entity.agentSettleAble;
  data['userEnable'] = entity.userEnable;
  data['incomeWaitAble'] = entity.incomeWaitAble;
  data['upgradeAble'] = entity.upgradeAble;
  return data;
}

getPromoterRelationCityListResponseDataFromJson(
    GetPromoterRelationCityListResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['pcode'] != null) {
    data.pcode = json['pcode'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'].toString();
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'] is String
        ? int.tryParse(json['agentUserId'])
        : json['agentUserId'].toInt();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'];
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['tid'] != null) {
    data.tid =
        json['tid'] is String ? int.tryParse(json['tid']) : json['tid'].toInt();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> getPromoterRelationCityListResponseDataToJson(
    GetPromoterRelationCityListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['pcode'] = entity.pcode;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['agentUserId'] = entity.agentUserId;
  data['agentUserName'] = entity.agentUserName;
  data['sort'] = entity.sort;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['tid'] = entity.tid;
  data['orderCode'] = entity.orderCode;
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

getPromoterRelationUserInfoResponseDataFromJson(
    GetPromoterRelationUserInfoResponseData data, Map<String, dynamic> json) {
  if (json['income'] != null) {
    data.income = GetPromoterRelationUserInfoResponseDataIncome()
        .fromJson(json['income']);
  }
  if (json['merchant'] != null) {
    data.merchant = GetPromoterRelationUserInfoResponseDataMerchant()
        .fromJson(json['merchant']);
  }
  return data;
}

Map<String, dynamic> getPromoterRelationUserInfoResponseDataToJson(
    GetPromoterRelationUserInfoResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['income'] = entity.income?.toJson();
  data['merchant'] = entity.merchant?.toJson();
  return data;
}

getPromoterRelationUserInfoResponseDataIncomeFromJson(
    GetPromoterRelationUserInfoResponseDataIncome data,
    Map<String, dynamic> json) {
  if (json['sum'] != null) {
    data.sum =
        json['sum'] is String ? int.tryParse(json['sum']) : json['sum'].toInt();
  }
  if (json['sumYear'] != null) {
    data.sumYear = json['sumYear'] is String
        ? int.tryParse(json['sumYear'])
        : json['sumYear'].toInt();
  }
  if (json['sumQuarter'] != null) {
    data.sumQuarter = json['sumQuarter'] is String
        ? int.tryParse(json['sumQuarter'])
        : json['sumQuarter'].toInt();
  }
  if (json['sumMonth'] != null) {
    data.sumMonth = json['sumMonth'] is String
        ? int.tryParse(json['sumMonth'])
        : json['sumMonth'].toInt();
  }
  if (json['sumOther'] != null) {
    data.sumOther = json['sumOther'] is String
        ? int.tryParse(json['sumOther'])
        : json['sumOther'].toInt();
  }
  if (json['sumMine'] != null) {
    data.sumMine = json['sumMine'] is String
        ? int.tryParse(json['sumMine'])
        : json['sumMine'].toInt();
  }
  if (json['sumYearMine'] != null) {
    data.sumYearMine = json['sumYearMine'] is String
        ? int.tryParse(json['sumYearMine'])
        : json['sumYearMine'].toInt();
  }
  if (json['sumQuarterMine'] != null) {
    data.sumQuarterMine = json['sumQuarterMine'] is String
        ? int.tryParse(json['sumQuarterMine'])
        : json['sumQuarterMine'].toInt();
  }
  if (json['sumMonthMine'] != null) {
    data.sumMonthMine = json['sumMonthMine'] is String
        ? int.tryParse(json['sumMonthMine'])
        : json['sumMonthMine'].toInt();
  }
  if (json['sumOtherMine'] != null) {
    data.sumOtherMine = json['sumOtherMine'] is String
        ? int.tryParse(json['sumOtherMine'])
        : json['sumOtherMine'].toInt();
  }
  return data;
}

Map<String, dynamic> getPromoterRelationUserInfoResponseDataIncomeToJson(
    GetPromoterRelationUserInfoResponseDataIncome entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['sum'] = entity.sum;
  data['sumYear'] = entity.sumYear;
  data['sumQuarter'] = entity.sumQuarter;
  data['sumMonth'] = entity.sumMonth;
  data['sumOther'] = entity.sumOther;
  data['sumMine'] = entity.sumMine;
  data['sumYearMine'] = entity.sumYearMine;
  data['sumQuarterMine'] = entity.sumQuarterMine;
  data['sumMonthMine'] = entity.sumMonthMine;
  data['sumOtherMine'] = entity.sumOtherMine;
  return data;
}

getPromoterRelationUserInfoResponseDataMerchantFromJson(
    GetPromoterRelationUserInfoResponseDataMerchant data,
    Map<String, dynamic> json) {
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['countYear'] != null) {
    data.countYear = json['countYear'] is String
        ? int.tryParse(json['countYear'])
        : json['countYear'].toInt();
  }
  if (json['countQuarter'] != null) {
    data.countQuarter = json['countQuarter'] is String
        ? int.tryParse(json['countQuarter'])
        : json['countQuarter'].toInt();
  }
  if (json['countMonth'] != null) {
    data.countMonth = json['countMonth'] is String
        ? int.tryParse(json['countMonth'])
        : json['countMonth'].toInt();
  }
  if (json['countOther'] != null) {
    data.countOther = json['countOther'] is String
        ? int.tryParse(json['countOther'])
        : json['countOther'].toInt();
  }
  if (json['countMine'] != null) {
    data.countMine = json['countMine'] is String
        ? int.tryParse(json['countMine'])
        : json['countMine'].toInt();
  }
  if (json['countYearMine'] != null) {
    data.countYearMine = json['countYearMine'] is String
        ? int.tryParse(json['countYearMine'])
        : json['countYearMine'].toInt();
  }
  if (json['countQuarterMine'] != null) {
    data.countQuarterMine = json['countQuarterMine'] is String
        ? int.tryParse(json['countQuarterMine'])
        : json['countQuarterMine'].toInt();
  }
  if (json['countMonthMine'] != null) {
    data.countMonthMine = json['countMonthMine'] is String
        ? int.tryParse(json['countMonthMine'])
        : json['countMonthMine'].toInt();
  }
  if (json['countOtherMine'] != null) {
    data.countOtherMine = json['countOtherMine'] is String
        ? int.tryParse(json['countOtherMine'])
        : json['countOtherMine'].toInt();
  }
  return data;
}

Map<String, dynamic> getPromoterRelationUserInfoResponseDataMerchantToJson(
    GetPromoterRelationUserInfoResponseDataMerchant entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['count'] = entity.count;
  data['countYear'] = entity.countYear;
  data['countQuarter'] = entity.countQuarter;
  data['countMonth'] = entity.countMonth;
  data['countOther'] = entity.countOther;
  data['countMine'] = entity.countMine;
  data['countYearMine'] = entity.countYearMine;
  data['countQuarterMine'] = entity.countQuarterMine;
  data['countMonthMine'] = entity.countMonthMine;
  data['countOtherMine'] = entity.countOtherMine;
  return data;
}

getPromoterRelationTagListResponseDataFromJson(
    GetPromoterRelationTagListResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'];
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['fullNames'] != null) {
    data.fullNames = json['fullNames'];
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'];
  }
  if (json['icons'] != null) {
    data.icons = json['icons'];
  }
  if (json['needAudited'] != null) {
    data.needAudited = json['needAudited'] is String
        ? int.tryParse(json['needAudited'])
        : json['needAudited'].toInt();
  }
  if (json['isDefault'] != null) {
    data.isDefault = json['isDefault'] is String
        ? int.tryParse(json['isDefault'])
        : json['isDefault'].toInt();
  }
  if (json['template'] != null) {
    data.template = json['template'];
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['outcome'] != null) {
    data.outcome = json['outcome'] is String
        ? int.tryParse(json['outcome'])
        : json['outcome'].toInt();
  }
  if (json['subs'] != null) {
    data.subs = json['subs'];
  }
  if (json['level'] != null) {
    data.level = json['level'] is String
        ? int.tryParse(json['level'])
        : json['level'].toInt();
  }
  return data;
}

Map<String, dynamic> getPromoterRelationTagListResponseDataToJson(
    GetPromoterRelationTagListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['fullNames'] = entity.fullNames;
  data['sort'] = entity.sort;
  data['icon'] = entity.icon;
  data['icons'] = entity.icons;
  data['needAudited'] = entity.needAudited;
  data['isDefault'] = entity.isDefault;
  data['template'] = entity.template;
  data['income'] = entity.income;
  data['outcome'] = entity.outcome;
  data['subs'] = entity.subs;
  data['level'] = entity.level;
  return data;
}

getPromoterRelationMerchantCountResponseEntityFromJson(
    GetPromoterRelationMerchantCountResponseEntity data,
    Map<String, dynamic> json) {
  if (json['result'] != null) {
    data.result = json['result'];
  }
  if (json['resultCode'] != null) {
    data.resultCode = json['resultCode'].toString();
  }
  if (json['message'] != null) {
    data.message = json['message'].toString();
  }
  if (json['data'] != null) {
    data.data = json['data'] is String
        ? int.tryParse(json['data'])
        : json['data'].toInt();
  }
  return data;
}

Map<String, dynamic> getPromoterRelationMerchantCountResponseEntityToJson(
    GetPromoterRelationMerchantCountResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data;
  return data;
}
