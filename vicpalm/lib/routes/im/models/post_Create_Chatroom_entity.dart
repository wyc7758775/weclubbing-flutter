import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class PostCreateChatroomEntity with JsonConvert<PostCreateChatroomEntity> {
  ///
  String? id;

  ///
  String? name;

  ///
  String? description;

  ///
  bool? membersonly;

  ///
  bool? allowinvites;

  ///
  int? maxusers;

  ///
  String? owner;

  ///
  int? created;

  ///
  String? custom;

  ///
  bool? mute;

  ///
  int? affiliationsCount;

  ///
  List<dynamic>? affiliations;

  ///
  bool? public;

  ///
  int? status;

  ///
  int? isPrivate;

  ///
  String? password;

  ///
  String? reason;

  ///
  String? bgUrl;

  ///
  int? bgStatus;

  ///
  String? auditUrl;

  ///
  String? auditReason;

  ///
  String? recordingUrl;

  ///
  int? auditStatus;

  ///
  late num liveDuration;

  ///
  late num timePack;

  ///
}
