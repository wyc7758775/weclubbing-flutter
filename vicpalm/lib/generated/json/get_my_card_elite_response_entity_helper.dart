import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_elite_response_entity.dart';

getMyCardEliteResponseEntityFromJson(
    GetMyCardEliteResponseEntity data, Map<String, dynamic> json) {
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

Map<String, dynamic> getMyCardEliteResponseEntityToJson(
    GetMyCardEliteResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data;
  return data;
}
