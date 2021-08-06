import 'package:com_weclubbing_vicpalm/routes/user/models/overview_user_response_entity.dart';

overviewUserResponseEntityFromJson(
    OverviewUserResponseEntity data, Map<String, dynamic> json) {
  if (json['customerNum_today'] != null) {
    data.customernumToday = json['customerNum_today'] is String
        ? int.tryParse(json['customerNum_today'])
        : json['customerNum_today'].toInt();
  }
  if (json['customerNum_yesterday'] != null) {
    data.customernumYesterday = json['customerNum_yesterday'] is String
        ? int.tryParse(json['customerNum_yesterday'])
        : json['customerNum_yesterday'].toInt();
  }
  if (json['yseterdayView'] != null) {
    data.yseterdayView = json['yseterdayView'] is String
        ? int.tryParse(json['yseterdayView'])
        : json['yseterdayView'].toInt();
  }
  if (json['customerCount_30'] != null) {
    data.customercount30 = json['customerCount_30'] is String
        ? int.tryParse(json['customerCount_30'])
        : json['customerCount_30'].toInt();
  }
  if (json['yseterdayIncome'] != null) {
    data.yseterdayIncome = json['yseterdayIncome'] is String
        ? int.tryParse(json['yseterdayIncome'])
        : json['yseterdayIncome'].toInt();
  }
  if (json['sum_customerCount'] != null) {
    data.sumCustomercount = json['sum_customerCount'] is String
        ? int.tryParse(json['sum_customerCount'])
        : json['sum_customerCount'].toInt();
  }
  if (json['todayIncome'] != null) {
    data.todayIncome = json['todayIncome'] is String
        ? int.tryParse(json['todayIncome'])
        : json['todayIncome'].toInt();
  }
  if (json['todayView'] != null) {
    data.todayView = json['todayView'] is String
        ? int.tryParse(json['todayView'])
        : json['todayView'].toInt();
  }
  if (json['views'] != null) {
    data.views = json['views'] is String
        ? int.tryParse(json['views'])
        : json['views'].toInt();
  }
  if (json['customerCount_7'] != null) {
    data.customercount7 = json['customerCount_7'] is String
        ? int.tryParse(json['customerCount_7'])
        : json['customerCount_7'].toInt();
  }
  return data;
}

Map<String, dynamic> overviewUserResponseEntityToJson(
    OverviewUserResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['customerNum_today'] = entity.customernumToday;
  data['customerNum_yesterday'] = entity.customernumYesterday;
  data['yseterdayView'] = entity.yseterdayView;
  data['customerCount_30'] = entity.customercount30;
  data['yseterdayIncome'] = entity.yseterdayIncome;
  data['sum_customerCount'] = entity.sumCustomercount;
  data['todayIncome'] = entity.todayIncome;
  data['todayView'] = entity.todayView;
  data['views'] = entity.views;
  data['customerCount_7'] = entity.customercount7;
  return data;
}
