import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_request_entity.dart';

getChatroomListRequestEntityFromJson(
    GetChatroomListRequestEntity data, Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['skip'] != null) {
    data.skip = json['skip'] is String
        ? int.tryParse(json['skip'])
        : json['skip'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['orderBy'] != null) {
    data.orderBy = json['orderBy'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['firstTime'] != null) {
    data.firstTime = json['firstTime'].toString();
  }
  return data;
}

Map<String, dynamic> getChatroomListRequestEntityToJson(
    GetChatroomListRequestEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['tagCode'] = entity.tagCode;
  data['skip'] = entity.skip;
  data['limit'] = entity.limit;
  data['orderBy'] = entity.orderBy;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['firstTime'] = entity.firstTime;
  return data;
}
