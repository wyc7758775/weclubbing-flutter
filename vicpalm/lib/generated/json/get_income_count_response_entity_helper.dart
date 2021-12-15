import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_count_response_entity.dart';

getIncomeCountResponseDataFromJson(
    GetIncomeCountResponseData data, Map<String, dynamic> json) {
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['incomeWait'] != null) {
    data.incomeWait = json['incomeWait'] is String
        ? int.tryParse(json['incomeWait'])
        : json['incomeWait'].toInt();
  }
  return data;
}

Map<String, dynamic> getIncomeCountResponseDataToJson(
    GetIncomeCountResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['income'] = entity.income;
  data['incomeWait'] = entity.incomeWait;
  return data;
}
