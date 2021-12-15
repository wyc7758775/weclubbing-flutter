import 'package:com_weclubbing_vicpalm/routes/app/models/get_oss_sts_response_entity.dart';

getOssStsResponseDataFromJson(
    GetOssStsResponseData data, Map<String, dynamic> json) {
  if (json['region'] != null) {
    data.region = json['region'].toString();
  }
  if (json['accessKeyId'] != null) {
    data.accessKeyId = json['accessKeyId'].toString();
  }
  if (json['accessKeySecret'] != null) {
    data.accessKeySecret = json['accessKeySecret'].toString();
  }
  if (json['bucket'] != null) {
    data.bucket = json['bucket'].toString();
  }
  if (json['domain'] != null) {
    data.domain = json['domain'].toString();
  }
  if (json['securityToken'] != null) {
    data.securityToken = json['securityToken'].toString();
  }
  if (json['endpoint'] != null) {
    data.endpoint = json['endpoint'].toString();
  }
  if (json['endpointInternal'] != null) {
    data.endpointInternal = json['endpointInternal'].toString();
  }
  if (json['duration'] != null) {
    data.duration = json['duration'] is String
        ? int.tryParse(json['duration'])
        : json['duration'].toInt();
  }
  return data;
}

Map<String, dynamic> getOssStsResponseDataToJson(GetOssStsResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['region'] = entity.region;
  data['accessKeyId'] = entity.accessKeyId;
  data['accessKeySecret'] = entity.accessKeySecret;
  data['bucket'] = entity.bucket;
  data['domain'] = entity.domain;
  data['securityToken'] = entity.securityToken;
  data['endpoint'] = entity.endpoint;
  data['endpointInternal'] = entity.endpointInternal;
  data['duration'] = entity.duration;
  return data;
}
