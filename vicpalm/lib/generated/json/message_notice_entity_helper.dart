import 'package:com_weclubbing_vicpalm/routes/message_center/models/message_notice_entity.dart';

messageNoticeEntityFromJson(
    MessageNoticeEntity data, Map<String, dynamic> json) {
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'];
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'];
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? double.tryParse(json['status'])
        : json['status'].toDouble();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'];
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  return data;
}

Map<String, dynamic> messageNoticeEntityToJson(MessageNoticeEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['userId'] = entity.userId;
  data['type'] = entity.type;
  data['typeName'] = entity.typeName;
  return data;
}
