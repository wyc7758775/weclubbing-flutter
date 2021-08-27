import 'package:com_weclubbing_vicpalm/routes/user/models/promote/cert_save_response_entity.dart';

certSaveResponseEntityFromJson(
    CertSaveResponseEntity data, Map<String, dynamic> json) {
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
    data.data = CertSaveResponseData().fromJson(json['data']);
  }
  return data;
}

Map<String, dynamic> certSaveResponseEntityToJson(
    CertSaveResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data?.toJson();
  return data;
}

certSaveResponseDataFromJson(
    CertSaveResponseData data, Map<String, dynamic> json) {
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  return data;
}

Map<String, dynamic> certSaveResponseDataToJson(CertSaveResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['count'] = entity.count;
  return data;
}
