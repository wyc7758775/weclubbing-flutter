import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

// class GetImGroupsListEntityEntity
//     with JsonConvert<GetImGroupsListEntityEntity> {
//   bool? result;
//   String? resultCode;
//   String? message;
//   List<GetImGroupsListEntityData>? data;
// }

///
class GetImGroupsListEntityData with JsonConvert<GetImGroupsListEntityData> {
  ///
  String? id;

  ///
  int? createdTime;

  ///
  int? modifiedTime;

  ///
  int? status;

  ///
  dynamic? code;

  ///
  String? owner;

  ///
  String? groupId;

  ///
  String? name;

  ///
  String? description;

  ///
  dynamic? membersonly;

  ///
  dynamic? allowinvites;

  ///
  int? maxusers;

  ///
  int? affiliationsCount;

  ///
  dynamic? member;

  ///
  dynamic? affiliations;

  ///
  dynamic? inviteNeedConfirm;

  ///
  dynamic? pbl;

  ///
  dynamic? created;

  ///
  dynamic? custom;

  ///
  String? headimg;

  ///
  String? tags;

  ///
  int? type;

  ///
  int? verify;

  ///
  dynamic? merchantType;

  ///
  String? merchantCode;

  ///
  String? mCode;

  ///
  String? mName;

  ///
  late final bool selected;
}
