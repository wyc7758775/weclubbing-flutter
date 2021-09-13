import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class TagResponse with JsonConvert<TagResponse> {
  String? id;
  String? merchantCode;
  String? tagCode;
  String? tagName;
  String? type;
  int? sort;
}
