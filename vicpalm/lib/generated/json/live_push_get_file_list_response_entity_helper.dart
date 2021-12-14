import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';

livePushGetFileListItemFromJson(
    LivePushGetFileListItem data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['userDirectoryId'] != null) {
    data.userDirectoryId = json['userDirectoryId'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['suffix'] != null) {
    data.suffix = json['suffix'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['fileSize'] != null) {
    data.fileSize = json['fileSize'].toString();
  }
  if (json['typeId'] != null) {
    data.typeId = json['typeId'].toString();
  }
  if (json['fileStatus'] != null) {
    data.fileStatus = json['fileStatus'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['relation'] != null) {
    data.relation = json['relation'].toString();
  }
  if (json['isActive'] != null) {
    data.isActive = json['isActive'] is String
        ? int.tryParse(json['isActive'])
        : json['isActive'].toInt();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  return data;
}

Map<String, dynamic> livePushGetFileListItemToJson(
    LivePushGetFileListItem entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['userId'] = entity.userId;
  data['userDirectoryId'] = entity.userDirectoryId;
  data['title'] = entity.title;
  data['suffix'] = entity.suffix;
  data['url'] = entity.url;
  data['fileSize'] = entity.fileSize;
  data['typeId'] = entity.typeId;
  data['fileStatus'] = entity.fileStatus;
  data['channel'] = entity.channel;
  data['relation'] = entity.relation;
  data['isActive'] = entity.isActive;
  data['address'] = entity.address;
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}
