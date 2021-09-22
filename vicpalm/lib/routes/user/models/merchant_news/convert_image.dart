import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class ConvertImage with JsonConvert<ConvertImage> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? srcUri;
  String? type;
  dynamic? desUri;
}
