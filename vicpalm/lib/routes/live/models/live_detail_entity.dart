import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class LiveDetailEntity with JsonConvert<LiveDetailEntity> {
  String? condition;
  int? count;
  @JSONField(name: "list")
  List<LiveDetailList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpDisable;
  bool? jumpEnable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
}

class LiveDetailList with JsonConvert<LiveDetailList> {
  int? t;
  String? sign;
  int? appid;
  @JSONField(name: "stream_id")
  String? streamId;
  @JSONField(name: "channel_id")
  String? channelId;
  @JSONField(name: "file_id")
  String? fileId;
  @JSONField(name: "file_name")
  String? fileName;
  @JSONField(name: "file_bg")
  String? fileBg;
  @JSONField(name: "file_format")
  String? fileFormat;
  @JSONField(name: "start_time")
  int? startTime;
  @JSONField(name: "end_time")
  int? endTime;
  int? duration;
  @JSONField(name: "file_size")
  int? fileSize;
  @JSONField(name: "stream_param")
  String? streamParam;
  @JSONField(name: "video_url")
  String? videoUrl;
  String? taskId;
  int? isPlay;
  int? status;
}
