import 'package:com_weclubbing_vicpalm/routes/card/models/get_style_all_response_entity.dart';

getStyleAllResponseEntityFromJson(
    GetStyleAllResponseEntity data, Map<String, dynamic> json) {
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
    data.data = (json['data'] as List)
        .map((v) => GetStyleAllResponseData().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> getStyleAllResponseEntityToJson(
    GetStyleAllResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data?.map((v) => v.toJson())?.toList();
  return data;
}

getStyleAllResponseDataFromJson(
    GetStyleAllResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['holidayTime'] != null) {
    data.holidayTime = json['holidayTime'].toString();
  }
  if (json['overdueTime'] != null) {
    data.overdueTime = json['overdueTime'].toString();
  }
  if (json['bg'] != null) {
    data.bg = json['bg'].toString();
  }
  if (json['styleValue'] != null) {
    data.styleValue = json['styleValue'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['voiceUrl'] != null) {
    data.voiceUrl = json['voiceUrl'].toString();
  }
  if (json['videoUrl'] != null) {
    data.videoUrl = json['videoUrl'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['boxUrl'] != null) {
    data.boxUrl = json['boxUrl'].toString();
  }
  if (json['imgUrl'] != null) {
    data.imgUrl = json['imgUrl'].toString();
  }
  if (json['jsonUrl'] != null) {
    data.jsonUrl = (json['jsonUrl'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> getStyleAllResponseDataToJson(
    GetStyleAllResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['holidayTime'] = entity.holidayTime;
  data['overdueTime'] = entity.overdueTime;
  data['bg'] = entity.bg;
  data['styleValue'] = entity.styleValue;
  data['title'] = entity.title;
  data['voiceUrl'] = entity.voiceUrl;
  data['videoUrl'] = entity.videoUrl;
  data['description'] = entity.description;
  data['url'] = entity.url;
  data['type'] = entity.type;
  data['boxUrl'] = entity.boxUrl;
  data['imgUrl'] = entity.imgUrl;
  data['jsonUrl'] = entity.jsonUrl;
  return data;
}
