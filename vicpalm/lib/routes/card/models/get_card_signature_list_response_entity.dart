import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetCardSignatureListResponseData
    with JsonConvert<GetCardSignatureListResponseData> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late String clerkId;
  late String title;
  late String content;
  late String url;
}
