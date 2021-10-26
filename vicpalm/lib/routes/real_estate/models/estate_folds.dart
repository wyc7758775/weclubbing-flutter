import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///  楼市资料实体
class EstateFolds with JsonConvert<EstateFolds> {
  String? id;
  double? createdTime;
  double? modifiedTime;
  String? userId;
  String? userDirectoryId;
  String? title;
  String? suffix;
  String? url;
  String? fileSize;
  String? typeId;
  String? fileStatus;
  String? channel;
  String? relation;
  double? isActive;
  dynamic? address;
  dynamic? lat;
  dynamic? lng;
}
