import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';

getChatroomListResponseDataFromJson(
    GetChatroomListResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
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
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['hotRankCountry'] != null) {
    data.hotRankCountry = json['hotRankCountry'] is String
        ? int.tryParse(json['hotRankCountry'])
        : json['hotRankCountry'].toInt();
  }
  if (json['hotRankProvince'] != null) {
    data.hotRankProvince = json['hotRankProvince'] is String
        ? int.tryParse(json['hotRankProvince'])
        : json['hotRankProvince'].toInt();
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['tagRankCountry'] != null) {
    data.tagRankCountry = json['tagRankCountry'] is String
        ? int.tryParse(json['tagRankCountry'])
        : json['tagRankCountry'].toInt();
  }
  if (json['tagRankProvince'] != null) {
    data.tagRankProvince = json['tagRankProvince'] is String
        ? int.tryParse(json['tagRankProvince'])
        : json['tagRankProvince'].toInt();
  }
  if (json['tagRankLocal'] != null) {
    data.tagRankLocal = json['tagRankLocal'] is String
        ? int.tryParse(json['tagRankLocal'])
        : json['tagRankLocal'].toInt();
  }
  if (json['bg'] != null) {
    data.bg = json['bg'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = (json['bgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['userNickname'] != null) {
    data.userNickname = json['userNickname'].toString();
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'].toString();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? int.tryParse(json['distance'])
        : json['distance'].toInt();
  }
  if (json['chatroomId'] != null) {
    data.chatroomId = json['chatroomId'].toString();
  }
  if (json['t'] != null) {
    data.t = json['t'] is String ? int.tryParse(json['t']) : json['t'].toInt();
  }
  if (json['event_time'] != null) {
    data.eventTime = json['event_time'] is String
        ? int.tryParse(json['event_time'])
        : json['event_time'].toInt();
  }
  if (json['duration'] != null) {
    data.duration = json['duration'] is String
        ? int.tryParse(json['duration'])
        : json['duration'].toInt();
  }
  if (json['base'] != null) {
    data.base = json['base'] is String
        ? int.tryParse(json['base'])
        : json['base'].toInt();
  }
  if (json['affiliations_count'] != null) {
    data.affiliationsCount = json['affiliations_count'] is String
        ? int.tryParse(json['affiliations_count'])
        : json['affiliations_count'].toInt();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['isPrivate'] != null) {
    data.isPrivate = json['isPrivate'] is String
        ? int.tryParse(json['isPrivate'])
        : json['isPrivate'].toInt();
  }
  if (json['password'] != null) {
    data.password = json['password'].toString();
  }
  if (json['favoritesType'] != null) {
    data.favoritesType = json['favoritesType'].toString();
  }
  if (json['bgUrl'] != null) {
    data.bgUrl = json['bgUrl'].toString();
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'].toString();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? int.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toInt();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  return data;
}

Map<String, dynamic> getChatroomListResponseDataToJson(
    GetChatroomListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['userId'] = entity.userId;
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['hot'] = entity.hot;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['userNickname'] = entity.userNickname;
  data['userName'] = entity.userName;
  data['userHeadimg'] = entity.userHeadimg;
  data['distance'] = entity.distance;
  data['chatroomId'] = entity.chatroomId;
  data['t'] = entity.t;
  data['event_time'] = entity.eventTime;
  data['duration'] = entity.duration;
  data['base'] = entity.base;
  data['affiliations_count'] = entity.affiliationsCount;
  data['description'] = entity.description;
  data['isPrivate'] = entity.isPrivate;
  data['password'] = entity.password;
  data['favoritesType'] = entity.favoritesType;
  data['bgUrl'] = entity.bgUrl;
  data['recordingUrl'] = entity.recordingUrl;
  data['headimg'] = entity.headimg;
  data['merchantType'] = entity.merchantType;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['ultimate'] = entity.ultimate;
  data['status'] = entity.status;
  data['channel'] = entity.channel;
  return data;
}
