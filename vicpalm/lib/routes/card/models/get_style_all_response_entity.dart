import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetStyleAllResponseEntity with JsonConvert<GetStyleAllResponseEntity> {
  bool? result;
  String? resultCode;
  String? message;
  List<GetStyleAllResponseData>? data;
}

class GetStyleAllResponseData with JsonConvert<GetStyleAllResponseData> {
  String? id;
  String? holidayTime;
  String? overdueTime;
  String? bg;
  String? styleValue;
  String? title;
  String? voiceUrl;
  String? videoUrl;
  String? description;
  String? url;
  String? type;
  String? boxUrl;
  String? imgUrl;
  List<String>? jsonUrl;
}
