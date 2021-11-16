import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///  聊天室详情
class ChatroomInfo with JsonConvert<ChatroomInfo> {
  String? id;
  String? name;
  String? description;
  bool? membersonly;
  bool? allowinvites;
  int? maxusers;
  String? owner;
  int? created;
  String? custom;
  bool? mute;
  @JSONField(name: "affiliations_count")
  int? affiliationsCount;
  List<dynamic>? affiliations;
  bool? public;
  int? status;
  int? isPrivate;
  String? password;
  String? bgUrl;
  int? bgStatus;
  String? auditUrl;
  String? auditReason;
  String? recordingUrl;
  int? auditStatus;
  int? liveDuration;
  int? timePack;
}
