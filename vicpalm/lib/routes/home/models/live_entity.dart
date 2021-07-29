import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///直播列表实体
class LiveEntity with JsonConvert<LiveEntity> {
  late String id;
  late String code;
  late String userId;
  late String name;
  late String shortName;
  late double lng;
  late double lat;
  late int hot;
  late int hotRankCountry;
  late int hotRankProvince;
  late int hotRankLocal;
  late String tagCode;
  late String tagName;
  late int tagRankCountry;
  late int tagRankProvince;
  late int tagRankLocal;
  // late dynamic bg;
  late List<String> bgUrls;
  late String userNickname;
  late String userName;
  late String userHeadimg;
  late double distance;
  late String chatroomId;
  late int t;
  @JSONField(name: "event_time")
  late int eventTime;
  late int duration;
  late int base;
  @JSONField(name: "affiliations_count")
  late int affiliationsCount;
  late String description;
  late int isPrivate;
  late String password;
  // late dynamic favoritesType;
  late String bgUrl;
  late String recordingUrl;
  late String headimg;
  late String merchantType;
  // late dynamic merchantTypeAudit;
  late int merchantTypeStatus;
  late int ultimate;
  late int status;
  late int channel;
}
