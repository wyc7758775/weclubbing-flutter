import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetUserShareResponseData with JsonConvert<GetUserShareResponseData> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? userId;
  String? merchantCode;
  String? title;
  String? content;
  String? url;
}
