import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';

careerPartnerDetailsModelEntityFromJson(
    CareerPartnerDetailsModelEntity data, Map<String, dynamic> json) {
  if (json['sum_income'] != null) {
    data.sumIncome = json['sum_income'] is String
        ? int.tryParse(json['sum_income'])
        : json['sum_income'].toInt();
  }
  if (json['loginTime'] != null) {
    data.loginTime = json['loginTime'] is String
        ? int.tryParse(json['loginTime'])
        : json['loginTime'].toInt();
  }
  if (json['sum_shareNum'] != null) {
    data.sumSharenum = json['sum_shareNum'] is String
        ? int.tryParse(json['sum_shareNum'])
        : json['sum_shareNum'].toInt();
  }
  if (json['headImg'] != null) {
    data.headImg = json['headImg'].toString();
  }
  if (json['incomeList'] != null) {
    data.incomeList = (json['incomeList'] as List)
        .map((v) => CareerPartnerDetailsModelIncomeList().fromJson(v))
        .toList();
  }
  if (json['addShare_list_7'] != null) {
    data.addshareList7 = (json['addShare_list_7'] as List)
        .map((v) => CareerPartnerDetailsModelAddshareList7().fromJson(v))
        .toList();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['today_shareNum'] != null) {
    data.todaySharenum = json['today_shareNum'] is String
        ? int.tryParse(json['today_shareNum'])
        : json['today_shareNum'].toInt();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['productAndMerchant_shareNum'] != null) {
    data.productandmerchantSharenum =
        json['productAndMerchant_shareNum'] is String
            ? int.tryParse(json['productAndMerchant_shareNum'])
            : json['productAndMerchant_shareNum'].toInt();
  }
  if (json['live_shareNum'] != null) {
    data.liveSharenum = json['live_shareNum'] is String
        ? int.tryParse(json['live_shareNum'])
        : json['live_shareNum'].toInt();
  }
  return data;
}

Map<String, dynamic> careerPartnerDetailsModelEntityToJson(
    CareerPartnerDetailsModelEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['sum_income'] = entity.sumIncome;
  data['loginTime'] = entity.loginTime;
  data['sum_shareNum'] = entity.sumSharenum;
  data['headImg'] = entity.headImg;
  data['incomeList'] = entity.incomeList?.map((v) => v.toJson())?.toList();
  data['addShare_list_7'] =
      entity.addshareList7?.map((v) => v.toJson())?.toList();
  data['phone'] = entity.phone;
  data['today_shareNum'] = entity.todaySharenum;
  data['userName'] = entity.userName;
  data['addr'] = entity.addr;
  data['productAndMerchant_shareNum'] = entity.productandmerchantSharenum;
  data['live_shareNum'] = entity.liveSharenum;
  return data;
}

careerPartnerDetailsModelIncomeListFromJson(
    CareerPartnerDetailsModelIncomeList data, Map<String, dynamic> json) {
  if (json['year'] != null) {
    data.year = json['year'].toString();
  }
  if (json['month'] != null) {
    data.month = json['month'].toString();
  }
  if (json['day'] != null) {
    data.day = json['day'].toString();
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['dayTime'] != null) {
    data.dayTime = json['dayTime'].toString();
  }
  return data;
}

Map<String, dynamic> careerPartnerDetailsModelIncomeListToJson(
    CareerPartnerDetailsModelIncomeList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['year'] = entity.year;
  data['month'] = entity.month;
  data['day'] = entity.day;
  data['income'] = entity.income;
  data['dayTime'] = entity.dayTime;
  return data;
}

careerPartnerDetailsModelAddshareList7FromJson(
    CareerPartnerDetailsModelAddshareList7 data, Map<String, dynamic> json) {
  if (json['data'] != null) {
    data.data = json['data'].toString();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  return data;
}

Map<String, dynamic> careerPartnerDetailsModelAddshareList7ToJson(
    CareerPartnerDetailsModelAddshareList7 entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['data'] = entity.data;
  data['num'] = entity.num;
  data['type'] = entity.type;
  return data;
}
