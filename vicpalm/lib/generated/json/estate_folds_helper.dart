import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_folds.dart';

estateFoldsFromJson(EstateFolds data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? double.tryParse(json['createdTime'])
        : json['createdTime'].toDouble();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? double.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toDouble();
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
        ? double.tryParse(json['isActive'])
        : json['isActive'].toDouble();
  }
  if (json['address'] != null) {
    data.address = json['address'];
  }
  if (json['lat'] != null) {
    data.lat = json['lat'];
  }
  if (json['lng'] != null) {
    data.lng = json['lng'];
  }
  return data;
}

Map<String, dynamic> estateFoldsToJson(EstateFolds entity) {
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
