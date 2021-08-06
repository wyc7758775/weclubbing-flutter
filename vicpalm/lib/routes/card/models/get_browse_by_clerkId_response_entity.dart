import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetBrowseByClerkIdResponseEntity
    with JsonConvert<GetBrowseByClerkIdResponseEntity> {
  bool? result;
  String? resultCode;
  String? message;
  List<GetBrowseByClerkIdResponseData>? data;
}

class GetBrowseByClerkIdResponseData
    with JsonConvert<GetBrowseByClerkIdResponseData> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? userId;
  String? merchantCode;
  int? clerkId;
  dynamic? type;
  dynamic? clerk;
  bool? follow;
  String? headimg;
}
