import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///  身份证识别
class IdCardInfo with JsonConvert<IdCardInfo> {
  String? address;
  int? angle;
  String? birth;
  @JSONField(name: "card_region")
  List<IdCardInfoCardRegion>? cardRegion;
  @JSONField(name: "config_str")
  String? configStr;
  @JSONField(name: "face_rect")
  IdCardInfoFaceRect? faceRect;
  @JSONField(name: "face_rect_vertices")
  List<IdCardInfoFaceRectVertices>? faceRectVertices;
  @JSONField(name: "is_fake")
  bool? isFake;
  String? name;
  String? nationality;
  String? num;
  @JSONField(name: "request_id")
  String? requestId;
  String? sex;
  bool? success;
  @JSONField(name: "end_date")
  String? endDate;
  String? issue;
  @JSONField(name: "start_date")
  String? startDate;
}

class IdCardInfoCardRegion with JsonConvert<IdCardInfoCardRegion> {
  int? x;
  int? y;
}

class IdCardInfoFaceRect with JsonConvert<IdCardInfoFaceRect> {
  int? angle;
  IdCardInfoFaceRectCenter? center;
  IdCardInfoFaceRectSize? size;
}

class IdCardInfoFaceRectCenter with JsonConvert<IdCardInfoFaceRectCenter> {
  int? x;
  int? y;
}

class IdCardInfoFaceRectSize with JsonConvert<IdCardInfoFaceRectSize> {
  int? height;
  int? width;
}

class IdCardInfoFaceRectVertices with JsonConvert<IdCardInfoFaceRectVertices> {
  int? x;
  int? y;
}
