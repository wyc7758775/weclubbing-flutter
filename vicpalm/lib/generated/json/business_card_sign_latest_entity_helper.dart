import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_card_sign_latest_entity.dart';

businessCardSignLatestEntityFromJson(
    BusinessCardSignLatestEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'];
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'];
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'];
  }
  if (json['title'] != null) {
    data.title = json['title'];
  }
  if (json['content'] != null) {
    data.content = json['content'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'];
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['selfTableId'] != null) {
    data.selfTableId = json['selfTableId'].toString();
  }
  return data;
}

Map<String, dynamic> businessCardSignLatestEntityToJson(
    BusinessCardSignLatestEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['clerkId'] = entity.clerkId;
  data['title'] = entity.title;
  data['content'] = entity.content;
  data['url'] = entity.url;
  data['userId'] = entity.userId;
  data['type'] = entity.type;
  data['status'] = entity.status;
  data['selfTableId'] = entity.selfTableId;
  return data;
}
