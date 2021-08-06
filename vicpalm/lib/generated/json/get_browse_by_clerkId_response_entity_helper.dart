import 'package:com_weclubbing_vicpalm/routes/card/models/get_browse_by_clerkId_response_entity.dart';

getBrowseByClerkIdResponseEntityFromJson(
    GetBrowseByClerkIdResponseEntity data, Map<String, dynamic> json) {
  if (json['result'] != null) {
    data.result = json['result'];
  }
  if (json['resultCode'] != null) {
    data.resultCode = json['resultCode'].toString();
  }
  if (json['message'] != null) {
    data.message = json['message'].toString();
  }
  if (json['data'] != null) {
    data.data = (json['data'] as List)
        .map((v) => GetBrowseByClerkIdResponseData().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> getBrowseByClerkIdResponseEntityToJson(
    GetBrowseByClerkIdResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data?.map((v) => v.toJson())?.toList();
  return data;
}

getBrowseByClerkIdResponseDataFromJson(
    GetBrowseByClerkIdResponseData data, Map<String, dynamic> json) {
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
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'] is String
        ? int.tryParse(json['clerkId'])
        : json['clerkId'].toInt();
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['clerk'] != null) {
    data.clerk = json['clerk'];
  }
  if (json['follow'] != null) {
    data.follow = json['follow'];
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  return data;
}

Map<String, dynamic> getBrowseByClerkIdResponseDataToJson(
    GetBrowseByClerkIdResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['userId'] = entity.userId;
  data['merchantCode'] = entity.merchantCode;
  data['clerkId'] = entity.clerkId;
  data['type'] = entity.type;
  data['clerk'] = entity.clerk;
  data['follow'] = entity.follow;
  data['headimg'] = entity.headimg;
  return data;
}
