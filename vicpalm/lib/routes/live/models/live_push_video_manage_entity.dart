import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class LivePushVideoManageEntity with JsonConvert<LivePushVideoManageEntity> {
  ///
  // dynamic? orderKey;

  ///
  // dynamic? orderSort;

  ///
  String? condition;

  ///
  // dynamic? filterKey;

  ///
  // dynamic? filter;

  ///
  // dynamic? extend;

  ///
  int? count;

  ///
  @JSONField(name: "list")
  List<LivePushVideoManageList>? xList;

  ///
  int? index;

  ///
  int? limit;

  ///
  int? page;

  ///
  bool? jumpEnable;

  ///
  bool? prevDisable;

  ///
  bool? nextDisable;

  ///
  bool? lastDisable;

  ///
  bool? jumpDisable;

  ///
  bool? firstDisable;

  ///
  // dynamic? searchValue;

  ///
}

class LivePushVideoManageList with JsonConvert<LivePushVideoManageList> {
  ///
  int? t;

  ///
  String? sign;

  ///
  int? appid;

  ///
  @JSONField(name: "stream_id")
  String? streamId;

  ///
  @JSONField(name: "channel_id")
  String? channelId;

  ///
  @JSONField(name: "file_id")
  String? fileId;

  ///
  @JSONField(name: "file_name")
  String? fileName;

  ///
  @JSONField(name: "file_bg")
  String? fileBg;

  ///
  @JSONField(name: "file_format")
  String? fileFormat;

  ///
  @JSONField(name: "start_time")
  int? startTime;

  ///
  @JSONField(name: "end_time")
  int? endTime;

  ///
  int? duration;

  ///
  @JSONField(name: "file_size")
  int? fileSize;

  ///
  @JSONField(name: "stream_param")
  String? streamParam;

  ///
  @JSONField(name: "video_url")
  String? videoUrl;

  ///
  String? taskId;

  ///
  int? isPlay;

  ///
  int? status;

  ///
}
