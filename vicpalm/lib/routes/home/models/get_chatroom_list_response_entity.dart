import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 直播间列表数据项
class GetChatroomListResponseData
    with JsonConvert<GetChatroomListResponseData> {
  ///
  String? id;

  ///
  String? code;

  ///
  String? userId;

  ///
  String? name;

  ///
  String? shortName;

  ///
  double? lng;

  ///
  double? lat;

  ///
  int? hot;

  ///
  int? hotRankCountry;

  ///
  int? hotRankProvince;

  ///
  int? hotRankLocal;

  ///
  String? tagCode;

  ///
  String? tagName;

  ///
  int? tagRankCountry;

  ///
  int? tagRankProvince;

  ///
  int? tagRankLocal;

  ///
  String? bg;

  ///
  List<String>? bgUrls;

  ///
  String? userNickname;

  ///
  String? userName;

  ///
  String? userHeadimg;

  ///
  int? distance;

  ///
  String? chatroomId;

  ///
  int? t;
  @JSONField(name: "event_time")

  ///
  int? eventTime;

  ///
  int? duration;

  ///
  int? base;
  @JSONField(name: "affiliations_count")

  ///
  int? affiliationsCount;

  ///
  String? description;

  ///
  int? isPrivate;

  ///
  String? password;

  ///
  String? favoritesType;

  ///
  String? bgUrl;

  ///
  String? recordingUrl;

  ///
  String? headimg;

  ///
  String? merchantType;

  ///
  String? merchantTypeAudit;

  ///
  int? merchantTypeStatus;

  ///
  int? ultimate;

  ///
  int? status;

  ///
  int? channel;
}
