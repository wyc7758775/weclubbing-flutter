import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_lower_info_response_entity.dart';

getUserLowerInfoResponseDataFromJson(
    GetUserLowerInfoResponseData data, Map<String, dynamic> json) {
  if (json['income'] != null) {
    data.income = GetUserLowerInfoResponseDataIncome().fromJson(json['income']);
  }
  if (json['merchant'] != null) {
    data.merchant =
        GetUserLowerInfoResponseDataMerchant().fromJson(json['merchant']);
  }
  return data;
}

Map<String, dynamic> getUserLowerInfoResponseDataToJson(
    GetUserLowerInfoResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['income'] = entity.income?.toJson();
  data['merchant'] = entity.merchant?.toJson();
  return data;
}

getUserLowerInfoResponseDataIncomeFromJson(
    GetUserLowerInfoResponseDataIncome data, Map<String, dynamic> json) {
  if (json['sumUser'] != null) {
    data.sumUser = json['sumUser'] is String
        ? int.tryParse(json['sumUser'])
        : json['sumUser'].toInt();
  }
  if (json['sumUserYear'] != null) {
    data.sumUserYear = json['sumUserYear'] is String
        ? int.tryParse(json['sumUserYear'])
        : json['sumUserYear'].toInt();
  }
  if (json['sumUserQuarter'] != null) {
    data.sumUserQuarter = json['sumUserQuarter'] is String
        ? int.tryParse(json['sumUserQuarter'])
        : json['sumUserQuarter'].toInt();
  }
  if (json['sumUserMonth'] != null) {
    data.sumUserMonth = json['sumUserMonth'] is String
        ? int.tryParse(json['sumUserMonth'])
        : json['sumUserMonth'].toInt();
  }
  if (json['sumLower'] != null) {
    data.sumLower = json['sumLower'] is String
        ? int.tryParse(json['sumLower'])
        : json['sumLower'].toInt();
  }
  if (json['sumLowerYear'] != null) {
    data.sumLowerYear = json['sumLowerYear'] is String
        ? int.tryParse(json['sumLowerYear'])
        : json['sumLowerYear'].toInt();
  }
  if (json['sumLowerQuarter'] != null) {
    data.sumLowerQuarter = json['sumLowerQuarter'] is String
        ? int.tryParse(json['sumLowerQuarter'])
        : json['sumLowerQuarter'].toInt();
  }
  if (json['sumLowerMonth'] != null) {
    data.sumLowerMonth = json['sumLowerMonth'] is String
        ? int.tryParse(json['sumLowerMonth'])
        : json['sumLowerMonth'].toInt();
  }
  return data;
}

Map<String, dynamic> getUserLowerInfoResponseDataIncomeToJson(
    GetUserLowerInfoResponseDataIncome entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['sumUser'] = entity.sumUser;
  data['sumUserYear'] = entity.sumUserYear;
  data['sumUserQuarter'] = entity.sumUserQuarter;
  data['sumUserMonth'] = entity.sumUserMonth;
  data['sumLower'] = entity.sumLower;
  data['sumLowerYear'] = entity.sumLowerYear;
  data['sumLowerQuarter'] = entity.sumLowerQuarter;
  data['sumLowerMonth'] = entity.sumLowerMonth;
  return data;
}

getUserLowerInfoResponseDataMerchantFromJson(
    GetUserLowerInfoResponseDataMerchant data, Map<String, dynamic> json) {
  if (json['countUser'] != null) {
    data.countUser = json['countUser'] is String
        ? int.tryParse(json['countUser'])
        : json['countUser'].toInt();
  }
  if (json['countUserYear'] != null) {
    data.countUserYear = json['countUserYear'] is String
        ? int.tryParse(json['countUserYear'])
        : json['countUserYear'].toInt();
  }
  if (json['countUserQuarter'] != null) {
    data.countUserQuarter = json['countUserQuarter'] is String
        ? int.tryParse(json['countUserQuarter'])
        : json['countUserQuarter'].toInt();
  }
  if (json['countUserMonth'] != null) {
    data.countUserMonth = json['countUserMonth'] is String
        ? int.tryParse(json['countUserMonth'])
        : json['countUserMonth'].toInt();
  }
  if (json['countLower'] != null) {
    data.countLower = json['countLower'] is String
        ? int.tryParse(json['countLower'])
        : json['countLower'].toInt();
  }
  if (json['countLowerYear'] != null) {
    data.countLowerYear = json['countLowerYear'] is String
        ? int.tryParse(json['countLowerYear'])
        : json['countLowerYear'].toInt();
  }
  if (json['countLowerQuarter'] != null) {
    data.countLowerQuarter = json['countLowerQuarter'] is String
        ? int.tryParse(json['countLowerQuarter'])
        : json['countLowerQuarter'].toInt();
  }
  if (json['countLowerMonth'] != null) {
    data.countLowerMonth = json['countLowerMonth'] is String
        ? int.tryParse(json['countLowerMonth'])
        : json['countLowerMonth'].toInt();
  }
  return data;
}

Map<String, dynamic> getUserLowerInfoResponseDataMerchantToJson(
    GetUserLowerInfoResponseDataMerchant entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['countUser'] = entity.countUser;
  data['countUserYear'] = entity.countUserYear;
  data['countUserQuarter'] = entity.countUserQuarter;
  data['countUserMonth'] = entity.countUserMonth;
  data['countLower'] = entity.countLower;
  data['countLowerYear'] = entity.countLowerYear;
  data['countLowerQuarter'] = entity.countLowerQuarter;
  data['countLowerMonth'] = entity.countLowerMonth;
  return data;
}
