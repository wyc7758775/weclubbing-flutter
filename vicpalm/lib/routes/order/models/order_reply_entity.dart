import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class OrderReplyEntity with JsonConvert<OrderReplyEntity> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  String? orderCode;
  String? typeCode;
  String? title;
  dynamic description;
  String? url;
  dynamic replys;
  String? typeCodeName;
  String? typeCodeEnum;
  List<String>? urls;
  String? statusStr;
}
