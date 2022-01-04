import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class CorporateRankResponseEntity
    with JsonConvert<CorporateRankResponseEntity> {
  String? id;
  String? code;
  String? userId;
  String? name;
  String? shortName;
  double? lng;
  double? lat;
  double? hot;
  double? hotRankCountry;
  double? hotRankProvince;
  double? hotRankLocal;
  String? tagCode;
  String? tagName;
  double? tagRankCountry;
  double? tagRankProvince;
  double? tagRankLocal;
//	dynamic bg;
  List<String>? bgUrls;
  String? userNickname;
  String? userName;
  String? userHeadimg;
  double? distance;
  //dynamic chatroomId;
//	dynamic t;
// 	@JSONField(name: "event_time")
//	dynamic eventTime;
  //dynamic duration;
  //dynamic base;
  String? addr;
  String? headimg;
  double? certified;
  String? merchantType;
  double? merchantTypeStatus;
  //dynamic merchantTypeAudit;
}
