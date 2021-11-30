import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GiftInfo with JsonConvert<GiftInfo> {
  String? id;
  String? code;
  int? status;
  String? name;
  int? price;
  String? icon;
  String? template;
  String? statusStr;
}
