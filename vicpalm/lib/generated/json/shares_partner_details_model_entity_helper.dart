import 'package:com_weclubbing_vicpalm/routes/partner_details/models/shares_partner_details_model_entity.dart';

sharesPartnerDetailsModelEntityFromJson(
    SharesPartnerDetailsModelEntity data, Map<String, dynamic> json) {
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
  if (json['headImg'] != null) {
    data.headImg = json['headImg'].toString();
  }
  if (json['today_customerCount'] != null) {
    data.todayCustomercount = json['today_customerCount'] is String
        ? int.tryParse(json['today_customerCount'])
        : json['today_customerCount'].toInt();
  }
  if (json['incomeList'] != null) {
    data.incomeList = (json['incomeList'] as List)
        .map((v) => SharesPartnerDetailsModelIncomeList().fromJson(v))
        .toList();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['customer_count_list_7'] != null) {
    data.customerCountList7 = (json['customer_count_list_7'] as List)
        .map((v) => SharesPartnerDetailsModelCustomerCountList7().fromJson(v))
        .toList();
  }
  if (json['sum_customerCount'] != null) {
    data.sumCustomercount = json['sum_customerCount'] is String
        ? int.tryParse(json['sum_customerCount'])
        : json['sum_customerCount'].toInt();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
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

Map<String, dynamic> sharesPartnerDetailsModelEntityToJson(
    SharesPartnerDetailsModelEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['sum_income'] = entity.sumIncome;
  data['loginTime'] = entity.loginTime;
  data['headImg'] = entity.headImg;
  data['today_customerCount'] = entity.todayCustomercount;
  data['incomeList'] = entity.incomeList?.map((v) => v.toJson())?.toList();
  data['phone'] = entity.phone;
  data['customer_count_list_7'] =
      entity.customerCountList7?.map((v) => v.toJson())?.toList();
  data['sum_customerCount'] = entity.sumCustomercount;
  data['addr'] = entity.addr;
  data['userName'] = entity.userName;
  data['productAndMerchant_shareNum'] = entity.productandmerchantSharenum;
  data['live_shareNum'] = entity.liveSharenum;
  return data;
}

sharesPartnerDetailsModelIncomeListFromJson(
    SharesPartnerDetailsModelIncomeList data, Map<String, dynamic> json) {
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

Map<String, dynamic> sharesPartnerDetailsModelIncomeListToJson(
    SharesPartnerDetailsModelIncomeList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['year'] = entity.year;
  data['month'] = entity.month;
  data['day'] = entity.day;
  data['income'] = entity.income;
  data['dayTime'] = entity.dayTime;
  return data;
}

sharesPartnerDetailsModelCustomerCountList7FromJson(
    SharesPartnerDetailsModelCustomerCountList7 data,
    Map<String, dynamic> json) {
  if (json['year'] != null) {
    data.year = json['year'].toString();
  }
  if (json['month'] != null) {
    data.month = json['month'].toString();
  }
  if (json['day'] != null) {
    data.day = json['day'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['dayTime'] != null) {
    data.dayTime = json['dayTime'].toString();
  }
  return data;
}

Map<String, dynamic> sharesPartnerDetailsModelCustomerCountList7ToJson(
    SharesPartnerDetailsModelCustomerCountList7 entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['year'] = entity.year;
  data['month'] = entity.month;
  data['day'] = entity.day;
  data['count'] = entity.count;
  data['dayTime'] = entity.dayTime;
  return data;
}
