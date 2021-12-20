import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_draft_info_entity.dart';

liveGetShortVideoDraftInfoEntityFromJson(
    LiveGetShortVideoDraftInfoEntity data, Map<String, dynamic> json) {
  if (json['jsonUrl'] != null) {
    data.jsonUrl = json['jsonUrl'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  return data;
}

Map<String, dynamic> liveGetShortVideoDraftInfoEntityToJson(
    LiveGetShortVideoDraftInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['jsonUrl'] = entity.jsonUrl;
  data['count'] = entity.count;
  return data;
}
