import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class LivePushGetFileListItem with JsonConvert<LivePushGetFileListItem> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? userId;
  String? userDirectoryId;
  String? title;
  String? suffix;
  String? url;
  String? fileSize;
  String? typeId;
  String? fileStatus;
  String? channel;
  String? relation;
  int? isActive;
  String? address;
  double? lat;
  double? lng;
}
