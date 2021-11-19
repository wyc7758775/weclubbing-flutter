import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepare_entity.dart';

livePushPrepareEntityFromJson(
    LivePushPrepareEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['chatroomId'] != null) {
    data.chatroomId = json['chatroomId'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['bgUrl'] != null) {
    data.bgUrl = json['bgUrl'].toString();
  }
  if (json['beginTime'] != null) {
    data.beginTime = json['beginTime'] is String
        ? int.tryParse(json['beginTime'])
        : json['beginTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> livePushPrepareEntityToJson(LivePushPrepareEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['chatroomId'] = entity.chatroomId;
  data['title'] = entity.title;
  data['bgUrl'] = entity.bgUrl;
  data['beginTime'] = entity.beginTime;
  data['status'] = entity.status;
  return data;
}
