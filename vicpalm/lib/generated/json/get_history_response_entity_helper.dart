import 'package:com_weclubbing_vicpalm/routes/home/models/get_history_response_entity.dart';

getHistoryResponseDataFromJson(
    GetHistoryResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['keyword'] != null) {
    data.keyword = json['keyword'].toString();
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  return data;
}

Map<String, dynamic> getHistoryResponseDataToJson(
    GetHistoryResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['keyword'] = entity.keyword;
  data['hot'] = entity.hot;
  data['typeCode'] = entity.typeCode;
  data['typeCodeName'] = entity.typeCodeName;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  return data;
}
