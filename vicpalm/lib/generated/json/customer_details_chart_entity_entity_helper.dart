import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_chart_entity_entity.dart';

customerDetailsChartEntityEntityFromJson(
    CustomerDetailsChartEntityEntity data, Map<String, dynamic> json) {
  if (json['customerPayList'] != null) {
    data.customerPayList = (json['customerPayList'] as List)
        .map((v) => CustomerDetailsChartEntityCustomerPayList().fromJson(v))
        .toList();
  }
  if (json['shareList'] != null) {
    data.shareList = (json['shareList'] as List)
        .map((v) => CustomerDetailsChartEntityShareList().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> customerDetailsChartEntityEntityToJson(
    CustomerDetailsChartEntityEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['customerPayList'] =
      entity.customerPayList?.map((v) => v.toJson())?.toList();
  data['shareList'] = entity.shareList?.map((v) => v.toJson())?.toList();
  return data;
}

customerDetailsChartEntityCustomerPayListFromJson(
    CustomerDetailsChartEntityCustomerPayList data, Map<String, dynamic> json) {
  if (json['year'] != null) {
    data.year = json['year'].toString();
  }
  if (json['month'] != null) {
    data.month = json['month'].toString();
  }
  if (json['day'] != null) {
    data.day = json['day'].toString();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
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

Map<String, dynamic> customerDetailsChartEntityCustomerPayListToJson(
    CustomerDetailsChartEntityCustomerPayList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['year'] = entity.year;
  data['month'] = entity.month;
  data['day'] = entity.day;
  data['amount'] = entity.amount;
  data['income'] = entity.income;
  data['dayTime'] = entity.dayTime;
  return data;
}

customerDetailsChartEntityShareListFromJson(
    CustomerDetailsChartEntityShareList data, Map<String, dynamic> json) {
  if (json['share'] != null) {
    data.share = json['share'] is String
        ? int.tryParse(json['share'])
        : json['share'].toInt();
  }
  if (json['data'] != null) {
    data.data = json['data'].toString();
  }
  return data;
}

Map<String, dynamic> customerDetailsChartEntityShareListToJson(
    CustomerDetailsChartEntityShareList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['share'] = entity.share;
  data['data'] = entity.data;
  return data;
}
