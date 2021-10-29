import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_info_response_entity.dart';

getUserTeamInfoResponseDataFromJson(
    GetUserTeamInfoResponseData data, Map<String, dynamic> json) {
  if (json['income'] != null) {
    data.income = GetUserTeamInfoResponseDataIncome().fromJson(json['income']);
  }
  if (json['merchant'] != null) {
    data.merchant =
        GetUserTeamInfoResponseDataMerchant().fromJson(json['merchant']);
  }
  return data;
}

Map<String, dynamic> getUserTeamInfoResponseDataToJson(
    GetUserTeamInfoResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['income'] = entity.income?.toJson();
  data['merchant'] = entity.merchant?.toJson();
  return data;
}

getUserTeamInfoResponseDataIncomeFromJson(
    GetUserTeamInfoResponseDataIncome data, Map<String, dynamic> json) {
  if (json['sum'] != null) {
    data.sum =
        json['sum'] is String ? int.tryParse(json['sum']) : json['sum'].toInt();
  }
  if (json['sumLower'] != null) {
    data.sumLower = json['sumLower'] is String
        ? int.tryParse(json['sumLower'])
        : json['sumLower'].toInt();
  }
  if (json['sumLowerUnder'] != null) {
    data.sumLowerUnder = json['sumLowerUnder'] is String
        ? int.tryParse(json['sumLowerUnder'])
        : json['sumLowerUnder'].toInt();
  }
  if (json['sumYear'] != null) {
    data.sumYear = json['sumYear'] is String
        ? int.tryParse(json['sumYear'])
        : json['sumYear'].toInt();
  }
  if (json['sumYearLower'] != null) {
    data.sumYearLower = json['sumYearLower'] is String
        ? int.tryParse(json['sumYearLower'])
        : json['sumYearLower'].toInt();
  }
  if (json['sumYearLowerUnder'] != null) {
    data.sumYearLowerUnder = json['sumYearLowerUnder'] is String
        ? int.tryParse(json['sumYearLowerUnder'])
        : json['sumYearLowerUnder'].toInt();
  }
  if (json['sumQuarter'] != null) {
    data.sumQuarter = json['sumQuarter'] is String
        ? int.tryParse(json['sumQuarter'])
        : json['sumQuarter'].toInt();
  }
  if (json['sumQuarterLower'] != null) {
    data.sumQuarterLower = json['sumQuarterLower'] is String
        ? int.tryParse(json['sumQuarterLower'])
        : json['sumQuarterLower'].toInt();
  }
  if (json['sumQuarterLowerUnder'] != null) {
    data.sumQuarterLowerUnder = json['sumQuarterLowerUnder'] is String
        ? int.tryParse(json['sumQuarterLowerUnder'])
        : json['sumQuarterLowerUnder'].toInt();
  }
  if (json['sumMonth'] != null) {
    data.sumMonth = json['sumMonth'] is String
        ? int.tryParse(json['sumMonth'])
        : json['sumMonth'].toInt();
  }
  if (json['sumMonthLower'] != null) {
    data.sumMonthLower = json['sumMonthLower'] is String
        ? int.tryParse(json['sumMonthLower'])
        : json['sumMonthLower'].toInt();
  }
  if (json['sumMonthLowerUnder'] != null) {
    data.sumMonthLowerUnder = json['sumMonthLowerUnder'] is String
        ? int.tryParse(json['sumMonthLowerUnder'])
        : json['sumMonthLowerUnder'].toInt();
  }
  return data;
}

Map<String, dynamic> getUserTeamInfoResponseDataIncomeToJson(
    GetUserTeamInfoResponseDataIncome entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['sum'] = entity.sum;
  data['sumLower'] = entity.sumLower;
  data['sumLowerUnder'] = entity.sumLowerUnder;
  data['sumYear'] = entity.sumYear;
  data['sumYearLower'] = entity.sumYearLower;
  data['sumYearLowerUnder'] = entity.sumYearLowerUnder;
  data['sumQuarter'] = entity.sumQuarter;
  data['sumQuarterLower'] = entity.sumQuarterLower;
  data['sumQuarterLowerUnder'] = entity.sumQuarterLowerUnder;
  data['sumMonth'] = entity.sumMonth;
  data['sumMonthLower'] = entity.sumMonthLower;
  data['sumMonthLowerUnder'] = entity.sumMonthLowerUnder;
  return data;
}

getUserTeamInfoResponseDataMerchantFromJson(
    GetUserTeamInfoResponseDataMerchant data, Map<String, dynamic> json) {
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['countLower'] != null) {
    data.countLower = json['countLower'] is String
        ? int.tryParse(json['countLower'])
        : json['countLower'].toInt();
  }
  if (json['countLowerUnder'] != null) {
    data.countLowerUnder = json['countLowerUnder'] is String
        ? int.tryParse(json['countLowerUnder'])
        : json['countLowerUnder'].toInt();
  }
  if (json['countYear'] != null) {
    data.countYear = json['countYear'] is String
        ? int.tryParse(json['countYear'])
        : json['countYear'].toInt();
  }
  if (json['countYearLower'] != null) {
    data.countYearLower = json['countYearLower'] is String
        ? int.tryParse(json['countYearLower'])
        : json['countYearLower'].toInt();
  }
  if (json['countYearLowerUnder'] != null) {
    data.countYearLowerUnder = json['countYearLowerUnder'] is String
        ? int.tryParse(json['countYearLowerUnder'])
        : json['countYearLowerUnder'].toInt();
  }
  if (json['countQuarter'] != null) {
    data.countQuarter = json['countQuarter'] is String
        ? int.tryParse(json['countQuarter'])
        : json['countQuarter'].toInt();
  }
  if (json['countQuarterLower'] != null) {
    data.countQuarterLower = json['countQuarterLower'] is String
        ? int.tryParse(json['countQuarterLower'])
        : json['countQuarterLower'].toInt();
  }
  if (json['countQuarterLowerUnder'] != null) {
    data.countQuarterLowerUnder = json['countQuarterLowerUnder'] is String
        ? int.tryParse(json['countQuarterLowerUnder'])
        : json['countQuarterLowerUnder'].toInt();
  }
  return data;
}

Map<String, dynamic> getUserTeamInfoResponseDataMerchantToJson(
    GetUserTeamInfoResponseDataMerchant entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['count'] = entity.count;
  data['countLower'] = entity.countLower;
  data['countLowerUnder'] = entity.countLowerUnder;
  data['countYear'] = entity.countYear;
  data['countYearLower'] = entity.countYearLower;
  data['countYearLowerUnder'] = entity.countYearLowerUnder;
  data['countQuarter'] = entity.countQuarter;
  data['countQuarterLower'] = entity.countQuarterLower;
  data['countQuarterLowerUnder'] = entity.countQuarterLowerUnder;
  return data;
}
