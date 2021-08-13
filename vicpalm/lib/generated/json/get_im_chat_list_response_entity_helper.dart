import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_chat_list_response_entity.dart';

getImChatListResponseDataFromJson(
    GetImChatListResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['owner'] != null) {
    data.owner = json['owner'].toString();
  }
  if (json['groupId'] != null) {
    data.groupId = json['groupId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['allowinvites'] != null) {
    data.allowinvites = json['allowinvites'];
  }
  if (json['maxusers'] != null) {
    data.maxusers = json['maxusers'] is String
        ? int.tryParse(json['maxusers'])
        : json['maxusers'].toInt();
  }
  if (json['affiliationsCount'] != null) {
    data.affiliationsCount = json['affiliationsCount'] is String
        ? int.tryParse(json['affiliationsCount'])
        : json['affiliationsCount'].toInt();
  }
  if (json['created'] != null) {
    data.created = json['created'] is String
        ? int.tryParse(json['created'])
        : json['created'].toInt();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'] is String
        ? int.tryParse(json['type'])
        : json['type'].toInt();
  }
  if (json['verify'] != null) {
    data.verify = json['verify'] is String
        ? int.tryParse(json['verify'])
        : json['verify'].toInt();
  }
  return data;
}

Map<String, dynamic> getImChatListResponseDataToJson(
    GetImChatListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['owner'] = entity.owner;
  data['groupId'] = entity.groupId;
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['allowinvites'] = entity.allowinvites;
  data['maxusers'] = entity.maxusers;
  data['affiliationsCount'] = entity.affiliationsCount;
  data['created'] = entity.created;
  data['headimg'] = entity.headimg;
  data['type'] = entity.type;
  data['verify'] = entity.verify;
  return data;
}
