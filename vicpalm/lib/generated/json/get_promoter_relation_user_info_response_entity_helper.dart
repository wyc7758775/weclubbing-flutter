import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_promoter_relation_user_info_response_entity.dart';

getPromoterRelationUserInfoResponseEntityFromJson(
    GetPromoterRelationUserInfoResponseEntity data, Map<String, dynamic> json) {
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
    data.data =
        GetPromoterRelationUserInfoResponseData().fromJson(json['data']);
  }
  return data;
}

Map<String, dynamic> getPromoterRelationUserInfoResponseEntityToJson(
    GetPromoterRelationUserInfoResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data?.toJson();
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
