import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_count_credit_code_response_entity.dart';

getCountCreditCodeResponseDataFromJson(
    GetCountCreditCodeResponseData data, Map<String, dynamic> json) {
  if (json['max'] != null) {
    data.max = json['max'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  return data;
}

Map<String, dynamic> getCountCreditCodeResponseDataToJson(
    GetCountCreditCodeResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['max'] = entity.max;
  data['count'] = entity.count;
  return data;
}
