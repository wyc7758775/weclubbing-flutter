import 'package:com_weclubbing_vicpalm/routes/im/models/post_Create_Chatroom_entity.dart';

postCreateChatroomEntityFromJson(
    PostCreateChatroomEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['membersonly'] != null) {
    data.membersonly = json['membersonly'];
  }
  if (json['allowinvites'] != null) {
    data.allowinvites = json['allowinvites'];
  }
  if (json['maxusers'] != null) {
    data.maxusers = json['maxusers'] is String
        ? int.tryParse(json['maxusers'])
        : json['maxusers'].toInt();
  }
  if (json['owner'] != null) {
    data.owner = json['owner'].toString();
  }
  if (json['created'] != null) {
    data.created = json['created'] is String
        ? int.tryParse(json['created'])
        : json['created'].toInt();
  }
  if (json['custom'] != null) {
    data.custom = json['custom'].toString();
  }
  if (json['mute'] != null) {
    data.mute = json['mute'];
  }
  if (json['affiliations_count'] != null) {
    data.affiliationsCount = json['affiliations_count'] is String
        ? int.tryParse(json['affiliations_count'])
        : json['affiliations_count'].toInt();
  }
  if (json['affiliations'] != null) {
    data.affiliations =
        (json['affiliations'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['public'] != null) {
    data.public = json['public'];
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['isPrivate'] != null) {
    data.isPrivate = json['isPrivate'] is String
        ? int.tryParse(json['isPrivate'])
        : json['isPrivate'].toInt();
  }
  if (json['password'] != null) {
    data.password = json['password'].toString();
  }
  if (json['reason'] != null) {
    data.reason = json['reason'].toString();
  }
  if (json['bgUrl'] != null) {
    data.bgUrl = json['bgUrl'].toString();
  }
  if (json['bgStatus'] != null) {
    data.bgStatus = json['bgStatus'] is String
        ? int.tryParse(json['bgStatus'])
        : json['bgStatus'].toInt();
  }
  if (json['auditUrl'] != null) {
    data.auditUrl = json['auditUrl'].toString();
  }
  if (json['auditReason'] != null) {
    data.auditReason = json['auditReason'].toString();
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'].toString();
  }
  if (json['auditStatus'] != null) {
    data.auditStatus = json['auditStatus'] is String
        ? int.tryParse(json['auditStatus'])
        : json['auditStatus'].toInt();
  }
  if (json['liveDuration'] != null) {
    data.liveDuration = json['liveDuration'] is String
        ? int.tryParse(json['liveDuration'])
        : json['liveDuration'].toInt();
  }
  if (json['timePack'] != null) {
    data.timePack = json['timePack'] is String
        ? int.tryParse(json['timePack'])
        : json['timePack'].toInt();
  }
  return data;
}

Map<String, dynamic> postCreateChatroomEntityToJson(
    PostCreateChatroomEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['membersonly'] = entity.membersonly;
  data['allowinvites'] = entity.allowinvites;
  data['maxusers'] = entity.maxusers;
  data['owner'] = entity.owner;
  data['created'] = entity.created;
  data['custom'] = entity.custom;
  data['mute'] = entity.mute;
  data['affiliations_count'] = entity.affiliationsCount;
  data['affiliations'] = entity.affiliations;
  data['public'] = entity.public;
  data['status'] = entity.status;
  data['isPrivate'] = entity.isPrivate;
  data['password'] = entity.password;
  data['reason'] = entity.reason;
  data['bgUrl'] = entity.bgUrl;
  data['bgStatus'] = entity.bgStatus;
  data['auditUrl'] = entity.auditUrl;
  data['auditReason'] = entity.auditReason;
  data['recordingUrl'] = entity.recordingUrl;
  data['auditStatus'] = entity.auditStatus;
  data['liveDuration'] = entity.liveDuration;
  data['timePack'] = entity.timePack;
  return data;
}
