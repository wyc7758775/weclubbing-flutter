import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_video_manage_entity.dart';

livePushVideoManageEntityFromJson(
    LivePushVideoManageEntity data, Map<String, dynamic> json) {
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => LivePushVideoManageList().fromJson(v))
        .toList();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  return data;
}

Map<String, dynamic> livePushVideoManageEntityToJson(
    LivePushVideoManageEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpEnable'] = entity.jumpEnable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  return data;
}

livePushVideoManageListFromJson(
    LivePushVideoManageList data, Map<String, dynamic> json) {
  if (json['t'] != null) {
    data.t = json['t'] is String ? int.tryParse(json['t']) : json['t'].toInt();
  }
  if (json['sign'] != null) {
    data.sign = json['sign'].toString();
  }
  if (json['appid'] != null) {
    data.appid = json['appid'] is String
        ? int.tryParse(json['appid'])
        : json['appid'].toInt();
  }
  if (json['stream_id'] != null) {
    data.streamId = json['stream_id'].toString();
  }
  if (json['channel_id'] != null) {
    data.channelId = json['channel_id'].toString();
  }
  if (json['file_id'] != null) {
    data.fileId = json['file_id'].toString();
  }
  if (json['file_name'] != null) {
    data.fileName = json['file_name'].toString();
  }
  if (json['file_bg'] != null) {
    data.fileBg = json['file_bg'].toString();
  }
  if (json['file_format'] != null) {
    data.fileFormat = json['file_format'].toString();
  }
  if (json['start_time'] != null) {
    data.startTime = json['start_time'] is String
        ? int.tryParse(json['start_time'])
        : json['start_time'].toInt();
  }
  if (json['end_time'] != null) {
    data.endTime = json['end_time'] is String
        ? int.tryParse(json['end_time'])
        : json['end_time'].toInt();
  }
  if (json['duration'] != null) {
    data.duration = json['duration'] is String
        ? int.tryParse(json['duration'])
        : json['duration'].toInt();
  }
  if (json['file_size'] != null) {
    data.fileSize = json['file_size'] is String
        ? int.tryParse(json['file_size'])
        : json['file_size'].toInt();
  }
  if (json['stream_param'] != null) {
    data.streamParam = json['stream_param'].toString();
  }
  if (json['video_url'] != null) {
    data.videoUrl = json['video_url'].toString();
  }
  if (json['taskId'] != null) {
    data.taskId = json['taskId'].toString();
  }
  if (json['isPlay'] != null) {
    data.isPlay = json['isPlay'] is String
        ? int.tryParse(json['isPlay'])
        : json['isPlay'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> livePushVideoManageListToJson(
    LivePushVideoManageList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['t'] = entity.t;
  data['sign'] = entity.sign;
  data['appid'] = entity.appid;
  data['stream_id'] = entity.streamId;
  data['channel_id'] = entity.channelId;
  data['file_id'] = entity.fileId;
  data['file_name'] = entity.fileName;
  data['file_bg'] = entity.fileBg;
  data['file_format'] = entity.fileFormat;
  data['start_time'] = entity.startTime;
  data['end_time'] = entity.endTime;
  data['duration'] = entity.duration;
  data['file_size'] = entity.fileSize;
  data['stream_param'] = entity.streamParam;
  data['video_url'] = entity.videoUrl;
  data['taskId'] = entity.taskId;
  data['isPlay'] = entity.isPlay;
  data['status'] = entity.status;
  return data;
}
